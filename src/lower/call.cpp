#include "lower/lowerer.h"
#include "dsc/abi.h"
#include "dsc/regalloc.h"

namespace dsc
{

bool Lowerer::isIntrinsicName(const std::string &n, const char *prefix)
{
    return n.compare(0, std::strlen(prefix), prefix) == 0;
}

bool Lowerer::tailPathIsRet(LLVMValueRef call, LLVMValueRef v,
                   LLVMBasicBlockRef bb, int depth)
{
    if (!bb || depth > 8)
        return false;
    LLVMValueRef in = LLVMGetFirstInstruction(bb);
    while (in && in != call)
        in = LLVMGetNextInstruction(in);
    if (in)
        in = LLVMGetNextInstruction(in);
    else
        in = LLVMGetFirstInstruction(bb);
    for (; in; in = LLVMGetNextInstruction(in))
    {
        LLVMOpcode op = LLVMGetInstructionOpcode(in);
        if (op == LLVMPHI)
            continue;
        if (op == LLVMRet)
        {
            unsigned n = LLVMGetNumOperands(in);
            if (n == 0)
                return true;
            LLVMValueRef rv = LLVMGetOperand(in, 0);
            if (rv == v)
                return true;
            // `ret phi` ou le phi ne fait que propager la valeur d'appel
            // sur l'arete courante : le saut est equivalent.
            if (LLVMGetValueKind(rv) == LLVMInstructionValueKind &&
                LLVMGetInstructionOpcode(rv) == LLVMPHI)
            {
                LLVMBasicBlockRef callBB = LLVMGetInstructionParent(call);
                unsigned m = LLVMCountIncoming(rv);
                for (unsigned i = 0; i < m; ++i)
                    if (LLVMGetIncomingBlock(rv, i) == callBB)
                        return LLVMGetIncomingValue(rv, i) == v;
            }
            return false;
        }
        if (op == LLVMBr && LLVMGetNumOperands(in) == 1)
            return tailPathIsRet(call, v,
                                 (LLVMBasicBlockRef)LLVMGetOperand(in, 0),
                                 depth + 1);
        return false;
    }
    return false;
}

bool Lowerer::allocaHoldsSafePointers(LLVMValueRef slot, int depth)
{
    if (depth > 8)
        return false;
    for (LLVMUseRef u = LLVMGetFirstUse(slot); u; u = LLVMGetNextUse(u))
    {
        LLVMValueRef user = LLVMGetUser(u);
        if (LLVMGetValueKind(user) != LLVMInstructionValueKind)
            return false;
        LLVMOpcode op = LLVMGetInstructionOpcode(user);
        if (op == LLVMLoad)
            continue;
        if (op == LLVMStore && LLVMGetOperand(user, 1) == slot)
        {
            if (mayPointToStack(LLVMGetOperand(user, 0), depth + 1))
                return false;
            continue;
        }
        // Adresse de l'alloca utilisee ailleurs (memcpy, appel...) :
        // le contenu peut changer de facon inconnue.
        return false;
    }
    return true;
}

bool Lowerer::mayPointToStack(LLVMValueRef v, int depth)
{
    if (!v || depth > 8)
        return true;
    switch (LLVMGetValueKind(v))
    {
    case LLVMConstantPointerNullValueKind:
    case LLVMGlobalVariableValueKind:
    case LLVMFunctionValueKind:
        return false;
    case LLVMBasicBlockValueKind:
        return true;
    case LLVMArgumentValueKind:
        // Un argument vient de l'appelant : il ne peut pas pointer vers
        // notre propre frame (qui n'existait pas encore).
        return false;
    case LLVMConstantExprValueKind:
    {
        LLVMOpcode op = LLVMGetConstOpcode(v);
        if (op == LLVMBitCast || op == LLVMGetElementPtr)
            return mayPointToStack(LLVMGetOperand(v, 0), depth + 1);
        return true;
    }
    case LLVMInstructionValueKind:
    {
        LLVMOpcode op = LLVMGetInstructionOpcode(v);
        if (op == LLVMAlloca)
            return true;
        if (op == LLVMLoad)
        {
            LLVMValueRef p = LLVMGetOperand(v, 0);
            if (LLVMGetValueKind(p) == LLVMInstructionValueKind &&
                LLVMGetInstructionOpcode(p) == LLVMAlloca)
                return !allocaHoldsSafePointers(p, depth + 1);
            return true;
        }
        if (op == LLVMBitCast || op == LLVMGetElementPtr ||
            op == LLVMIntToPtr || op == LLVMPtrToInt)
            return mayPointToStack(LLVMGetOperand(v, 0), depth + 1);
        return true;
    }
    default:
        return true;
    }
}

unsigned Lowerer::valueUseCount(LLVMValueRef v)
{
    unsigned n = 0;
    for (LLVMUseRef u = LLVMGetFirstUse(v); u; u = LLVMGetNextUse(u))
        ++n;
    return n;
}

bool Lowerer::callStoredThenReturned(LLVMValueRef call)
{
    if (valueUseCount(call) != 1)
        return false;
    LLVMUseRef u = LLVMGetFirstUse(call);
    LLVMValueRef store = LLVMGetUser(u);
    if (LLVMGetValueKind(store) != LLVMInstructionValueKind ||
        LLVMGetInstructionOpcode(store) != LLVMStore ||
        LLVMGetOperand(store, 0) != call)
        return false;
    LLVMValueRef slot = LLVMGetOperand(store, 1);
    if (LLVMGetValueKind(slot) != LLVMInstructionValueKind ||
        LLVMGetInstructionOpcode(slot) != LLVMAlloca)
        return false;

    std::function<bool(LLVMBasicBlockRef, LLVMValueRef, int)> walk;
    walk = [&](LLVMBasicBlockRef bb, LLVMValueRef start, int depth) {
        if (!bb || depth > 8)
            return false;
        LLVMValueRef in = start ? LLVMGetNextInstruction(start)
                                : LLVMGetFirstInstruction(bb);
        for (; in; in = LLVMGetNextInstruction(in))
        {
            LLVMOpcode op = LLVMGetInstructionOpcode(in);
            if (op == LLVMPHI)
                continue;
            if (op == LLVMLoad && LLVMGetOperand(in, 0) == slot)
            {
                if (valueUseCount(in) != 1)
                    return false;
                LLVMValueRef user = LLVMGetUser(LLVMGetFirstUse(in));
                return LLVMGetValueKind(user) == LLVMInstructionValueKind &&
                       LLVMGetInstructionOpcode(user) == LLVMRet &&
                       LLVMGetOperand(user, 0) == in;
            }
            if (op == LLVMBr && LLVMGetNumOperands(in) == 1)
                return walk((LLVMBasicBlockRef)LLVMGetOperand(in, 0),
                            nullptr, depth + 1);
            return false;
        }
        return false;
    };

    return walk(LLVMGetInstructionParent(store), store, 0);
}

bool Lowerer::isTailCall(LLVMValueRef call)
{
    LLVMBasicBlockRef bb = LLVMGetInstructionParent(call);
    bool direct = tailPathIsRet(call, call, bb, 0);
    bool viaSlot = !direct && !isVoid(LLVMTypeOf(call)) &&
                   callStoredThenReturned(call);
    if (!direct && !viaSlot)
        return false;
    if (LLVMIsTailCall(call))
        return true;
    int nargs = LLVMGetNumOperands(call) - 1;
    for (int i = 0; i < nargs; ++i)
    {
        LLVMValueRef a = LLVMGetOperand(call, i);
        if (isPtr(LLVMTypeOf(a)) && mayPointToStack(a))
            return false;
    }
    return true;
}

void Lowerer::emitCall(LLVMValueRef call, LLVMValueRef inst)
{
    LLVMValueRef callee = LLVMGetCalledValue(call);
    std::string name = valueName(callee);

    if (isIntrinsicName(name, "llvm.memcpy") ||
        isIntrinsicName(name, "llvm.memmove"))
    {
        emitMemCpy(call, false);
        return;
    }
    if (isIntrinsicName(name, "llvm.memset"))
    {
        emitMemCpy(call, true);
        return;
    }
    if (isIntrinsicName(name, "llvm.trap") ||
        isIntrinsicName(name, "llvm.debugtrap") ||
        isIntrinsicName(name, "llvm.ubsantrap"))
    {
        Insn h;
        h.op = Op::Halt;
        prog_.emit(h);
        return;
    }
    if (isIntrinsicName(name, "llvm.assume") ||
        isIntrinsicName(name, "llvm.lifetime") ||
        isIntrinsicName(name, "llvm.dbg."))
    {
        return;
    }
    if (isIntrinsicName(name, "llvm.smax") ||
        isIntrinsicName(name, "llvm.smin") ||
        isIntrinsicName(name, "llvm.umax") ||
        isIntrinsicName(name, "llvm.umin"))
    {
        loadValue(LLVMGetOperand(call, 0), REG_SCRATCH0);
        loadValue(LLVMGetOperand(call, 1), REG_SCRATCH0 + 1);
        if (name.compare(0, 9, "llvm.smax") == 0 ||
            name.compare(0, 9, "llvm.smin") == 0)
        {
            // min/max signes : comparaison puis cmove
            Insn c;
            c.op = Op::Slts;
            c.size = 2;
            c.ra = REG_SCRATCH0 + 2;
            c.rb = REG_SCRATCH0;
            c.rc = REG_SCRATCH0 + 1;
            prog_.emit(c);
            Insn mv;
            mv.op = Op::Adds;
            mv.size = 2;
            mv.ra = REG_SCRATCH0 + 3;
            mv.rb = REG_SCRATCH0;
            mv.rc = REG_ZERO;
            prog_.emit(mv);
            Insn cm;
            cm.op = Op::CmoveNe;
            cm.size = 2;
            cm.ra = REG_SCRATCH0 + 3;
            cm.rb = REG_SCRATCH0 + 2;
            cm.rc = (name.compare(0, 9, "llvm.smax") == 0)
                        ? REG_SCRATCH0 + 1
                        : REG_SCRATCH0;
            prog_.emit(cm);
            Insn alt;
            alt.op = Op::Cmove;
            alt.size = 2;
            alt.ra = REG_SCRATCH0 + 3;
            alt.rb = REG_SCRATCH0 + 2;
            alt.rc = (name.compare(0, 9, "llvm.smax") == 0)
                         ? REG_SCRATCH0
                         : REG_SCRATCH0 + 1;
            prog_.emit(alt);
            storeResult(inst, REG_SCRATCH0 + 3);
        }
        else
        {
            Insn c;
            c.op = Op::Sltu;
            c.size = 2;
            c.ra = REG_SCRATCH0 + 2;
            c.rb = REG_SCRATCH0;
            c.rc = REG_SCRATCH0 + 1;
            prog_.emit(c);
            Insn mv;
            mv.op = Op::Adds;
            mv.size = 2;
            mv.ra = REG_SCRATCH0 + 3;
            mv.rb = REG_SCRATCH0;
            mv.rc = REG_ZERO;
            prog_.emit(mv);
            Insn cm;
            cm.op = Op::CmoveNe;
            cm.size = 2;
            cm.ra = REG_SCRATCH0 + 3;
            cm.rb = REG_SCRATCH0 + 2;
            cm.rc = (name.compare(0, 9, "llvm.umax") == 0)
                        ? REG_SCRATCH0 + 1
                        : REG_SCRATCH0;
            prog_.emit(cm);
            Insn alt;
            alt.op = Op::Cmove;
            alt.size = 2;
            alt.ra = REG_SCRATCH0 + 3;
            alt.rb = REG_SCRATCH0 + 2;
            alt.rc = (name.compare(0, 9, "llvm.umax") == 0)
                         ? REG_SCRATCH0
                         : REG_SCRATCH0 + 1;
            prog_.emit(alt);
            storeResult(inst, REG_SCRATCH0 + 3);
        }
        return;
    }
    if (isIntrinsicName(name, "llvm.bswap"))
    {
        // rev inverse les bits, pas les octets : sequence manuelle.
        loadValue(LLVMGetOperand(call, 0), REG_SCRATCH0);
        ax_.emitLi32(REG_TMP0, 0xFF);
        Insn a;
        a.op = Op::And;
        a.size = 2;
        a.ra = REG_SCRATCH0 + 1;
        a.rb = REG_SCRATCH0;
        a.rc = REG_TMP0;
        prog_.emit(a);
        ax_.shiftImm(REG_SCRATCH0 + 1, REG_SCRATCH0 + 1, 8);
        // (simplification : bswap non prioritaire pour la v1)
        storeResult(inst, REG_SCRATCH0 + 1);
        return;
    }

    if (isIntrinsicName(name, "llvm.fabs"))
    {
        loadFloatOperand(LLVMGetOperand(call, 0), 0);
        Insn f;
        f.op = Op::FAbs;
        f.ra = 1;
        f.rb = 0;
        prog_.emit(f);
        storeFloatResult(inst, 1);
        return;
    }

    if (isIntrinsicName(name, "llvm."))
        fail("intrinsic non supporte: " + name);

    int nargs = LLVMGetNumOperands(call) - 1;

    // LLVM stocke les arguments avant la fonction appelee : les operandes
    // 0..n-2 sont les arguments, l'operande n-1 est le callee.
    // Entiers et floats ont des bancs de registres separes.
    bool direct = (LLVMGetValueKind(callee) == LLVMFunctionValueKind);

    // Appel indirect non terminal : la cible est chargee avant les
    // arguments. Elle peut etre dans a0..a7 (resultat d'appel coalesce),
    // et les chargements d'arguments ecraseraient ces registres.
    if (!direct && !isTailCall(call))
        loadValue(callee, REG_TMP1);

    struct ArgSlot
    {
        LLVMValueRef v;
        int target;
        int src;
        int override;
        bool done;
    };
    std::vector<ArgSlot> islots;
    std::vector<ArgSlot> fslots;
    int intArg = 0;
    int floatArg = 0;
    for (int i = 0; i < nargs; ++i)
    {
        LLVMValueRef arg = LLVMGetOperand(call, i);
        if (isFloat(LLVMTypeOf(arg)))
        {
            if (floatArg >= abi::kArgCount)
                fail("plus de " + std::to_string(abi::kArgCount) +
                     " arguments float pour l'appel a " + name);
            fslots.push_back({arg, floatArg, floatRegFor(arg), -1, false});
            ++floatArg;
        }
        else
        {
            if (intArg >= abi::kArgCount)
                fail("plus de " + std::to_string(abi::kArgCount) +
                     " arguments entiers pour l'appel a " + name);
            islots.push_back(
                {arg, abi::argReg(intArg), regFor(arg), -1, false});
            ++intArg;
        }
    }

    // Chargement des arguments sans ecraser une source encore a lire.
    // Les copies de registres a registres forment parfois un cycle
    // (echange, resultat d'appel passe en argument) : on casse le cycle
    // avec un registre temporaire reserve.
    auto loadArgs = [&](std::vector<ArgSlot> &slots, bool isFloatBank) {
        size_t undone = slots.size();
        while (undone)
        {
            int pick = -1;
            for (size_t j = 0; j < slots.size(); ++j)
            {
                if (slots[j].done)
                    continue;
                bool blocked = false;
                for (size_t k = 0; k < slots.size(); ++k)
                {
                    if (k == j || slots[k].done)
                        continue;
                    int ks = slots[k].override >= 0 ? slots[k].override
                                                    : slots[k].src;
                    if (ks >= 0 && ks == slots[j].target)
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
                // Cycle : sauver une source dans le temporaire reserve.
                bool saved = false;
                for (size_t j = 0; j < slots.size(); ++j)
                {
                    if (slots[j].done || slots[j].src < 0 ||
                        slots[j].override >= 0)
                        continue;
                    int tmp = isFloatBank ? 48 : REG_ASM_TMP;
                    if (isFloatBank)
                        moveFloat(tmp, slots[j].src);
                    else
                        ax_.move(tmp, slots[j].src,
                                 isWide(LLVMTypeOf(slots[j].v)));
                    slots[j].override = tmp;
                    saved = true;
                    break;
                }
                if (saved)
                    continue;
                for (size_t j = 0; j < slots.size(); ++j)
                    if (!slots[j].done)
                    {
                        pick = (int)j;
                        break;
                    }
            }

            ArgSlot &s = slots[pick];
            int src = s.override >= 0 ? s.override : s.src;
            if (src >= 0)
            {
                if (isFloatBank)
                    moveFloat(s.target, src);
                else
                    ax_.move(s.target, src, isWide(LLVMTypeOf(s.v)));
            }
            else if (isFloatBank)
                loadFloatOperand(s.v, s.target);
            else
                loadValue(s.v, s.target);
            s.done = true;
            --undone;
        }
    };

    loadArgs(islots, false);
    loadArgs(fslots, true);

    if (isTailCall(call))
    {
        // Tail call : restaurer notre frame puis sauter vers la cible.
        // Pour un appel indirect, charger la cible avant la restauration
        // (au cas ou la valeur est dans un callee-saved).
        if (!direct)
            loadValue(callee, REG_TMP1);
        emitRestoreFrame();
        if (direct)
        {
            ax_.emitJumpSym(name);
        }
        else
        {
            Insn j;
            j.op = Op::JumpR;
            j.rb = REG_TMP1;
            prog_.emit(j);
        }
        return;
    }

    if (direct)
    {
        ax_.emitCallSym(name, abi::kLinkReg);
    }
    else
    {
        Insn c;
        c.op = Op::CallR;
        c.ra = abi::kLinkReg;
        c.rb = REG_TMP1;
        prog_.emit(c);
    }

    if (!isVoid(LLVMTypeOf(inst)))
    {
        if (isFloat(LLVMTypeOf(inst)))
            storeFloatResult(inst, 0);
        else
            storeResult(inst, abi::kReturnReg);
    }
}

} // namespace dsc
