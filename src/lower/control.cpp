#include "lower/lowerer.h"

#include "dsc/abi.h"

namespace dsc
{

void Lowerer::emitPhiCopies(LLVMBasicBlockRef from, LLVMBasicBlockRef to)
{
    std::vector<LLVMValueRef> phis;
    for (LLVMValueRef inst = LLVMGetFirstInstruction(to); inst;
         inst = LLVMGetNextInstruction(inst))
    {
        if (LLVMGetInstructionOpcode(inst) == LLVMPHI)
            phis.push_back(inst);
        else
            break;
    }
    if (phis.empty())
        return;

    std::vector<LLVMValueRef> incoming(phis.size(), nullptr);
    for (size_t k = 0; k < phis.size(); ++k)
    {
        unsigned n = LLVMCountIncoming(phis[k]);
        for (unsigned i = 0; i < n; ++i)
        {
            if (LLVMGetIncomingBlock(phis[k], i) == from)
            {
                incoming[k] = LLVMGetIncomingValue(phis[k], i);
                break;
            }
        }
        if (!incoming[k])
            fail("phi sans valeur entrante depuis le bloc precedent");
    }

    // Localisation d'une valeur : registre alloue ou emplacement de frame.
    struct Loc
    {
        bool valid = false;
        bool isReg = false;
        bool isFloat = false;
        int val = 0;
    };
    auto locOf = [&](LLVMValueRef v) -> Loc {
        if (isFloat(LLVMTypeOf(v)))
        {
            int fr = floatRegFor(v);
            if (fr >= 0)
                return Loc{true, true, true, fr};
            auto it = slots_.find(v);
            if (it != slots_.end())
                return Loc{true, false, true, (int)it->second.off};
            return Loc{};
        }
        int r = regFor(v);
        if (r >= 0)
            return Loc{true, true, false, r};
        auto it = slots_.find(v);
        if (it != slots_.end())
            return Loc{true, false, false, (int)it->second.off};
        return Loc{};
    };

    // Copie parallele des phi, sans staging memoire. L'ordre des copies
    // est choisi pour qu'aucune destination n'ecrase la source d'une
    // copie encore en attente ; un cycle est casse par un registre
    // temporaire reserve (jamais alloue, donc jamais une source vivante).
    struct PhiMove
    {
        Loc dst;
        Loc src;
        LLVMValueRef val;
        bool materialize;
        bool done;
    };
    std::vector<PhiMove> moves;
    moves.reserve(phis.size());
    for (size_t k = 0; k < phis.size(); ++k)
    {
        Loc d = locOf(phis[k]);
        if (!d.valid)
            fail("phi sans emplacement: " + valueDesc(phis[k]));
        Loc s = locOf(incoming[k]);
        bool materialize = !s.valid;
        bool same = s.valid && s.isReg == d.isReg &&
                    s.isFloat == d.isFloat && s.val == d.val;
        moves.push_back(PhiMove{d, s, incoming[k], materialize, same});
    }

    auto fld = [&](int vreg, int off) {
        Insn ld;
        ld.op = Op::Fld;
        ld.size = 2;
        ld.ra = vreg;
        ld.rb = REG_ZERO;
        ld.rc = REG_SP;
        ld.imm = (int64_t)off;
        ld.frameOff = off;
        prog_.emit(ld);
    };
    auto fst = [&](int vreg, int off) {
        Insn st;
        st.op = Op::Fst;
        st.size = 2;
        st.rb = vreg;
        st.rc = REG_SP;
        st.imm = (int64_t)off;
        st.frameOff = off;
        prog_.emit(st);
    };

    auto emitMove = [&](const PhiMove &m) {
        uint32_t sz = isFloat(LLVMTypeOf(m.val))
                          ? 4u
                          : typeSize(LLVMTypeOf(m.val));
        if (m.dst.isFloat)
        {
            if (m.dst.isReg)
            {
                if (!m.materialize && m.src.isReg)
                    moveFloat(m.dst.val, m.src.val);
                else
                    loadFloatOperand(m.val, m.dst.val);
            }
            else
            {
                if (!m.materialize && m.src.isReg)
                    fst(m.src.val, m.dst.val);
                else if (!m.materialize)
                {
                    fld(abi::kFloatScratch0, m.src.val);
                    fst(abi::kFloatScratch0, m.dst.val);
                }
                else
                {
                    loadFloatOperand(m.val, abi::kFloatScratch0);
                    fst(abi::kFloatScratch0, m.dst.val);
                }
            }
        }
        else if (m.dst.isReg)
        {
            if (!m.materialize && m.src.isReg)
                ax_.move(m.dst.val, m.src.val, isWide(LLVMTypeOf(m.val)));
            else
                loadValue(m.val, m.dst.val);
        }
        else
        {
            if (!m.materialize && m.src.isReg)
                storeRegToSlot(m.src.val, m.dst.val, sz);
            else if (!m.materialize)
            {
                loadSlotToReg(REG_SCRATCH0, m.src.val, sz);
                storeRegToSlot(REG_SCRATCH0, m.dst.val, sz);
            }
            else
            {
                loadValue(m.val, REG_SCRATCH0);
                storeRegToSlot(REG_SCRATCH0, m.dst.val, sz);
            }
        }
    };

    size_t remaining = 0;
    for (const PhiMove &m : moves)
        if (!m.done)
            ++remaining;

    while (remaining)
    {
        int pick = -1;
        for (size_t j = 0; j < moves.size(); ++j)
        {
            if (moves[j].done)
                continue;
            bool blocked = false;
            for (size_t k = 0; k < moves.size(); ++k)
            {
                if (k == j || moves[k].done)
                    continue;
                const Loc &s = moves[k].src;
                if (s.valid && s.isReg == moves[j].dst.isReg &&
                    s.isFloat == moves[j].dst.isFloat &&
                    s.val == moves[j].dst.val)
                {
                    blocked = true;
                    break;
                }
            }
            if (!blocked)
            {
                pick = (int)j;
                break;
            }
        }

        if (pick < 0)
        {
            // Cycle : sauver une source dans un temporaire reserve.
            int brk = -1;
            for (size_t j = 0; j < moves.size(); ++j)
                if (!moves[j].done && !moves[j].materialize &&
                    moves[j].src.isReg)
                {
                    brk = (int)j;
                    break;
                }
            if (brk < 0)
            {
                for (size_t j = 0; j < moves.size(); ++j)
                    if (!moves[j].done)
                    {
                        brk = (int)j;
                        break;
                    }
            }
            PhiMove &m = moves[brk];
            if (!m.materialize && m.src.isReg)
            {
                int tmp = m.src.isFloat ? 48 : REG_TMP1;
                if (m.src.isFloat)
                    moveFloat(tmp, m.src.val);
                else
                    ax_.move(tmp, m.src.val, isWide(LLVMTypeOf(m.val)));
                m.src = Loc{true, true, m.src.isFloat, tmp};
                continue;
            }
            // Aucune source en registre a sauver : executer directement.
            pick = brk;
        }

        emitMove(moves[pick]);
        moves[pick].done = true;
        --remaining;
    }
}

void Lowerer::emitCondToLabel(Op op, int condReg, int targetLabel, bool forward)
{
    if (forward)
    {
        Insn i;
        i.op = op;
        i.label = targetLabel;
        prog_.emit(i);
        return;
    }

    // Branchement arriere : on inverse la condition pour sauter par-dessus
    // un bra absolu/relatif forward, puis on saute a la cible.
    int skip = prog_.newLabel();
    Op inv = op;
    switch (op)
    {
    case Op::Beq: inv = Op::Bne; break;
    case Op::Bne: inv = Op::Beq; break;
    case Op::Blt: inv = Op::Bge; break;
    case Op::Bge: inv = Op::Blt; break;
    case Op::Bltu: inv = Op::Bgeu; break;
    case Op::Bgeu: inv = Op::Bltu; break;
    default: break;
    }
    Insn i;
    i.op = inv;
    i.label = skip;
    prog_.emit(i);
    Insn b;
    b.op = Op::Bra;
    b.label = targetLabel;
    prog_.emit(b);
    prog_.mark(skip);
    (void)condReg;
}

bool Lowerer::icmpOnlyFeedsBranches(LLVMValueRef v)
{
    bool any = false;
    for (LLVMUseRef u = LLVMGetFirstUse(v); u; u = LLVMGetNextUse(u))
    {
        any = true;
        LLVMValueRef user = LLVMGetUser(u);
        if (LLVMGetValueKind(user) != LLVMInstructionValueKind)
            return false;
        if (LLVMGetInstructionOpcode(user) != LLVMBr)
            return false;
        if (LLVMGetNumOperands(user) < 1 ||
            LLVMGetOperand(user, 0) != v)
            return false;
    }
    return any;
}

void Lowerer::emitCondBr(LLVMValueRef br, LLVMBasicBlockRef bb,
                LLVMBasicBlockRef t, LLVMBasicBlockRef f)
{
    LLVMValueRef cond = LLVMGetOperand(br, 0);

    // Branche situee en tete du bloc d'entree : les parametres sont
    // encore dans a0..a7 (la copie vers sX ne les ecrase pas). On teste
    // directement le registre d'argument, ce qui evite de dependre de
    // la copie smove sX, aX.
    bool entryBr = false;
    if (curFn_ && bb == LLVMGetEntryBasicBlock(curFn_))
    {
        entryBr = true;
        for (LLVMValueRef in = LLVMGetFirstInstruction(bb); in && in != br;
             in = LLVMGetNextInstruction(in))
        {
            LLVMOpcode op = LLVMGetInstructionOpcode(in);
            // Seuls phi/icmp peuvent preceder : ils n'ecrivent pas a0..a7
            // (l'icmp qui alimente la branche n'est pas emis).
            if (op != LLVMPHI && op != LLVMICmp)
            {
                entryBr = false;
                break;
            }
        }
    }
    auto branchOperand = [&](LLVMValueRef v, int scratch) {
        if (entryBr && LLVMGetValueKind(v) == LLVMArgumentValueKind)
        {
            for (size_t i = 0; i < params_.size() && i < 8; ++i)
                if (params_[i] == v)
                    return abi::kArgFirst + (int)i;
        }
        return loadOperand(v, scratch);
    };

    // Branchement direct sur un icmp : la branche compare elle-meme ses
    // deux registres (rC = gauche, rB = droite), sans se/setfr.
    // On saute vers l'arete false quand le predicat est faux.
    Op branchOp = Op::Bne;
    int a = -1;
    int b = -1;

    bool isCmp = LLVMGetValueKind(cond) == LLVMInstructionValueKind &&
                 LLVMGetInstructionOpcode(cond) == LLVMICmp;
    bool wideCmp = false;
    if (isCmp)
    {
        LLVMIntPredicate pred = LLVMGetICmpPredicate(cond);
        LLVMValueRef o0 = LLVMGetOperand(cond, 0);
        LLVMValueRef o1 = LLVMGetOperand(cond, 1);
        bool swap = false;
        switch (pred)
        {
        case LLVMIntEQ:  branchOp = Op::Bne;  break;
        case LLVMIntNE:  branchOp = Op::Beq;  break;
        case LLVMIntSLT: branchOp = Op::Bge;  break;
        case LLVMIntSGE: branchOp = Op::Blt;  break;
        case LLVMIntULT: branchOp = Op::Bgeu; break;
        case LLVMIntUGE: branchOp = Op::Bltu; break;
        case LLVMIntSGT: branchOp = Op::Bge;
                         swap = true; break;
        case LLVMIntSLE: branchOp = Op::Blt;
                         swap = true; break;
        case LLVMIntUGT: branchOp = Op::Bgeu;
                         swap = true; break;
        case LLVMIntULE: branchOp = Op::Bltu;
                         swap = true; break;
        default:
            isCmp = false;
            break;
        }
        if (isCmp)
        {
            wideCmp = isWide(LLVMTypeOf(LLVMGetOperand(cond, 0)));
            a = branchOperand(swap ? o1 : o0, REG_SCRATCH0);
            b = branchOperand(swap ? o0 : o1, REG_SCRATCH0 + 1);
        }
    }

    if (!isCmp)
    {
        // Condition booleenne quelconque : comparer a zero (branche
        // directe, sans passer par setfr).
        a = branchOperand(cond, REG_SCRATCH0);
        b = REG_ZERO;
        branchOp = Op::Beq;
    }

    // Une seule branche conditionnelle : si la condition est fausse,
    // sauter vers l'arete false (label local, donc forward) ; sinon on
    // tombe directement sur l'arete true. Le branchement compare
    // directement ses deux registres (pas de se/setfr).
    int lf = prog_.newLabel();
    Insn jf;
    jf.op = branchOp;
    jf.size = wideCmp ? 3 : 2;
    jf.rb = a;
    jf.rc = b;
    jf.label = lf;
    prog_.emit(jf);

    emitPhiCopies(bb, t);
    Insn bt;
    bt.op = Op::Bra;
    bt.label = bbLabel_[t];
    prog_.emit(bt);

    prog_.mark(lf);
    emitPhiCopies(bb, f);
    Insn bf;
    bf.op = Op::Bra;
    bf.label = bbLabel_[f];
    prog_.emit(bf);
}

void Lowerer::emitSwitch(LLVMValueRef sw, LLVMBasicBlockRef bb)
{
    int swval = loadOperand(LLVMGetOperand(sw, 0), REG_SCRATCH0);
    int n = LLVMGetNumOperands(sw);
    // Layout C API : 0 = valeur, 1 = bloc par defaut, puis des couples
    // (constante, bloc) a partir de l'index 2.
    LLVMBasicBlockRef defr =
        (LLVMBasicBlockRef)LLVMGetOperand(sw, 1);
    for (int i = 2; i + 1 < n; i += 2)
    {
        LLVMValueRef cv = LLVMGetOperand(sw, i);
        LLVMBasicBlockRef dest = (LLVMBasicBlockRef)LLVMGetOperand(sw, i + 1);

        int next = prog_.newLabel();
        int edge = prog_.newLabel();
        int cvr = loadOperand(cv, REG_SCRATCH0 + 1);
        Insn j;
        j.op = Op::Beq;
        j.size = 2;
        j.rb = swval;
        j.rc = cvr;
        j.label = edge;
        prog_.emit(j);
        Insn nj;
        nj.op = Op::Bra;
        nj.label = next;
        prog_.emit(nj);

        prog_.mark(edge);
        emitPhiCopies(bb, dest);
        Insn b;
        b.op = Op::Bra;
        b.label = bbLabel_[dest];
        prog_.emit(b);

        prog_.mark(next);
    }

    LLVMBasicBlockRef def = defr;
    emitPhiCopies(bb, def);
    Insn b;
    b.op = Op::Bra;
    b.label = bbLabel_[def];
    prog_.emit(b);
}

} // namespace dsc
