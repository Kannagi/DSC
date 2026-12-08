#include "lower/lowerer.h"

namespace dsc
{

void Lowerer::emitShift64(int dst, int a, int b, bool left)
{
    Insn i;
    i.op = left ? Op::Lsl : Op::Lsr;
    i.size = 3;
    i.ra = dst;
    i.rb = a;
    i.rc = b;
    prog_.emit(i);
}

void Lowerer::emitAShr(int dst, int src, int amount)
{
    // Le masque de signe doit etre calcule avant le lsr : dst peut etre
    // le meme registre que src, auquel cas le lsr detruirait src.
    Insn s;
    s.op = Op::Slts;
    s.size = 2;
    s.ra = REG_SCRATCH0 + 3; // r10
    s.rb = src;
    s.rc = REG_ZERO;
    prog_.emit(s);

    Insn n;
    n.op = Op::Subs;
    n.size = 2;
    n.ra = REG_SCRATCH0 + 3;
    n.rb = REG_ZERO;
    n.rc = REG_SCRATCH0 + 3;
    prog_.emit(n);

    Insn l;
    l.op = Op::Lsr;
    l.size = 2;
    l.ra = dst;
    l.rb = src;
    l.rc = amount;
    prog_.emit(l);

    Insn m;
    m.op = Op::Movei;
    m.ra = REG_SCRATCH0 + 4; // r11
    m.imm = 32;
    prog_.emit(m);

    Insn sh;
    sh.op = Op::Subs;
    sh.size = 2;
    sh.ra = REG_SCRATCH0 + 4;
    sh.rb = REG_SCRATCH0 + 4;
    sh.rc = amount;
    prog_.emit(sh);

    Insn lsl;
    lsl.op = Op::Lsl;
    lsl.size = 2;
    lsl.ra = REG_SCRATCH0 + 3;
    lsl.rb = REG_SCRATCH0 + 3;
    lsl.rc = REG_SCRATCH0 + 4;
    prog_.emit(lsl);

    Insn tr;
    tr.op = Op::Adds;
    tr.size = 2;
    tr.ra = REG_SCRATCH0 + 3;
    tr.rb = REG_SCRATCH0 + 3;
    tr.rc = REG_ZERO;
    prog_.emit(tr);

    Insn cm;
    cm.op = Op::Cmove;
    cm.size = 2;
    cm.ra = REG_SCRATCH0 + 3;
    cm.rb = amount;
    cm.rc = REG_ZERO;
    prog_.emit(cm);

    Insn o;
    o.op = Op::Or;
    o.size = 2;
    o.ra = dst;
    o.rb = dst;
    o.rc = REG_SCRATCH0 + 3;
    prog_.emit(o);
}

void Lowerer::emitSExt32To64(int d, int src)
{
    int regs[4] = {REG_TMP2, REG_TMP3, REG_ASM_TMP, REG_ASM_TMP + 1};
    int m = -1, t = -1;
    for (int r : regs)
    {
        if (r == d || r == src)
            continue;
        if (m < 0)
            m = r;
        else if (t < 0)
            t = r;
    }
    if (m < 0 || t < 0)
        fail("plus de registre scratch pour sext i64");

    if (d != src)
        ax_.move(d, src, true);

    Insn one;
    one.op = Op::Movei;
    one.ra = m;
    one.imm = 1;
    prog_.emit(one);

    Insn neg;
    neg.op = Op::Sub;
    neg.size = 3;
    neg.ra = m;
    neg.rb = REG_ZERO;
    neg.rc = m;
    prog_.emit(neg);

    ax_.shiftImm(m, m, 16, Op::Lsr, 3);
    ax_.shiftImm(m, m, 16, Op::Lsr, 3);
    ax_.shiftImm(m, m, 16, Op::Lsl, 3);
    ax_.shiftImm(m, m, 16, Op::Lsl, 3);

    Insn sl;
    sl.op = Op::Slts;
    sl.size = 2;
    sl.ra = t;
    sl.rb = src;
    sl.rc = REG_ZERO;
    prog_.emit(sl);

    int skip = prog_.newLabel();
    Insn br;
    br.op = Op::Beq;
    br.size = 2;
    br.rb = t;
    br.rc = REG_ZERO;
    br.label = skip;
    prog_.emit(br);

    Insn o;
    o.op = Op::Or;
    o.size = 3;
    o.ra = d;
    o.rb = d;
    o.rc = m;
    prog_.emit(o);

    prog_.mark(skip);
}

void Lowerer::emitMask(int dst, int src, unsigned bits)
{
    if (bits >= 32)
    {
        if (dst != src)
        {
            Insn m;
            m.op = Op::Adds;
            m.size = 2;
            m.ra = dst;
            m.rb = src;
            m.rc = REG_ZERO;
            prog_.emit(m);
        }
        return;
    }
    uint32_t mask = (bits == 32) ? 0xFFFFFFFFu : ((1u << bits) - 1u);
    int tmp = REG_TMP0;
    while (tmp == dst || tmp == src)
        ++tmp;
    ax_.emitLi32(tmp, mask);
    Insn a;
    a.op = Op::And;
    a.size = 2;
    a.ra = dst;
    a.rb = src;
    a.rc = tmp;
    prog_.emit(a);
}

void Lowerer::emitICmp(LLVMIntPredicate pred, int dst, int a, int b, bool wide)
{
    auto emitNot = [&](int src, int out) {
        Insn n;
        n.op = Op::Se;
        n.size = 2;
        n.ra = out;
        n.rb = src;
        n.rc = REG_ZERO;
        prog_.emit(n);
    };

    if (wide)
    {
        if (pred == LLVMIntEQ || pred == LLVMIntNE)
        {
            Insn i;
            i.size = 3;
            i.ra = dst;
            i.rb = a;
            i.rc = b;
            i.op = (pred == LLVMIntEQ) ? Op::Se : Op::Sen;
            prog_.emit(i);
            return;
        }

        Op bop = Op::Bge;
        int left = a;
        int right = b;
        switch (pred)
        {
        case LLVMIntSLT: bop = Op::Bge;  left = a; right = b; break;
        case LLVMIntSLE: bop = Op::Blt;  left = b; right = a; break;
        case LLVMIntSGT: bop = Op::Bge;  left = b; right = a; break;
        case LLVMIntSGE: bop = Op::Blt;  left = a; right = b; break;
        case LLVMIntULT: bop = Op::Bgeu; left = a; right = b; break;
        case LLVMIntULE: bop = Op::Bltu; left = b; right = a; break;
        case LLVMIntUGT: bop = Op::Bgeu; left = b; right = a; break;
        case LLVMIntUGE: bop = Op::Bltu; left = a; right = b; break;
        default: fail("predicat icmp non supporte"); break;
        }

        int res = dst;
        if (res == a || res == b)
        {
            int cand[4] = {REG_TMP2, REG_TMP3, REG_ASM_TMP,
                           REG_ASM_TMP + 1};
            for (int r : cand)
                if (r != a && r != b && r != dst)
                {
                    res = r;
                    break;
                }
        }

        Insn z;
        z.op = Op::Movei;
        z.ra = res;
        z.imm = 0;
        prog_.emit(z);

        int skip = prog_.newLabel();
        Insn j;
        j.op = bop;
        j.size = 3;
        j.rb = left;
        j.rc = right;
        j.label = skip;
        prog_.emit(j);

        Insn o;
        o.op = Op::Movei;
        o.ra = res;
        o.imm = 1;
        prog_.emit(o);

        prog_.mark(skip);
        if (res != dst)
            ax_.move(dst, res, false);
        return;
    }

    Insn i;
    i.size = 2;
    i.ra = dst;
    i.rb = a;
    i.rc = b;
    switch (pred)
    {
    case LLVMIntEQ:
        i.op = Op::Se;
        prog_.emit(i);
        break;
    case LLVMIntNE:
        i.op = Op::Sen;
        prog_.emit(i);
        break;
    case LLVMIntSLT:
        i.op = Op::Slts;
        prog_.emit(i);
        break;
    case LLVMIntSGT:
        i.op = Op::Slts;
        i.rb = b;
        i.rc = a;
        prog_.emit(i);
        break;
    case LLVMIntSLE:
        i.op = Op::Slts;
        i.rb = b;
        i.rc = a;
        prog_.emit(i);
        emitNot(dst, dst);
        break;
    case LLVMIntSGE:
        i.op = Op::Slts;
        prog_.emit(i);
        emitNot(dst, dst);
        break;
    case LLVMIntULT:
        i.op = Op::Sltu;
        prog_.emit(i);
        break;
    case LLVMIntUGT:
        i.op = Op::Sltu;
        i.rb = b;
        i.rc = a;
        prog_.emit(i);
        break;
    case LLVMIntULE:
        i.op = Op::Sltu;
        i.rb = b;
        i.rc = a;
        prog_.emit(i);
        emitNot(dst, dst);
        break;
    case LLVMIntUGE:
        i.op = Op::Sltu;
        prog_.emit(i);
        emitNot(dst, dst);
        break;
    default:
        fail("predicat icmp non supporte");
    }
}

} // namespace dsc
