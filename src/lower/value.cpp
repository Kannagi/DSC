#include "lower/lowerer.h"

namespace dsc
{

void Lowerer::storeResult(LLVMValueRef inst, int reg)
{
    auto rit = regOf_.find(inst);
    if (rit != regOf_.end())
    {
        ax_.move(rit->second, reg, isWide(LLVMTypeOf(inst)));
        return;
    }
    auto it = slots_.find(inst);
    if (it == slots_.end())
        fail("valeur sans emplacement (store): " + valueDesc(inst));
    storeRegToSlot(reg, it->second.off, it->second.size);
}

int Lowerer::regFor(LLVMValueRef v) const
{
    auto it = regOf_.find(v);
    return it == regOf_.end() ? -1 : it->second;
}

int Lowerer::floatRegFor(LLVMValueRef v) const
{
    auto it = floatRegOf_.find(v);
    return it == floatRegOf_.end() ? -1 : it->second;
}

void Lowerer::moveFloat(int dst, int src)
{
    if (dst == src)
        return;
    Insn m;
    m.op = Op::FMove;
    m.ra = dst;
    m.rb = src;
    prog_.emit(m);
}

int Lowerer::loadOperand(LLVMValueRef v, int scratch)
{
    int r = regFor(v);
    if (r >= 0)
        return r;

    LLVMValueKind k = LLVMGetValueKind(v);
    if (k == LLVMConstantIntValueKind)
    {
        LLVMTypeRef t = LLVMTypeOf(v);
        if (isInt(t) && intBits(t) <= 32 &&
            LLVMConstIntGetZExtValue(v) == 0)
            return REG_ZERO;
    }
    if (k == LLVMConstantPointerNullValueKind ||
        k == LLVMUndefValueValueKind || k == LLVMPoisonValueValueKind)
        return REG_ZERO;

    loadValue(v, scratch);
    return scratch;
}

int Lowerer::resultReg(LLVMValueRef inst, int scratch)
{
    int r = regFor(inst);
    return r >= 0 ? r : scratch;
}

void Lowerer::addConstToReg(int dst, int base, int64_t value)
{
    if (value == 0)
    {
        if (dst != base)
        {
            Insn i;
            i.op = Op::Adds;
            i.size = 2;
            i.ra = dst;
            i.rb = base;
            i.rc = REG_ZERO;
            prog_.emit(i);
        }
        return;
    }
    // L'immediat add couvre desormais 32 bits (forme eimm + extension word1).
    if (value >= -(1LL << 31) && value <= (1LL << 31) - 1)
    {
        Insn i;
        i.op = Op::AddI;
        i.size = 2;
        i.ra = dst;
        i.rb = base;
        i.imm = value;
        prog_.emit(i);
        return;
    }
    int tmp = REG_TMP0;
    while (tmp == dst || tmp == base)
        ++tmp;
    ax_.emitLi32(tmp, value);
    Insn i;
    i.op = Op::Adds;
    i.size = 2;
    i.ra = dst;
    i.rb = base;
    i.rc = tmp;
    prog_.emit(i);
}

void Lowerer::emitLi64(int dst, uint64_t v)
{
    if (v <= 0xFFFFFFFFULL)
    {
        ax_.emitLi32(dst, (uint32_t)v);
        return;
    }

    // Utilise uniquement t4/t5 pour ne pas ecraser t0..t3, qui peuvent
    // contenir des operandes vivants au moment du chargement.
    int t = REG_ASM_TMP;
    int s = REG_ASM_TMP + 1;
    auto raw = [&](uint32_t x) {
        int32_t sx = (int32_t)x;
        if (sx >= -(1 << 18) && sx < (1 << 18))
        {
            Insn m;
            m.op = Op::Movei;
            m.ra = t;
            m.imm = sx;
            prog_.emit(m);
            return;
        }
        Insn m;
        m.op = Op::Movei;
        m.ra = t;
        m.imm = (x >> 16) & 0xFFFF;
        prog_.emit(m);
        ax_.shiftImm(t, t, 16);
        m.ra = s;
        m.imm = x & 0xFFFF;
        prog_.emit(m);
        Insn a;
        a.op = Op::Adds;
        a.size = 2;
        a.ra = t;
        a.rb = t;
        a.rc = s;
        prog_.emit(a);
    };

    raw((uint32_t)v);
    Insn st;
    st.op = Op::St;
    st.size = 2;
    st.rb = t;
    st.rc = REG_SP;
    st.imm = (int64_t)constTmpOff_;
    st.frameOff = (int)constTmpOff_;
    prog_.emit(st);

    raw((uint32_t)(v >> 32));
    Insn st2;
    st2.op = Op::St;
    st2.size = 2;
    st2.rb = t;
    st2.rc = REG_SP;
    st2.imm = (int64_t)constTmpOff_ + 4;
    st2.frameOff = (int)constTmpOff_ + 4;
    prog_.emit(st2);

    Insn ld;
    ld.op = Op::Ldu;
    ld.size = 3;
    ld.ra = dst;
    ld.rb = REG_ZERO;
    ld.rc = REG_SP;
    ld.imm = (int64_t)constTmpOff_;
    ld.frameOff = (int)constTmpOff_;
    prog_.emit(ld);
}

void Lowerer::emitConstInt(int dst, LLVMValueRef c)
{
    LLVMTypeRef t = LLVMTypeOf(c);
    if (LLVMGetValueKind(c) == LLVMConstantFPValueKind)
    {
        if (!isFloat(t))
            fail("constante double non supportee");
        int loses = 0;
        double d = LLVMConstRealGetDouble(c, &loses);
        float f = (float)d;
        uint32_t bits = 0;
        std::memcpy(&bits, &f, sizeof(bits));
        ax_.emitLi32(dst, bits);
        return;
    }
    if (!isInt(t))
        fail("constante non entiere non supportee");
    if (intBits(t) > 32)
    {
        emitLi64(dst, LLVMConstIntGetZExtValue(c));
        return;
    }
    ax_.emitLi32(dst, (uint32_t)LLVMConstIntGetZExtValue(c));
}

bool Lowerer::tryConstGEP(LLVMValueRef c, std::string &sym, int64_t &off)
{
    // Bitcast/pointeur d'un global ou d'une fonction : adresse du symbole.
    if (LLVMGetValueKind(c) == LLVMGlobalVariableValueKind)
    {
        sym = globalName(c);
        off = 0;
        return true;
    }
    if (LLVMGetValueKind(c) == LLVMFunctionValueKind)
    {
        sym = valueName(c);
        off = 0;
        return true;
    }
    if (LLVMGetValueKind(c) != LLVMConstantExprValueKind)
        return false;
    LLVMOpcode op = LLVMGetConstOpcode(c);
    if (op == LLVMBitCast || op == LLVMPtrToInt || op == LLVMIntToPtr)
        return tryConstGEP(LLVMGetOperand(c, 0), sym, off);

    if (op != LLVMGetElementPtr)
        return false;

    LLVMValueRef base = LLVMGetOperand(c, 0);
    if (LLVMGetValueKind(base) == LLVMGlobalVariableValueKind)
    {
        sym = globalName(base);
        off = 0;
    }
    else if (!tryConstGEP(base, sym, off))
    {
        return false;
    }

    LLVMTypeRef cur = LLVMGetElementType(LLVMTypeOf(base));
    int n = LLVMGetNumOperands(c);
    for (int i = 1; i < n; ++i)
    {
        LLVMValueRef idxv = LLVMGetOperand(c, i);
        if (LLVMGetValueKind(idxv) != LLVMConstantIntValueKind)
            return false;
        int64_t idx = (int64_t)LLVMConstIntGetSExtValue(idxv);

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
            return false;
        }
    }
    return true;
}

void Lowerer::loadValue(LLVMValueRef v, int reg)
{
    LLVMValueKind k = LLVMGetValueKind(v);
    if (k == LLVMConstantIntValueKind ||
        k == LLVMConstantFPValueKind)
    {
        emitConstInt(reg, v);
        return;
    }
    if (k == LLVMGlobalVariableValueKind)
    {
        ax_.emitLi32Sym(reg, globalName(v), 0);
        return;
    }
    if (k == LLVMFunctionValueKind)
    {
        ax_.emitLi32Sym(reg, valueName(v), 0);
        return;
    }
    if (k == LLVMConstantPointerNullValueKind ||
        k == LLVMUndefValueValueKind || k == LLVMPoisonValueValueKind)
    {
        ax_.emitLi32(reg, 0);
        return;
    }
    if (k == LLVMConstantExprValueKind)
    {
        LLVMOpcode cop = LLVMGetConstOpcode(v);
        LLVMValueRef op0 = LLVMGetOperand(v, 0);
        if ((cop == LLVMIntToPtr || cop == LLVMPtrToInt ||
             cop == LLVMBitCast) &&
            LLVMGetValueKind(op0) == LLVMConstantIntValueKind)
        {
            LLVMTypeRef ot = LLVMTypeOf(op0);
            if (isInt(ot) && intBits(ot) > 32)
                emitLi64(reg, LLVMConstIntGetZExtValue(op0));
            else
                ax_.emitLi32(reg, (uint32_t)LLVMConstIntGetZExtValue(op0));
            return;
        }

        std::string sym;
        int64_t off = 0;
        if (tryConstGEP(v, sym, off))
        {
            ax_.emitLi32Sym(reg, sym, off);
            return;
        }
        fail("expression constante non supportee: " + valueName(v));
    }

    auto rit = regOf_.find(v);
    if (rit != regOf_.end())
    {
        ax_.move(reg, rit->second, isWide(LLVMTypeOf(v)));
        return;
    }

    auto it = slots_.find(v);
    if (it == slots_.end())
        fail("valeur sans emplacement (load): " + valueDesc(v));
    loadSlotToReg(reg, it->second.off, it->second.size);
}

} // namespace dsc
