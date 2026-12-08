#include "dsc/ax_builder.h"

#include <stdexcept>
#include <string>

namespace dsc
{

// ---------------------------------------------------------------------------
// Program helpers
// ---------------------------------------------------------------------------

void AxBuilder::emitLi32(int dst, int64_t value, int scratch1, int scratch2)
{
    uint32_t v = (uint32_t)value;
    int32_t sv = (int32_t)v;

    if (sv >= -(1 << 18) && sv < (1 << 18))
    {
        Insn i;
        i.op = Op::Movei;
        i.ra = dst;
        i.imm = sv;
        emit(i);
        return;
    }

    (void)scratch1;
    (void)scratch2;
    int s2 = pickScratch(dst, -1, REG_ASM_TMP);

    uint32_t hi = v >> 16;
    uint32_t lo = v & 0xFFFF;

    Insn mi;
    mi.op = Op::Movei;
    mi.ra = dst;
    mi.imm = hi;
    emit(mi);

    Insn sh;
    sh.op = Op::Lsl;
    sh.ra = dst;
    sh.rb = dst;
    sh.rc = -1;            // decalage immediat (eimm)
    sh.imm = 16;
    emit(sh);

    // Le resultat de (hi << 16) tient deja sur 32 bits (hi est sur 16 bits) :
    // pas besoin de l'`adds dst, dst, zero` de troncature.

    mi.ra = s2;
    mi.imm = lo;
    emit(mi);

    Insn tr;
    tr.op = Op::Adds;
    tr.size = 2;
    tr.ra = dst;
    tr.rb = dst;
    tr.rc = s2;
    emit(tr);
}

void AxBuilder::emitLi32Sym(int dst, const std::string &sym, int64_t addend)
{
    Insn i;
    i.op = Op::Li32Sym;
    i.ra = dst;
    i.sym = sym;
    i.addend = addend;
    emit(i);
}

void AxBuilder::emitCallSym(const std::string &sym, int link)
{
    Insn i;
    i.op = Op::Call;
    i.ra = link;
    i.sym = sym;
    emit(i);
}

void AxBuilder::emitJumpSym(const std::string &sym)
{
    Insn i;
    i.op = Op::Jump;
    i.sym = sym;
    emit(i);
}


void AxBuilder::move(int dst, int src, bool wide)
{
    if (dst == src)
        return;
    Insn m;
    m.op = wide ? Op::Add : Op::Adds;
    m.size = wide ? 3 : 2;
    m.ra = dst;
    m.rb = src;
    m.rc = REG_ZERO;
    emit(m);
}

void AxBuilder::shift(int dst, int src, int amount, Op op, int size)
{
    Insn i;
    i.op = op;
    i.size = size;
    i.ra = dst;
    i.rb = src;
    i.rc = amount;
    emit(i);
}

void AxBuilder::shiftImm(int dst, int src, int amount, Op op, int size)
{
    Insn i;
    i.op = op;
    i.size = size;
    i.ra = dst;
    i.rb = src;
    i.rc = -1;
    i.imm = amount;
    emit(i);
}

} // namespace dsc
