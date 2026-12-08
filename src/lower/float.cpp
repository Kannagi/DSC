#include "lower/lowerer.h"

namespace dsc
{

void Lowerer::loadFloatOperand(LLVMValueRef v, int vreg)
{
    // Valeur deja allouee dans le banc FPU.
    int fr = floatRegFor(v);
    if (fr >= 0)
    {
        moveFloat(vreg, fr);
        return;
    }

    LLVMValueKind k = LLVMGetValueKind(v);

    if (k == LLVMConstantFPValueKind)
    {
        emitConstInt(REG_TMP0, v);
        Insn st;
        st.op = Op::St;
        st.size = 2;
        st.rb = REG_TMP0;
        st.rc = REG_SP;
        st.imm = (int64_t)constTmpOff_;
        st.frameOff = (int)constTmpOff_;
        prog_.emit(st);

        Insn ld;
        ld.op = Op::Fld;
        ld.size = 2;
        ld.ra = vreg;
        ld.rb = REG_ZERO;
        ld.rc = REG_SP;
        ld.imm = (int64_t)constTmpOff_;
        ld.frameOff = (int)constTmpOff_;
        prog_.emit(ld);
        return;
    }

    auto it = slots_.find(v);
    if (it == slots_.end())
        fail("valeur float sans emplacement: " + valueDesc(v));

    Insn ld;
    ld.op = Op::Fld;
    ld.size = 2;
    ld.ra = vreg;
    ld.rb = REG_ZERO;
    ld.rc = REG_SP;
    ld.imm = (int64_t)it->second.off;
    ld.frameOff = (int)it->second.off;
    prog_.emit(ld);
}

void Lowerer::storeFloatResult(LLVMValueRef inst, int vreg)
{
    int fr = floatRegFor(inst);
    if (fr >= 0)
    {
        moveFloat(fr, vreg);
        return;
    }

    auto it = slots_.find(inst);
    if (it == slots_.end())
        fail("resultat float sans emplacement: " + valueDesc(inst));

    Insn st;
    st.op = Op::Fst;
    st.size = 2;
    st.rb = vreg;
    st.rc = REG_SP;
    st.imm = (int64_t)it->second.off;
    st.frameOff = (int)it->second.off;
    prog_.emit(st);
}

void Lowerer::emitFloatCmp(LLVMValueRef inst)
{
    LLVMRealPredicate pred = LLVMGetFCmpPredicate(inst);
    LLVMValueRef a = LLVMGetOperand(inst, 0);
    LLVMValueRef b = LLVMGetOperand(inst, 1);

    int r = REG_SCRATCH0 + 2;
    int r2 = REG_SCRATCH0 + 3;

    if (pred == LLVMRealPredicateFalse)
    {
        ax_.emitLi32(r, 0);
        storeResult(inst, r);
        return;
    }
    if (pred == LLVMRealPredicateTrue)
    {
        ax_.emitLi32(r, 1);
        storeResult(inst, r);
        return;
    }

    loadFloatOperand(a, 0);
    loadFloatOperand(b, 1);

    auto cmp = [&](Op op, int rb, int rc, int dst) {
        Insn i;
        i.op = op;
        i.ra = dst;
        i.rb = rb;
        i.rc = rc;
        prog_.emit(i);
    };
    auto orr = [&](int dst, int rb, int rc) {
        Insn i;
        i.op = Op::Or;
        i.size = 2;
        i.ra = dst;
        i.rb = rb;
        i.rc = rc;
        prog_.emit(i);
    };
    auto andd = [&](int dst, int rb, int rc) {
        Insn i;
        i.op = Op::And;
        i.size = 2;
        i.ra = dst;
        i.rb = rb;
        i.rc = rc;
        prog_.emit(i);
    };
    auto not1 = [&](int dst) {
        Insn i;
        i.op = Op::Xor;
        i.size = 2;
        i.ra = dst;
        i.rb = dst;
        i.rc = -1;
        i.imm = 1;
        prog_.emit(i);
    };

    switch (pred)
    {
    case LLVMRealOEQ:
        cmp(Op::FEq, 0, 1, r);
        break;
    case LLVMRealUEQ:
        cmp(Op::FEq, 0, 1, r);
        cmp(Op::FUno, 0, 1, r2);
        orr(r, r, r2);
        break;
    case LLVMRealONE:
        cmp(Op::FEq, 0, 1, r);
        not1(r);
        cmp(Op::FOrd, 0, 1, r2);
        andd(r, r, r2);
        break;
    case LLVMRealUNE:
        cmp(Op::FEq, 0, 1, r);
        not1(r);
        break;
    case LLVMRealOLT:
        cmp(Op::FLt, 0, 1, r);
        break;
    case LLVMRealULT:
        cmp(Op::FLt, 0, 1, r);
        cmp(Op::FUno, 0, 1, r2);
        orr(r, r, r2);
        break;
    case LLVMRealOLE:
        cmp(Op::FLt, 0, 1, r);
        cmp(Op::FEq, 0, 1, r2);
        orr(r, r, r2);
        break;
    case LLVMRealULE:
        cmp(Op::FLt, 0, 1, r);
        cmp(Op::FEq, 0, 1, r2);
        orr(r, r, r2);
        cmp(Op::FUno, 0, 1, r2);
        orr(r, r, r2);
        break;
    case LLVMRealOGT:
        cmp(Op::FLt, 1, 0, r);
        break;
    case LLVMRealUGT:
        cmp(Op::FLt, 1, 0, r);
        cmp(Op::FUno, 0, 1, r2);
        orr(r, r, r2);
        break;
    case LLVMRealOGE:
        cmp(Op::FLt, 1, 0, r);
        cmp(Op::FEq, 0, 1, r2);
        orr(r, r, r2);
        break;
    case LLVMRealUGE:
        cmp(Op::FLt, 1, 0, r);
        cmp(Op::FEq, 0, 1, r2);
        orr(r, r, r2);
        cmp(Op::FUno, 0, 1, r2);
        orr(r, r, r2);
        break;
    case LLVMRealORD:
        cmp(Op::FOrd, 0, 1, r);
        break;
    case LLVMRealUNO:
        cmp(Op::FUno, 0, 1, r);
        break;
    default:
        fail("predicat fcmp non supporte");
    }

    storeResult(inst, r);
}

} // namespace dsc
