#include "lower/lowerer.h"

#include "dsc/abi.h"

namespace dsc
{

void Lowerer::emitAddrOfFrame(int dst, uint32_t off)
{
    if (off < 512)
    {
        Insn i;
        i.op = Op::AddI;
        i.size = 2;
        i.ra = dst;
        i.rb = REG_SP;
        i.imm = (int64_t)off;
        prog_.emit(i);
    }
    else
    {
        int tmp = (dst == REG_TMP0) ? REG_TMP0 + 1 : REG_TMP0;
        ax_.emitLi32(tmp, off);
        Insn i;
        i.op = Op::Adds;
        i.size = 2;
        i.ra = dst;
        i.rb = REG_SP;
        i.rc = tmp;
        prog_.emit(i);
    }
}

void Lowerer::storeRegToSlot(int reg, uint32_t off, uint32_t size, bool local)
{
    Insn i;
    i.op = Op::St;
    i.size = (size >= 8) ? 3 : 2;
    i.rb = reg;
    i.rc = REG_SP;
    i.imm = (int64_t)off;
    i.frameOff = (int)off;
    i.frameLocal = local;
    prog_.emit(i);
}

void Lowerer::loadSlotToReg(int reg, uint32_t off, uint32_t size, bool local)
{
    Insn i;
    i.op = Op::Ldu;
    i.size = (size >= 8) ? 3 : 2;
    i.ra = reg;
    i.rb = REG_ZERO;
    i.rc = REG_SP;
    i.imm = (int64_t)off;
    i.frameOff = (int)off;
    i.frameLocal = local;
    prog_.emit(i);
}

void Lowerer::emitGEP(LLVMValueRef gep, int dst)
{
    LLVMValueRef base = LLVMGetOperand(gep, 0);
    LLVMTypeRef cur = LLVMGetElementType(LLVMTypeOf(base));

    int n = LLVMGetNumOperands(gep);
    // Cas frequent : base globale et indices tous constants.
    bool allConst = true;
    for (int i = 1; i < n; ++i)
        if (LLVMGetValueKind(LLVMGetOperand(gep, i)) !=
            LLVMConstantIntValueKind)
            allConst = false;

    if (allConst && LLVMGetValueKind(base) == LLVMGlobalVariableValueKind)
    {
        int64_t off = 0;
        for (int i = 1; i < n; ++i)
        {
            int64_t idx = (int64_t)LLVMConstIntGetSExtValue(
                LLVMGetOperand(gep, i));
            if (i == 1)
            {
                off += idx * (int64_t)typeSize(cur);
                continue;
            }
            switch (LLVMGetTypeKind(cur))
            {
            case LLVMArrayTypeKind:
                cur = LLVMGetElementType(cur);
                off += idx * (int64_t)typeSize(cur);
                break;
            case LLVMStructTypeKind:
                off += (int64_t)structFieldOffset(cur, (unsigned)idx);
                cur = LLVMStructGetTypeAtIndex(cur, (unsigned)idx);
                break;
            case LLVMPointerTypeKind:
                cur = LLVMGetElementType(cur);
                off += idx * (int64_t)typeSize(cur);
                break;
            default:
                fail("GEP constant invalide");
            }
        }
        ax_.emitLi32Sym(dst, globalName(base), off);
        return;
    }

    loadValue(base, dst);

    for (int i = 1; i < n; ++i)
    {
        LLVMValueRef idxv = LLVMGetOperand(gep, i);
        LLVMValueKind k = LLVMGetValueKind(idxv);
        bool isConst = (k == LLVMConstantIntValueKind);
        int64_t idx = isConst
                          ? (int64_t)LLVMConstIntGetSExtValue(idxv)
                          : 0;

        uint32_t elemSize = 1;
        if (i == 1)
        {
            elemSize = typeSize(cur);
            if (isConst)
            {
                addConstToReg(dst, dst, idx * (int64_t)elemSize);
                continue;
            }
            loadValue(idxv, REG_SCRATCH0 + 1);
            if (elemSize != 1)
            {
                if ((elemSize & (elemSize - 1)) == 0)
                {
                    int sh = 0;
                    uint32_t x = elemSize;
                    while (x > 1) { x >>= 1; ++sh; }
                    ax_.shiftImm(REG_SCRATCH0 + 1,
                                 REG_SCRATCH0 + 1, sh);
                    Insn tr;
                    tr.op = Op::Adds;
                    tr.size = 2;
                    tr.ra = REG_SCRATCH0 + 1;
                    tr.rb = REG_SCRATCH0 + 1;
                    tr.rc = REG_ZERO;
                    prog_.emit(tr);
                }
                else
                {
                    ax_.emitLi32(REG_TMP0, elemSize);
                    Insn m;
                    m.op = Op::Mul;
                    m.size = 2;
                    m.rb = REG_SCRATCH0 + 1;
                    m.rc = REG_TMP0;
                    prog_.emit(m);
                    Insn g;
                    g.op = Op::GetmdP;
                    g.ra = REG_SCRATCH0 + 1;
                    prog_.emit(g);
                }
            }
            Insn a;
            a.op = Op::Adds;
            a.size = 2;
            a.ra = dst;
            a.rb = dst;
            a.rc = REG_SCRATCH0 + 1;
            prog_.emit(a);
            continue;
        }

        switch (LLVMGetTypeKind(cur))
        {
        case LLVMArrayTypeKind:
            cur = LLVMGetElementType(cur);
            elemSize = typeSize(cur);
            break;
        case LLVMStructTypeKind:
        {
            if (!isConst)
                fail("indice dynamique dans une structure");
            int64_t off = (int64_t)structFieldOffset(cur, (unsigned)idx);
            addConstToReg(dst, dst, off);
            cur = LLVMStructGetTypeAtIndex(cur, (unsigned)idx);
            continue;
        }
        case LLVMPointerTypeKind:
            cur = LLVMGetElementType(cur);
            elemSize = typeSize(cur);
            break;
        default:
            fail("GEP sur un type non agrege");
        }

        if (isConst)
        {
            addConstToReg(dst, dst, idx * (int64_t)elemSize);
        }
        else
        {
            loadValue(idxv, REG_SCRATCH0 + 1);
            if (elemSize != 1)
            {
                if ((elemSize & (elemSize - 1)) == 0)
                {
                    int sh = 0;
                    uint32_t x = elemSize;
                    while (x > 1) { x >>= 1; ++sh; }
                    ax_.shiftImm(REG_SCRATCH0 + 1,
                                 REG_SCRATCH0 + 1, sh);
                    Insn tr;
                    tr.op = Op::Adds;
                    tr.size = 2;
                    tr.ra = REG_SCRATCH0 + 1;
                    tr.rb = REG_SCRATCH0 + 1;
                    tr.rc = REG_ZERO;
                    prog_.emit(tr);
                }
                else
                {
                    ax_.emitLi32(REG_TMP0, elemSize);
                    Insn m;
                    m.op = Op::Mul;
                    m.size = 2;
                    m.rb = REG_SCRATCH0 + 1;
                    m.rc = REG_TMP0;
                    prog_.emit(m);
                    Insn g;
                    g.op = Op::GetmdP;
                    g.ra = REG_SCRATCH0 + 1;
                    prog_.emit(g);
                }
            }
            Insn a;
            a.op = Op::Adds;
            a.size = 2;
            a.ra = dst;
            a.rb = dst;
            a.rc = REG_SCRATCH0 + 1;
            prog_.emit(a);
        }
    }
}

bool Lowerer::analyzeIndexedGep(LLVMValueRef v, IndexedGep &out)
{
    if (LLVMGetValueKind(v) != LLVMInstructionValueKind)
        return false;
    if (LLVMGetInstructionOpcode(v) != LLVMGetElementPtr)
        return false;

    LLVMValueRef base = LLVMGetOperand(v, 0);
    LLVMTypeRef cur = LLVMGetElementType(LLVMTypeOf(base));
    int n = LLVMGetNumOperands(v);

    int64_t prefix = 0;
    int64_t suffix = 0;
    bool haveIndex = false;
    bool afterIndex = false;

    for (int i = 1; i < n; ++i)
    {
        LLVMValueRef idxv = LLVMGetOperand(v, i);
        bool isConst = (LLVMGetValueKind(idxv) == LLVMConstantIntValueKind);
        int64_t idx = isConst ? (int64_t)LLVMConstIntGetSExtValue(idxv) : 0;
        uint32_t elemSize = 1;

        if (i == 1)
        {
            // Premier indice : arithmetique de pointeur sur le type pointe.
            elemSize = typeSize(cur);
        }
        else
        {
            switch (LLVMGetTypeKind(cur))
            {
            case LLVMArrayTypeKind:
                cur = LLVMGetElementType(cur);
                elemSize = typeSize(cur);
                break;
            case LLVMStructTypeKind:
            {
                if (!isConst)
                    return false; // pas d'index dynamique dans un struct
                int64_t off = (int64_t)structFieldOffset(cur, (unsigned)idx);
                cur = LLVMStructGetTypeAtIndex(cur, (unsigned)idx);
                if (afterIndex)
                    suffix += off;
                else
                    prefix += off;
                continue;
            }
            case LLVMPointerTypeKind:
                cur = LLVMGetElementType(cur);
                elemSize = typeSize(cur);
                break;
            default:
                return false;
            }
        }

        if (isConst)
        {
            int64_t off = idx * (int64_t)elemSize;
            if (afterIndex)
                suffix += off;
            else
                prefix += off;
            continue;
        }

        // Un seul index dynamique, i32, taille delement puissance de deux
        // et decalage encodable dans imm3 (0..7).
        if (haveIndex)
            return false;
        if (intBits(LLVMTypeOf(idxv)) != 32)
            return false;
        if (elemSize == 0 || (elemSize & (elemSize - 1)) != 0)
            return false;
        int shift = 0;
        uint32_t x = elemSize;
        while (x > 1)
        {
            x >>= 1;
            ++shift;
        }
        if (shift > 7)
            return false;

        out.index = idxv;
        out.shift = shift;
        haveIndex = true;
        afterIndex = true;
    }

    if (!haveIndex)
        return false;

    out.base = base;
    out.disp = prefix + suffix;
    if (out.disp < -(1 << 24) || out.disp >= (1 << 24))
        return false;
    return true;
}

bool Lowerer::allUsesAreIndexedLoads(LLVMValueRef gep)
{
    for (LLVMUseRef u = LLVMGetFirstUse(gep); u; u = LLVMGetNextUse(u))
    {
        LLVMValueRef user = LLVMGetUser(u);
        if (LLVMGetValueKind(user) != LLVMInstructionValueKind)
            return false;
        if (LLVMGetInstructionOpcode(user) != LLVMLoad)
            return false;
        if (LLVMGetOperand(user, 0) != gep)
            return false;
    }
    return true;
}

bool Lowerer::indexedCacheStillValid() const
{
    if (!idxCacheValid_ || idxCacheReg_ < 0 ||
        idxCacheMark_ > prog_.items.size())
        return false;

    for (size_t k = idxCacheMark_; k < prog_.items.size(); ++k)
    {
        const Item &it = prog_.items[k];
        if (it.isLabel)
            return false;
        switch (it.insn.op)
        {
        case Op::Call:
        case Op::CallR:
        case Op::Jump:
        case Op::JumpR:
        case Op::Halt:
        case Op::Bra:
        case Op::Beq:
        case Op::Bne:
        case Op::Blt:
        case Op::Bge:
        case Op::Bltu:
        case Op::Bgeu:
            return false;
        default:
            break;
        }
        if (it.insn.ra == idxCacheReg_)
            return false;
    }
    return true;
}

void Lowerer::emitIndexedLoad(LLVMValueRef inst, const IndexedGep &ig,
                              bool isFloat)
{
    int base;
    bool hit = (idxCacheBase_ == ig.base &&
                idxCacheIndex_ == ig.index &&
                idxCacheShift_ == ig.shift &&
                indexedCacheStillValid());

    if (hit)
    {
        // Meme base + index<<shift que le champ precedent : l'adresse est
        // deja dans le registre, seul le deplacement change.
        base = idxCacheReg_;
    }
    else
    {
        idxCacheValid_ = false;
        base = REG_SCRATCH0;
        int index = REG_SCRATCH0 + 1;
        loadValue(ig.base, base);
        loadValue(ig.index, index);

        // L'adresse est calculee avec un adds 32 bits : la VM ne tronque
        // pas l'adresse d'un ldu indexe, donc un index negatif zero-etendu
        // (0xFFFFFFFE) decale en 64 bits donnerait une adresse enorme. On
        // garde donc le decalage separe et l'addition finale en .l, qui
        // tronque a 32 bits, tout en repliant les offsets constants dans
        // le deplacement du load.
        if (ig.shift != 0)
        {
            Insn sh;
            sh.op = Op::Lsl;
            sh.size = 2;
            sh.ra = index;
            sh.rb = index;
            sh.rc = -1; // decalage immediat
            sh.imm = ig.shift;
            prog_.emit(sh);
        }
        Insn a;
        a.op = Op::Adds;
        a.size = 2;
        a.ra = base;
        a.rb = base;
        a.rc = index;
        prog_.emit(a);

        idxCacheBase_ = ig.base;
        idxCacheIndex_ = ig.index;
        idxCacheShift_ = ig.shift;
        idxCacheReg_ = base;
        idxCacheMark_ = prog_.items.size();
        idxCacheValid_ = true;
    }

    if (isFloat)
    {
        int fr = floatRegFor(inst);
        int d = fr >= 0 ? fr : abi::kFloatScratch0;
        Insn l;
        l.op = Op::Fld;
        l.size = 2;
        l.ra = d;
        l.rb = REG_ZERO;
        l.rc = base;
        l.imm = ig.disp;
        prog_.emit(l);
        if (d == base)
            idxCacheValid_ = false;
        storeFloatResult(inst, d);
        return;
    }

    LLVMTypeRef rt = LLVMTypeOf(inst);
    int d = resultReg(inst, REG_SCRATCH0 + 2);
    Insn l;
    l.op = Op::Ldu;
    l.size = memSizeCode(rt);
    l.ra = d;
    l.rb = REG_ZERO;
    l.rc = base;
    l.imm = ig.disp;
    prog_.emit(l);
    if (d == base)
        idxCacheValid_ = false;
    if (isInt(rt) && intBits(rt) < 32)
        emitMask(d, d, intBits(rt));
    storeResult(inst, d);
}

void Lowerer::emitMemCpy(LLVMValueRef call, bool memsetLike)
{
    loadValue(LLVMGetOperand(call, 0), REG_SCRATCH0);     // dst
    if (memsetLike)
        loadValue(LLVMGetOperand(call, 1), REG_SCRATCH0 + 1); // val
    else
        loadValue(LLVMGetOperand(call, 1), REG_SCRATCH0 + 1); // src
    loadValue(LLVMGetOperand(call, 2), REG_SCRATCH0 + 2);     // len

    int loop = prog_.newLabel();
    int done = prog_.newLabel();

    prog_.mark(loop);
    // if len == 0 -> done
    Insn jd;
    jd.op = Op::Beq;
    jd.size = 2;
    jd.rb = REG_SCRATCH0 + 2;
    jd.rc = REG_ZERO;
    jd.label = done;
    prog_.emit(jd);

    if (memsetLike)
    {
        Insn st;
        st.op = Op::St;
        st.size = 0;
        st.rb = REG_SCRATCH0 + 1;
        st.rc = REG_SCRATCH0;
        prog_.emit(st);
    }
    else
    {
        Insn ld;
        ld.op = Op::Ldu;
        ld.size = 0;
        ld.ra = REG_SCRATCH0 + 3;
        ld.rb = REG_ZERO;
        ld.rc = REG_SCRATCH0 + 1;
        prog_.emit(ld);
        Insn st;
        st.op = Op::St;
        st.size = 0;
        st.rb = REG_SCRATCH0 + 3;
        st.rc = REG_SCRATCH0;
        prog_.emit(st);
        Insn incs;
        incs.op = Op::AddI;
        incs.size = 2;
        incs.ra = REG_SCRATCH0 + 1;
        incs.rb = REG_SCRATCH0 + 1;
        incs.imm = 1;
        prog_.emit(incs);
    }

    Insn incd;
    incd.op = Op::AddI;
    incd.size = 2;
    incd.ra = REG_SCRATCH0;
    incd.rb = REG_SCRATCH0;
    incd.imm = 1;
    prog_.emit(incd);

    Insn one;
    one.op = Op::Movei;
    one.ra = REG_SCRATCH0 + 4;
    one.imm = 1;
    prog_.emit(one);
    Insn dec;
    dec.op = Op::Subs;
    dec.size = 2;
    dec.ra = REG_SCRATCH0 + 2;
    dec.rb = REG_SCRATCH0 + 2;
    dec.rc = REG_SCRATCH0 + 4;
    prog_.emit(dec);

    Insn back;
    back.op = Op::Bra;
    back.label = loop;
    prog_.emit(back);

    prog_.mark(done);
    (void)call;
}

} // namespace dsc
