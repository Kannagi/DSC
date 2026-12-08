#include "dsc/passes.h"

#include <algorithm>
#include <map>
#include <set>
#include <string>

namespace dsc
{

// ---------------------------------------------------------------------------
// Peephole
// ---------------------------------------------------------------------------

namespace
{

bool peepTrackable(int r)
{
    // r0 et fp (r30) sont allouables comme caller-saved.
    return (r >= 0 && r <= 28) || r == REG_FP;
}

bool peepBarrier(Op op)
{
    switch (op)
    {
    case Op::Bra:
    case Op::Beq:
    case Op::Bne:
    case Op::Blt:
    case Op::Bge:
    case Op::Bltu:
    case Op::Bgeu:
    case Op::Call:
    case Op::CallR:
    case Op::Jump:
    case Op::JumpR:
    case Op::Halt:
    // FPU : le peephole entier ne suit pas le banc v. On coupe le suivi de
    // copies/constantes autour de ces instructions (conservateur mais sur).
    case Op::FAdd: case Op::FSub: case Op::FMul: case Op::FDiv:
    case Op::FSetef: case Op::FNeg: case Op::FAbs: case Op::FMove:
    case Op::FCMove:
    case Op::FItoF: case Op::FUtF: case Op::FToI: case Op::FToU:
    case Op::FEq: case Op::FLt: case Op::FUno: case Op::FOrd:
    case Op::Fld: case Op::Fst:
        return true;
    default:
        return false;
    }
}

int peepDest(const Insn &i)
{
    switch (i.op)
    {
    case Op::Add: case Op::Sub: case Op::Adds: case Op::Subs:
    case Op::And: case Op::Or: case Op::Xor:
    case Op::Lsl: case Op::Lsr: case Op::Asr:
    case Op::Se: case Op::Sen: case Op::Slts: case Op::Sltu:
    case Op::Cmove: case Op::CmoveNe:
    case Op::AddI: case Op::Movei:
    case Op::Ldu: case Op::GetmdP: case Op::GetmdQ:
    case Op::Li32Sym:
        return i.ra;
    default:
        return -1;
    }
}

// Instructions sans effet de bord (hors lecture memoire) dont le resultat
// peut disparaitre si le registre destination n'est jamais relu dans le bloc.
bool peepPure(Op op)
{
    switch (op)
    {
    case Op::Add: case Op::Sub: case Op::Adds: case Op::Subs:
    case Op::And: case Op::Or: case Op::Xor:
    case Op::Lsl: case Op::Lsr: case Op::Asr:
    case Op::Se: case Op::Sen: case Op::Slts: case Op::Sltu:
    case Op::Cmove: case Op::CmoveNe:
    case Op::AddI: case Op::Movei:
    case Op::GetmdP: case Op::GetmdQ:
    case Op::Li32Sym:
        return true;
    default:
        return false;
    }
}

// Supprime les moves float morts (et les automoves) dans un bloc. Le banc
// FPU n'est pas suivi par la liveness entiere ; cette passe dediee utilise
// une vivacite locale conservative aux frontieres de blocs et autour des
// appels/branches. Elle ne supprime que des `fmove` dont la destination
// n'est ni lue ni utilisee avant d'etre redefinie.
void dropDeadFloatMoves(std::vector<Item> &items)
{
    bool live[64];
    auto markAll = [&]() {
        for (int r = 0; r < 64; ++r)
            live[r] = true;
    };
    std::vector<bool> drop(items.size(), false);

    size_t end = items.size();
    while (end > 0)
    {
        if (items[end - 1].isLabel)
        {
            markAll();
            --end;
            continue;
        }
        size_t start = end;
        while (start > 0 && !items[start - 1].isLabel)
            --start;
        markAll();

        for (size_t k = end; k-- > start;)
        {
            if (items[k].isLabel)
            {
                markAll();
                continue;
            }
            const Insn &in = items[k].insn;
            Op op = in.op;
            switch (op)
            {
            case Op::Call: case Op::CallR: case Op::Halt:
            case Op::Jump: case Op::JumpR:
            case Op::Bra: case Op::Beq: case Op::Bne:
            case Op::Blt: case Op::Bge: case Op::Bltu: case Op::Bgeu:
                markAll();
                continue;
            default:
                break;
            }

            int fd = -1;
            bool readA = false;
            bool readB = false;
            bool readC = false;
            switch (op)
            {
            case Op::FAdd: case Op::FSub: case Op::FMul:
                fd = in.ra; readB = true; readC = true;
                break;
            case Op::FSetef: case Op::Fld:
                fd = in.ra;
                break;
            case Op::FNeg: case Op::FAbs:
                fd = in.ra; readB = true;
                break;
            case Op::FMove:
                fd = in.ra; readB = true;
                break;
            case Op::FCMove:
                fd = in.ra; readA = true; readB = true;
                break;
            case Op::FItoF: case Op::FUtF:
                fd = in.ra;
                break;
            case Op::FDiv:
                readB = true; readC = true;
                break;
            case Op::FToI: case Op::FToU:
                readB = true;
                break;
            case Op::FEq: case Op::FLt: case Op::FUno: case Op::FOrd:
                readB = true; readC = true;
                break;
            case Op::Fst:
                readB = true;
                break;
            default:
                break;
            }

            if (op == Op::FMove)
            {
                if (in.ra == in.rb)
                {
                    drop[k] = true;
                    continue;
                }
                if (fd >= 0 && fd < 64 && !live[fd])
                {
                    drop[k] = true;
                    continue;
                }
            }

            if (fd >= 0 && fd < 64)
                live[fd] = false;
            auto use = [&](int r) {
                if (r >= 0 && r < 64)
                    live[r] = true;
            };
            if (readA)
                use(in.ra);
            if (readB)
                use(in.rb);
            if (readC)
                use(in.rc);
        }
        end = start;
    }

    if (std::find(drop.begin(), drop.end(), true) == drop.end())
        return;
    std::vector<Item> kept;
    kept.reserve(items.size());
    for (size_t k = 0; k < items.size(); ++k)
        if (!drop[k])
            kept.push_back(items[k]);
    items.swap(kept);
}

// ---------------------------------------------------------------------------
// Pliage d'un index constant dans le deplacement du load/store :
//   add t, idx, C ; add addr, base, t<<n ; ldu d, disp[addr]
// devient
//   add addr, base, idx<<n ; ldu d, disp + (C<<n)[addr]
// (le premier add devient mort si t n'a pas d'autre usage).
// ---------------------------------------------------------------------------

bool schedFence(Op op);

bool foldIndexConst(std::vector<Item> &items)
{
    bool changed = false;

    auto readsInt = [](const Insn &i, int r) {
        if (r < 0 || r >= 32)
            return false;
        switch (i.op)
        {
        case Op::Add: case Op::Sub: case Op::Adds: case Op::Subs:
        case Op::And: case Op::Or: case Op::Xor:
        case Op::Lsl: case Op::Lsr: case Op::Asr:
        case Op::Se: case Op::Sen: case Op::Slts: case Op::Sltu:
        case Op::Cmove: case Op::CmoveNe:
        case Op::Mul: case Op::Div: case Op::Divu:
        case Op::AddI: case Op::Ldu: case Op::St:
        case Op::Beq: case Op::Bne:
        case Op::Blt: case Op::Bge: case Op::Bltu: case Op::Bgeu:
        case Op::Setfr:
        case Op::CallR: case Op::JumpR:
            return i.rb == r || i.rc == r || i.ra == r;
        default:
            return false;
        }
    };
    auto writesInt = [](const Insn &i, int r) {
        if (r < 0 || r >= 32)
            return false;
        switch (i.op)
        {
        case Op::Add: case Op::Sub: case Op::Adds: case Op::Subs:
        case Op::And: case Op::Or: case Op::Xor:
        case Op::Lsl: case Op::Lsr: case Op::Asr:
        case Op::Se: case Op::Sen: case Op::Slts: case Op::Sltu:
        case Op::Cmove: case Op::CmoveNe:
        case Op::AddI: case Op::Movei: case Op::Li32Sym:
        case Op::Ldu: case Op::GetmdP: case Op::GetmdQ:
            return i.ra == r;
        default:
            return false;
        }
    };

    for (size_t i = 1; i + 1 < items.size(); ++i)
    {
        if (items[i - 1].isLabel || items[i].isLabel ||
            items[i + 1].isLabel)
            continue;
        Insn &a = items[i].insn;
        if ((a.op != Op::Add && a.op != Op::Adds) || a.imm3 <= 0 ||
            a.imm3 > 7 || a.rc < 0)
            continue;
        // L'adresse doit etre dans un registre scratch (t0..t5), jamais
        // vivant a la frontiere d'un bloc : le pliage change sa valeur et
        // seul le load/store immediat est compense.
        if (a.ra < REG_SCRATCH0 || a.ra > REG_ASM_TMP + 1)
            continue;

        const Insn &p = items[i - 1].insn;
        if (p.op != Op::AddI || p.ra != a.rc || a.rb == p.ra ||
            a.ra == p.ra)
            continue;
        if (p.imm < -(1 << 23) || p.imm > (1 << 23))
            continue;
        int64_t delta = (int64_t)p.imm << a.imm3;
        if (delta == 0)
            continue;

        Insn &l = items[i + 1].insn;
        bool memUse = (l.op == Op::Ldu && l.rc == a.ra &&
                       l.rb == REG_ZERO) ||
                      (l.op == Op::St && l.rc == a.ra);
        if (!memUse)
            continue;
        int64_t nd = l.imm + delta;
        if (nd < -(1 << 23) || nd >= (1 << 23))
            continue;

        // L'ancienne adresse ne doit pas etre relue avant d'etre redefinie,
        // sinon changer sa valeur casserait cet usage.
        bool unsafe = false;
        for (size_t j = i + 2; j < items.size() && !items[j].isLabel; ++j)
        {
            const Insn &x = items[j].insn;
            if (schedFence(x.op))
                break;
            if (readsInt(x, a.ra))
            {
                unsafe = true;
                break;
            }
            if (writesInt(x, a.ra))
                break;
        }
        if (unsafe)
            continue;

        a.rc = p.rb;
        items[i + 1].insn.imm = nd;
        changed = true;
    }
    return changed;
}

// ---------------------------------------------------------------------------
// Scheduling local : remonter les loads et descendre les stores dans un bloc,
// sans franchir les barrieres de controle, les instructions a etat implicite
// (MDU/EFU) ni une autre operation memoire incompatible (alias).
// ---------------------------------------------------------------------------

enum class SchedMem
{
    None,
    Load,
    Store
};

SchedMem schedMem(Op op)
{
    switch (op)
    {
    case Op::Ldu: case Op::Fld:
        return SchedMem::Load;
    case Op::St: case Op::Fst:
        return SchedMem::Store;
    default:
        return SchedMem::None;
    }
}

bool schedFence(Op op)
{
    switch (op)
    {
    case Op::Call: case Op::CallR:
    case Op::Jump: case Op::JumpR:
    case Op::Bra: case Op::Beq: case Op::Bne:
    case Op::Blt: case Op::Bge: case Op::Bltu: case Op::Bgeu:
    case Op::Halt:
    // Etat implicite P/Q (MDU) et FQ (EFU).
    case Op::Mul: case Op::Div: case Op::Divu:
    case Op::GetmdP: case Op::GetmdQ:
    case Op::FDiv: case Op::FSetef:
    case Op::Setfr:
        return true;
    default:
        return false;
    }
}

void schedRW(const Insn &in, bool r[32], bool w[32], bool fr[64],
             bool fw[64])
{
    auto ri = [&](int x) {
        if (x >= 0 && x < 32)
            r[x] = true;
    };
    auto wi = [&](int x) {
        if (x >= 0 && x < 32)
            w[x] = true;
    };
    auto rf = [&](int x) {
        if (x >= 0 && x < 64)
            fr[x] = true;
    };
    auto wf = [&](int x) {
        if (x >= 0 && x < 64)
            fw[x] = true;
    };

    switch (in.op)
    {
    case Op::Add: case Op::Sub: case Op::Adds: case Op::Subs:
    case Op::And: case Op::Or: case Op::Xor:
    case Op::Lsl: case Op::Lsr: case Op::Asr:
    case Op::Se: case Op::Sen: case Op::Slts: case Op::Sltu:
    case Op::Mul: case Op::Div: case Op::Divu:
        ri(in.rb); ri(in.rc); wi(in.ra);
        break;
    case Op::Cmove: case Op::CmoveNe:
        ri(in.rb); ri(in.rc); ri(in.ra); wi(in.ra);
        break;
    case Op::AddI:
        ri(in.rb); wi(in.ra);
        break;
    case Op::Movei: case Op::Li32Sym: case Op::GetmdP: case Op::GetmdQ:
        wi(in.ra);
        break;
    case Op::Ldu:
        ri(in.rb); ri(in.rc); wi(in.ra);
        break;
    case Op::St:
        ri(in.rb); ri(in.rc);
        break;
    case Op::Setfr:
        ri(in.ra);
        break;
    case Op::CallR: case Op::JumpR:
        ri(in.rb);
        break;
    case Op::FAdd: case Op::FSub: case Op::FMul:
        rf(in.rb); rf(in.rc); wf(in.ra);
        break;
    case Op::FDiv:
        rf(in.rb); rf(in.rc);
        break;
    case Op::FSetef:
        wf(in.ra);
        break;
    case Op::FNeg: case Op::FAbs: case Op::FMove:
        rf(in.rb); wf(in.ra);
        break;
    case Op::FCMove:
        rf(in.ra); rf(in.rb); rf(in.rc); wf(in.ra);
        break;
    case Op::FItoF: case Op::FUtF:
        ri(in.rb); wf(in.ra);
        break;
    case Op::FToI: case Op::FToU:
        rf(in.rb); wi(in.ra);
        break;
    case Op::FEq: case Op::FLt: case Op::FUno: case Op::FOrd:
        rf(in.rb); rf(in.rc); wi(in.ra);
        break;
    case Op::Fld:
        ri(in.rb); ri(in.rc); wf(in.ra);
        break;
    case Op::Fst:
        rf(in.rb); ri(in.rc);
        break;
    default:
        break;
    }
}

bool schedCanSwap(const Item &a, const Item &b)
{
    if (a.isLabel || b.isLabel)
        return false;
    Op oa = a.insn.op;
    Op ob = b.insn.op;
    if (schedFence(oa) || schedFence(ob))
        return false;

    SchedMem ma = schedMem(oa);
    SchedMem mb = schedMem(ob);
    // Deux acces memoire dont un store ne commutent pas (alias possible).
    if (ma != SchedMem::None && mb != SchedMem::None &&
        (ma == SchedMem::Store || mb == SchedMem::Store))
        return false;

    bool ra[32] = {false}, wa[32] = {false};
    bool rfa[64] = {false}, wfa[64] = {false};
    bool rb[32] = {false}, wb[32] = {false};
    bool rfb[64] = {false}, wfb[64] = {false};
    schedRW(a.insn, ra, wa, rfa, wfa);
    schedRW(b.insn, rb, wb, rfb, wfb);

    for (int x = 0; x < 32; ++x)
    {
        if (wa[x] && (rb[x] || wb[x]))
            return false;
        if (ra[x] && wb[x])
            return false;
    }
    for (int x = 0; x < 64; ++x)
    {
        if (wfa[x] && (rfb[x] || wfb[x]))
            return false;
        if (rfa[x] && wfb[x])
            return false;
    }
    return true;
}

void scheduleLoadsStores(std::vector<Item> &items)
{
    size_t end = items.size();
    while (end > 0)
    {
        if (items[end - 1].isLabel)
        {
            --end;
            continue;
        }
        size_t start = end;
        while (start > 0 && !items[start - 1].isLabel)
            --start;

        // Remonter les loads (stable).
        for (size_t k = start + 1; k < end; ++k)
        {
            if (schedMem(items[k].insn.op) != SchedMem::Load)
                continue;
            size_t j = k;
            while (j > start && schedCanSwap(items[j - 1], items[j]))
            {
                std::swap(items[j - 1], items[j]);
                --j;
            }
        }

        // Descendre les stores (stable).
        for (size_t k = end; k-- > start;)
        {
            if (schedMem(items[k].insn.op) != SchedMem::Store)
                continue;
            size_t j = k;
            while (j + 1 < end && schedCanSwap(items[j], items[j + 1]))
            {
                std::swap(items[j], items[j + 1]);
                ++j;
            }
        }

        end = start;
    }
}

} // namespace

void peephole(Program &prog)
{
    bool copyValid[32] = {false};
    int copyOf[32] = {0};
    bool hasConst[32] = {false};
    int64_t constVal[32] = {0};
    bool hasAddr[32] = {false};
    int addrBase[32] = {0};
    int64_t addrOff[32] = {0};
    // Adresse de globale deja materialisee : symbole + addend (CSE Li32Sym).
    bool hasSym[32] = {false};
    std::string symVal[32];
    int64_t symAdd[32] = {0};
    int ver[32] = {0};
    struct StoreInfo { int src; int v; bool valid; int size; };
    std::map<std::pair<int, int64_t>, StoreInfo> lastStore;

    auto reset = [&]() {
        for (int r = 0; r < 32; ++r)
        {
            copyValid[r] = false;
            hasConst[r] = false;
            hasAddr[r] = false;
            hasSym[r] = false;
            ver[r] = 0;
        }
        lastStore.clear();
    };

    auto resolve = [&](int r) {
        int guard = 0;
        while (peepTrackable(r) && copyValid[r] && guard++ < 32)
            r = copyOf[r];
        return r;
    };

    auto clobber = [&](int r) {
        if (r < 0 || !peepTrackable(r))
            return;
        copyValid[r] = false;
        hasConst[r] = false;
        hasAddr[r] = false;
        hasSym[r] = false;
        ++ver[r];
        // Les alias dont r est la source ne sont plus valides.
        for (int x = 0; x < 32; ++x)
            if (peepTrackable(x) && copyValid[x] &&
                resolve(copyOf[x]) == r)
                copyValid[x] = false;
    };

    auto sub = [&](int &r) {
        if (peepTrackable(r))
            r = resolve(r);
    };

    std::vector<Item> out;
    out.reserve(prog.items.size());

    for (size_t idx = 0; idx < prog.items.size(); ++idx)
    {
        const Item &item = prog.items[idx];
        if (item.isLabel)
        {
            // Le premier bloc d'une fonction n'a pas de predecesseur : les
            // copies du prologue (parametres -> registres alloues) restent
            // valides a travers son etiquette.
            if (!item.entryBlock)
                reset();
            out.push_back(item);
            continue;
        }

        Insn in = item.insn;

        // -- substitution des sources -------------------------------------
        switch (in.op)
        {
        case Op::Add: case Op::Sub: case Op::Adds: case Op::Subs:
        case Op::And: case Op::Or: case Op::Xor:
        case Op::Lsl: case Op::Lsr: case Op::Asr:
        case Op::Se: case Op::Sen: case Op::Slts: case Op::Sltu:
        case Op::Cmove: case Op::CmoveNe:
        case Op::Mul: case Op::Div: case Op::Divu:
            sub(in.rb);
            sub(in.rc);
            break;
        case Op::AddI:
            sub(in.rb);
            break;
        case Op::Ldu:
            sub(in.rb);
            sub(in.rc);
            break;
        case Op::St:
            sub(in.rb);
            sub(in.rc);
            break;
        case Op::Beq: case Op::Bne:
        case Op::Blt: case Op::Bge: case Op::Bltu: case Op::Bgeu:
            sub(in.rb);
            sub(in.rc);
            break;
        case Op::Setfr:
            sub(in.ra);
            break;
        case Op::CallR:
            sub(in.rb);
            break;
        case Op::JumpR:
            sub(in.rb);
            break;
        default:
            break;
        }

        // -- barrieres : on remet l'etat a zero ---------------------------
        if (peepBarrier(in.op))
        {
            reset();
            out.push_back(Item{false, -1, in});
            continue;
        }

        if (in.op == Op::Nop)
            continue; // instruction inutile

        // -- simplifications algebriques ----------------------------------
        {
            auto constOf = [&](int r, int64_t &v) {
                if (!peepTrackable(r) || !hasConst[r])
                    return false;
                v = constVal[r];
                return true;
            };
            auto toMove = [&](int src) {
                // Preserver la largeur : Adds tronque/sign-etend en 32 bits,
                // ce qui est faux pour une valeur i64.
                in.op = (in.size == 3) ? Op::Add : Op::Adds;
                in.rb = src;
                in.rc = REG_ZERO;
                in.imm = 0;
            };
            auto toZero = [&]() {
                in.op = Op::Movei;
                in.rb = -1;
                in.rc = -1;
                in.imm = 0;
            };

            // -- MDU : Mul/Div suivis de GetmdP/GetmdQ --------------------
            // x*0 -> 0, x*1 -> x, x/1 -> x (le motif reste correct pour les
            // restes, qui reutilisent la sequence Div + GetmdQ).
            if (in.op == Op::Mul || in.op == Op::Div || in.op == Op::Divu)
            {
                if (idx + 1 < prog.items.size() &&
                    !prog.items[idx + 1].isLabel)
                {
                    const Insn &g = prog.items[idx + 1].insn;
                    bool isMul = (in.op == Op::Mul);
                    bool match = isMul ? (g.op == Op::GetmdP)
                                       : (g.op == Op::GetmdQ);
                    if (match)
                    {
                        int64_t ca = 0, cb = 0;
                        bool haveA = constOf(in.rb, ca);
                        bool haveB = constOf(in.rc, cb);
                        bool zeroA = (in.rb == REG_ZERO) ||
                                     (haveA && ca == 0);
                        bool zeroB = (in.rc == REG_ZERO) ||
                                     (haveB && cb == 0);
                        bool oneA = haveA && ca == 1;
                        bool oneB = haveB && cb == 1;
                        int repl = g.ra;

                        if (isMul && (zeroA || zeroB))
                        {
                            in.op = Op::Movei;
                            in.ra = repl;
                            in.rb = -1;
                            in.rc = -1;
                            in.imm = 0;
                            ++idx;
                        }
                        else if (isMul && oneB)
                        {
                            int src = in.rb;
                            in.op = Op::Adds;
                            in.ra = repl;
                            in.rb = src;
                            in.rc = REG_ZERO;
                            in.imm = 0;
                            ++idx;
                        }
                        else if (isMul && oneA)
                        {
                            int src = in.rc;
                            in.op = Op::Adds;
                            in.ra = repl;
                            in.rb = src;
                            in.rc = REG_ZERO;
                            in.imm = 0;
                            ++idx;
                        }
                        else if (!isMul && oneB)
                        {
                            int src = in.rb; // dividende
                            in.op = Op::Adds;
                            in.ra = repl;
                            in.rb = src;
                            in.rc = REG_ZERO;
                            in.imm = 0;
                            ++idx;
                        }
                    }
                }
            }

            if (in.op == Op::And || in.op == Op::Or || in.op == Op::Xor ||
                in.op == Op::Lsl || in.op == Op::Lsr || in.op == Op::Asr)
            {
                int64_t c = 0;
                bool haveC = (in.rc < 0) || constOf(in.rc, c);
                if (in.rc < 0)
                    c = in.imm;
                if (in.op != Op::Lsl && in.op != Op::Lsr &&
                    in.op != Op::Asr && in.rb >= 0 && in.rb == in.rc)
                {
                    if (in.op == Op::Xor)
                        toZero();
                    else
                        toMove(in.rb); // x & x, x | x
                }
                else if (haveC && (in.op == Op::Lsl || in.op == Op::Lsr ||
                                   in.op == Op::Asr) && c == 0)
                    toMove(in.rb);
                else if (haveC && in.op == Op::And &&
                         (c == -1 || c == 0xFFFFFFFFLL))
                    toMove(in.rb);
                else if (haveC && in.op == Op::Or && c == 0)
                    toMove(in.rb);
                else if (haveC && in.op == Op::Xor && c == 0)
                    toMove(in.rb);
                else if (haveC && in.op == Op::And && c == 0)
                    toZero();
            }
            else if (in.op == Op::Sub || in.op == Op::Subs)
            {
                int64_t c = 0;
                if (in.rb >= 0 && in.rb == in.rc)
                    toZero();
                else if (in.rb >= 0 &&
                         (in.rc == REG_ZERO ||
                          (constOf(in.rc, c) && c == 0)))
                    toMove(in.rb);
            }
            else if (in.op == Op::Adds && in.rb >= 0)
            {
                int64_t c = 0;
                if (constOf(in.rc, c) && c == 0)
                    toMove(in.rb);
            }
        }

        // -- CSE local des adresses de globales (Li32Sym) -----------------
        // Si un registre porte deja exactement le meme symbole + addend,
        // on remplace la rematerialisation de 5 instructions par un move.
        if (in.op == Op::Li32Sym)
        {
            int d0 = in.ra;
            if (peepTrackable(d0) && hasSym[d0] &&
                symVal[d0] == in.sym && symAdd[d0] == in.addend)
            {
                continue; // adresse deja dans la destination
            }
            if (peepTrackable(d0))
            {
                for (int r = 0; r < 32; ++r)
                {
                    if (!peepTrackable(r) || r == d0 || !hasSym[r])
                        continue;
                    if (symVal[r] == in.sym && symAdd[r] == in.addend)
                    {
                        in.op = Op::Adds;
                        in.rb = r;
                        in.rc = REG_ZERO;
                        in.imm = 0;
                        break;
                    }
                }
            }
        }

        int dst = peepDest(in);
        bool keep = true;

        // -- move : dst <- src --------------------------------------------
        if ((in.op == Op::Adds && in.rc == REG_ZERO) ||
            (in.op == Op::AddI && in.imm == 0))
        {
            int src = (in.op == Op::Adds) ? in.rb : in.rb;
            if (dst == src)
                keep = false; // move r,r
            else
            {
                clobber(dst);
                if (peepTrackable(dst) && peepTrackable(src))
                {
                    int rs = resolve(src);
                    copyValid[dst] = true;
                    copyOf[dst] = rs;
                    hasConst[dst] = hasConst[rs];
                    constVal[dst] = constVal[rs];
                    hasAddr[dst] = hasAddr[rs];
                    addrBase[dst] = addrBase[rs];
                    addrOff[dst] = addrOff[rs];
                    hasSym[dst] = hasSym[rs];
                    symVal[dst] = symVal[rs];
                    symAdd[dst] = symAdd[rs];
                }
                else if (peepTrackable(dst) && src == REG_ZERO)
                {
                    hasConst[dst] = true;
                    constVal[dst] = 0;
                }
            }
        }
        // -- AddI : adresse de frame ou constante -------------------------
        else if (in.op == Op::AddI)
        {
            bool addrKnown = false;
            int base = 0;
            int64_t off = 0;
            if (peepTrackable(in.rb) && hasAddr[in.rb])
            {
                base = addrBase[in.rb];
                off = addrOff[in.rb] + in.imm;
                addrKnown = true;
            }
            else if (in.rb == REG_FP || in.rb == REG_SP)
            {
                base = in.rb;
                off = in.imm;
                addrKnown = true;
            }

            if (peepTrackable(dst) && addrKnown && hasAddr[dst] &&
                addrBase[dst] == base && addrOff[dst] == off)
            {
                keep = false; // adresse deja presente dans dst
            }
            else
            {
                clobber(dst);
                if (peepTrackable(dst) && addrKnown)
                {
                    hasAddr[dst] = true;
                    addrBase[dst] = base;
                    addrOff[dst] = off;
                }
                else if (peepTrackable(dst) &&
                         peepTrackable(in.rb) && hasConst[in.rb])
                {
                    hasConst[dst] = true;
                    constVal[dst] = constVal[in.rb] + in.imm;
                }
            }
        }
        // -- Movei ---------------------------------------------------------
        else if (in.op == Op::Movei)
        {
            if (peepTrackable(dst) && hasConst[dst] &&
                constVal[dst] == in.imm)
                keep = false;
            else
            {
                clobber(dst);
                if (peepTrackable(dst))
                {
                    hasConst[dst] = true;
                    constVal[dst] = in.imm;
                }
            }
        }
        // -- Ldu : forwarding store -> load --------------------------------
        else if (in.op == Op::Ldu)
        {
            bool forwarded = false;
            bool haveKey = false;
            std::pair<int, int64_t> key = {0, 0};
            if (in.frameOff >= 0)
            {
                key = std::make_pair(REG_FP, (int64_t)in.frameOff);
                haveKey = true;
            }
            else if (peepTrackable(in.rc) && hasAddr[in.rc])
            {
                key = std::make_pair(addrBase[in.rc], addrOff[in.rc]);
                haveKey = true;
            }
            if (haveKey)
            {
                auto it = lastStore.find(key);
                if (it != lastStore.end() && it->second.valid &&
                    it->second.size == in.size &&
                    it->second.v == ver[it->second.src])
                {
                    int src = it->second.src;
                    clobber(dst);
                    if (dst == src)
                        keep = false;
                    else
                    {
                        // Une copie issue d'un store qword doit rester 64 bits.
                        in.op = (in.size == 3) ? Op::Add : Op::Adds;
                        in.rb = src;
                        in.rc = REG_ZERO;
                        if (peepTrackable(dst))
                        {
                            int rs = resolve(src);
                            copyValid[dst] = true;
                            copyOf[dst] = rs;
                            hasConst[dst] = hasConst[rs];
                            constVal[dst] = constVal[rs];
                            hasAddr[dst] = hasAddr[rs];
                            addrBase[dst] = addrBase[rs];
                            addrOff[dst] = addrOff[rs];
                            hasSym[dst] = hasSym[rs];
                            symVal[dst] = symVal[rs];
                            symAdd[dst] = symAdd[rs];
                        }
                    }
                    forwarded = true;
                }
            }
            if (!forwarded)
                clobber(dst);
        }
        // -- St ------------------------------------------------------------
        else if (in.op == Op::St)
        {
            bool haveKey = false;
            std::pair<int, int64_t> key = {0, 0};
            if (in.frameOff >= 0)
            {
                key = std::make_pair(REG_FP, (int64_t)in.frameOff);
                haveKey = true;
            }
            else if (peepTrackable(in.rc) && hasAddr[in.rc])
            {
                key = std::make_pair(addrBase[in.rc], addrOff[in.rc]);
                haveKey = true;
            }
            if (haveKey && peepTrackable(in.rb))
                lastStore[key] = StoreInfo{in.rb, ver[in.rb], true, in.size};
            else if (haveKey)
                lastStore.erase(key); // valeur non suivie
            else
                lastStore.clear(); // ecriture potentiellement aliasee
        }
        // -- Li32Sym : adresse de globale materialisee ---------------------
        else if (in.op == Op::Li32Sym)
        {
            clobber(dst);
            if (peepTrackable(dst))
            {
                hasSym[dst] = true;
                symVal[dst] = in.sym;
                symAdd[dst] = in.addend;
            }
        }
        else if (dst >= 0)
        {
            clobber(dst);
        }

        if (keep)
            out.push_back(Item{false, -1, in});
    }

    // -- supprime un bra vers l'etiquette qui suit immediatement ---------
    std::vector<Item> final;
    final.reserve(out.size());
    for (size_t i = 0; i < out.size(); ++i)
    {
        if (!out[i].isLabel && out[i].insn.op == Op::Bra)
        {
            int target = out[i].insn.label;
            bool remove = false;
            for (size_t j = i + 1; j < out.size() && out[j].isLabel; ++j)
            {
                if (out[j].label == target)
                {
                    remove = true;
                    break;
                }
            }
            if (remove)
                continue;
        }
        final.push_back(out[i]);
    }

    // -- DCE/DSE local, itere jusqu'au point fixe ------------------------
    // Ces passes ne font que supprimer des items ; on les repete tant que
    // la taille diminue, pour nettoyer les residus crees par les passes
    // precedentes (ex. constante devenue morte apres simplification).
    auto deadPasses = [&](const std::vector<Item> &src) {
        // Copie mutable : la fusion lsl+add/sub reecrit des instructions.
        std::vector<Item> work = src;
        // Analyse de vivacite locale, conservative aux frontieres de blocs.
        std::vector<bool> keepItem(src.size(), true);
        bool used[32] = {false};
        auto markAll = [&]() {
            for (int r = 0; r < 32; ++r)
                used[r] = true;
        };
        // Un appel lit ses arguments a0..a7 ; les caller-saved t0..t8 sont
        // morts apres l'appel, inutile de les garder vivants (sinon les
        // definitions mortes avant un appel ne partent jamais).
        auto markArgs = [&]() {
            for (int r = REG_ARG0; r <= REG_ARG7; ++r)
                used[r] = true;
        };
        // Retour / saut terminal : arguments + callee-saved (restaures par
        // l'epilogue et attendus par l'appelant), t0..t8 morts.
        auto markArgsAndCallee = [&]() {
            for (int r = REG_CALLEE_FIRST; r <= REG_ARG7; ++r)
                used[r] = true;
        };
        auto markSources = [&](const Insn &i) {
            auto use = [&](int r) {
                if (r >= 0 && r < 32)
                    used[r] = true;
            };
            switch (i.op)
            {
            case Op::Add: case Op::Sub: case Op::Adds: case Op::Subs:
            case Op::And: case Op::Or: case Op::Xor:
            case Op::Lsl: case Op::Lsr: case Op::Asr:
            case Op::Se: case Op::Sen: case Op::Slts: case Op::Sltu:
            case Op::Mul: case Op::Div: case Op::Divu:
                use(i.rb); use(i.rc);
                break;
            case Op::Cmove: case Op::CmoveNe:
                // cmove lit aussi sa destination (valeur conservee si faux).
                use(i.rb); use(i.rc); use(i.ra);
                break;
            case Op::AddI:
            case Op::Ldu:
                use(i.rb); use(i.rc);
                break;
            case Op::St:
                use(i.rb); use(i.rc);
                break;
            case Op::Beq: case Op::Bne:
            case Op::Blt: case Op::Bge: case Op::Bltu: case Op::Bgeu:
                use(i.rb); use(i.rc);
                break;
            case Op::Setfr:
                use(i.ra);
                break;
            case Op::CallR:
            case Op::JumpR:
                use(i.rb);
                break;
            default:
                break;
            }
        };

        // Traitement bloc par bloc (entre etiquettes). La vivacite en
        // sortie d'un bloc terminal est connue par l'ABI, ce qui permet de
        // supprimer les definitions caller-saved mortes en fin de fonction
        // sans etre pollue par les blocs suivants.
        // Les blocs sont parcourus de la fin vers le debut. Pour un bloc qui
        // se termine sans transfert de controle (fallthrough), la vivacite en
        // sortie est exactement la vivacite en entree du bloc suivant, deja
        // calculee. Cela evite un `markAll()` qui garderait des definitions
        // mortes dans le bloc (ex. l'adresse constante repliee dans un ldu).
        bool nextLive[32] = {false};
        bool haveNext = false;

        size_t blockEnd = src.size();
        while (blockEnd > 0)
        {
            if (src[blockEnd - 1].isLabel)
            {
                --blockEnd;
                continue;
            }
            size_t blockStart = blockEnd;
            while (blockStart > 0 && !src[blockStart - 1].isLabel)
                --blockStart;
            if (blockStart == blockEnd)
                break;

            for (int r = 0; r < 32; ++r)
                used[r] = false;

            // Vivacite en sortie de bloc.
            Op term = src[blockEnd - 1].insn.op;
            bool transfer =
                term == Op::Jump || term == Op::JumpR || term == Op::Halt ||
                term == Op::Bra || term == Op::Beq || term == Op::Bne ||
                term == Op::Blt || term == Op::Bge || term == Op::Bltu ||
                term == Op::Bgeu || term == Op::Call || term == Op::CallR;
            if (term == Op::Jump || term == Op::JumpR)
                markArgsAndCallee();
            else if (term != Op::Halt)
            {
                if (!transfer && haveNext)
                {
                    for (int r = 0; r < 32; ++r)
                        used[r] = nextLive[r];
                }
                else
                    markAll(); // branche / continuation : conservateur
            }

            for (size_t k = blockEnd; k-- > blockStart;)
            {
                Insn &in = work[k].insn;
                Op op = in.op;
                if (op == Op::Call)
                {
                    markArgs();
                    continue;
                }
                if (op == Op::CallR)
                {
                    markArgs();
                    int r = in.rb;
                    if (r >= 0 && r < 32)
                        used[r] = true;
                    continue;
                }
                if (op == Op::Jump || op == Op::JumpR)
                {
                    markArgsAndCallee();
                    int r = in.rb;
                    if (r >= 0 && r < 32)
                        used[r] = true;
                    continue;
                }
                if (op == Op::Halt)
                    continue; // rien n'est vivant apres l'arret
                if (peepBarrier(op))
                {
                    markAll();
                    continue;
                }
                int dst = peepDest(in);
                bool isMove = (in.op == Op::Adds && in.rc == REG_ZERO);
                if (isMove && peepTrackable(dst) &&
                    !used[dst] && dst != in.rb)
                {
                    keepItem[k] = false; // resultat jamais relu dans le bloc
                    continue;
                }
                // DCE local des operations pures : si la destination n'est
                // jamais relue dans le bloc, l'instruction n'a aucun effet.
                if (peepPure(in.op) && peepTrackable(dst) && !used[dst])
                {
                    keepItem[k] = false;
                    continue;
                }
                // -- fusion lsl + add/sub : a + (b << n) -> add imm3 ------
                // `lsl t, b, n` immediatement suivi de `add/sub d, a, t`
                // devient `add/sub d, a, b<<n`. Le champ imm3 de add/sub
                // calcule rB +/- (rC << imm3) : une instruction au lieu de
                // deux, et le lsl disparait ensuite par le DCE.
                // Le decalage porte toujours sur rC :
                //  - add est commutatif, donc si le decalage est dans rB on
                //    echange les deux operandes ;
                //  - sub n'est fusible que si le decalage est deja dans rC
                //    (le minuende ne peut pas etre decale par imm3).
                // On exclut le shift en place (ra == rb) : sa valeur decalee
                // resterait attendue par des usages tardifs.
                if ((op == Op::Add || op == Op::Adds || op == Op::Sub ||
                     op == Op::Subs) &&
                    in.imm3 == 0 && k > blockStart)
                {
                    Insn &p = work[k - 1].insn;
                    bool shiftInB = (in.rb == p.ra);
                    bool shiftInC = (in.rc == p.ra);
                    bool commutative = (op == Op::Add || op == Op::Adds);
                    bool canFuse = (shiftInB != shiftInC) &&
                                   (commutative || shiftInC);
                    if (!work[k - 1].isLabel && p.op == Op::Lsl &&
                        p.rc < 0 && p.imm >= 1 && p.imm <= 7 &&
                        p.size == in.size && p.ra != p.rb && canFuse)
                    {
                        if (shiftInB)
                        {
                            // add d, t, a  ->  add d, a, b<<n
                            in.rb = in.rc;
                            in.rc = p.rb;
                        }
                        else
                            in.rc = p.rb;
                        in.op = commutative ? Op::Add : Op::Sub;
                        in.imm3 = (int)p.imm;
                    }
                }
                if (dst >= 0 && dst < 32)
                    used[dst] = false;
                markSources(in);
            }
            for (int r = 0; r < 32; ++r)
                nextLive[r] = used[r];
            haveNext = true;
            blockEnd = blockStart; // l'etiquette sera sautee au tour suivant
        }

        std::vector<Item> dced;
        dced.reserve(src.size());
        for (size_t k = 0; k < src.size(); ++k)
            if (keepItem[k])
                dced.push_back(work[k]);

        // -- elimination des stores de frame morts ----------------------
        // Les emplacements "locaux" (staging de phi) ne vivent que dans le
        // bloc.
        std::vector<bool> dropStore(dced.size(), false);
        std::set<int> liveSlots;
        for (size_t k = dced.size(); k-- > 0;)
        {
            if (dced[k].isLabel || peepBarrier(dced[k].insn.op))
            {
                liveSlots.clear();
                continue;
            }
            const Insn &in = dced[k].insn;
            if (in.op == Op::Ldu && in.frameOff >= 0)
            {
                liveSlots.insert(in.frameOff);
            }
            else if (in.op == Op::St && in.frameOff >= 0)
            {
                auto it = liveSlots.find(in.frameOff);
                if (in.frameLocal && it == liveSlots.end())
                {
                    dropStore[k] = true; // staging jamais relu
                    continue;
                }
                if (it != liveSlots.end())
                    liveSlots.erase(it);
            }
        }
        std::vector<Item> stored;
        stored.reserve(dced.size());
        for (size_t k = 0; k < dced.size(); ++k)
            if (!dropStore[k])
                stored.push_back(dced[k]);

        // -- elimination des calculs d'adresse morts ---------------------
        auto readsReg = [](const Insn &i, int r) {
            switch (i.op)
            {
            case Op::Add: case Op::Sub: case Op::Adds: case Op::Subs:
            case Op::And: case Op::Or: case Op::Xor:
            case Op::Lsl: case Op::Lsr: case Op::Asr:
            case Op::Se: case Op::Sen: case Op::Slts: case Op::Sltu:
            case Op::Cmove: case Op::CmoveNe:
            case Op::Mul: case Op::Div: case Op::Divu:
            case Op::AddI: case Op::Ldu: case Op::St:
            case Op::FAdd: case Op::FSub: case Op::FMul: case Op::FDiv:
            case Op::FNeg: case Op::FAbs: case Op::FMove:
            case Op::FCMove:
            case Op::FItoF: case Op::FUtF: case Op::FToI: case Op::FToU:
            case Op::FEq: case Op::FLt: case Op::FUno: case Op::FOrd:
            case Op::Fld: case Op::Fst:
                return i.rb == r || i.rc == r;
            case Op::Beq: case Op::Bne:
            case Op::Blt: case Op::Bge: case Op::Bltu: case Op::Bgeu:
                return i.rb == r || i.rc == r;
            case Op::Setfr:
                return i.ra == r;
            case Op::CallR:
            case Op::JumpR:
                return i.rb == r;
            default:
                return false;
            }
        };

        std::vector<bool> dropAddr(stored.size(), false);
        for (size_t k = 0; k < stored.size(); ++k)
        {
            if (stored[k].isLabel)
                continue;
            const Insn &in = stored[k].insn;
            if (in.op != Op::AddI ||
                (in.ra != REG_TMP2 && in.ra != REG_TMP3) ||
                (in.rb != REG_FP && in.rb != REG_SP))
                continue;
            bool isUsed = false;
            for (size_t j = k + 1; j < stored.size(); ++j)
            {
                if (stored[j].isLabel || peepBarrier(stored[j].insn.op))
                    break;
                const Insn &x = stored[j].insn;
                if (readsReg(x, in.ra))
                {
                    isUsed = true;
                    break;
                }
                if (peepDest(x) == in.ra)
                    break; // redefini avant lecture
            }
            if (!isUsed)
                dropAddr[k] = true;
        }
        std::vector<Item> cleaned;
        cleaned.reserve(stored.size());
        for (size_t k = 0; k < stored.size(); ++k)
            if (!dropAddr[k])
                cleaned.push_back(stored[k]);
        dropDeadFloatMoves(cleaned);
        return cleaned;
    };

    // -- fusion adresse constante + load/store ---------------------------
    // `add d, base, k` suivi de `ldu/st ..., 0[d]` devient
    // `ldu/st ..., k[base]`. Le add est conserve s'il est encore utilise ;
    // le DCE qui suit supprime les adds devenus morts.
    auto fuseDisp = [&](std::vector<Item> &items) {
        bool vd[32] = {false};
        int vbase[32] = {0};
        int64_t voff[32] = {0};
        auto clearAll = [&]() {
            for (int r = 0; r < 32; ++r)
                vd[r] = false;
        };
        auto invalidate = [&](int r) {
            if (r < 0 || r >= 32)
                return;
            for (int x = 0; x < 32; ++x)
                if (vd[x] && (x == r || vbase[x] == r))
                    vd[x] = false;
        };

        for (Item &it : items)
        {
            if (it.isLabel)
            {
                clearAll();
                continue;
            }
            Insn &in = it.insn;
            Op op = in.op;
            if (peepBarrier(op))
            {
                clearAll();
                continue;
            }
            if (op == Op::AddI)
            {
                int d = in.ra;
                int b = in.rb;
                int64_t o = in.imm;
                if (b >= 0 && b < 32 && vd[b])
                {
                    o += voff[b];
                    b = vbase[b];
                }
                invalidate(d);
                if (d >= 0 && d < 32 && b != d && b >= 0 && b < 32 &&
                    o >= -(1 << 24) && o < (1 << 24))
                {
                    vd[d] = true;
                    vbase[d] = b;
                    voff[d] = o;
                }
                continue;
            }
            // Ldu a un eventuel registre d'index en rb ; St stocke rb.
            bool noIndex = (op != Op::Ldu) || in.rb == REG_ZERO;
            if ((op == Op::Ldu || op == Op::St) && in.frameOff < 0 &&
                noIndex && in.imm == 0 && in.rc >= 0 && in.rc < 32 &&
                vd[in.rc])
            {
                int b = vbase[in.rc];
                int64_t o = voff[in.rc];
                in.rc = b;
                in.imm = o;
            }
            int d = peepDest(in);
            if (d >= 0 && d < 32)
                invalidate(d);
        }
    };

    std::vector<Item> cleaned = final;
    for (;;)
    {
        std::vector<Item> next = deadPasses(cleaned);
        if (next.size() == cleaned.size())
            break;
        cleaned.swap(next);
    }

    fuseDisp(cleaned);
    for (int guard = 0; guard < 4 && foldIndexConst(cleaned); ++guard)
    {
    }

    // Le pliage peut rendre certains adds morts : on relance le DCE.
    for (;;)
    {
        std::vector<Item> next = deadPasses(cleaned);
        if (next.size() == cleaned.size())
            break;
        cleaned.swap(next);
    }

    // -- ordonnancement local : loads tot, stores tard ---------------------
    scheduleLoadsStores(cleaned);

    // -- nettoyage CFG sur : labels vides et branches vers le suivant ------
    std::map<int, size_t> labelIdx;
    for (size_t k = 0; k < cleaned.size(); ++k)
        if (cleaned[k].isLabel && !labelIdx.count(cleaned[k].label))
            labelIdx[cleaned[k].label] = k;

    auto isCond = [](Op op) {
        return op == Op::Beq || op == Op::Bne || op == Op::Blt ||
               op == Op::Bge || op == Op::Bltu || op == Op::Bgeu;
    };

    // Un label suivi immediatement d'autres labels est a la meme adresse :
    // on peut retargeter les branches vers le dernier de la chaine.
    auto resolveEmpty = [&](int lab) {
        for (int guard = 0; guard < 64; ++guard)
        {
            auto it = labelIdx.find(lab);
            if (it == labelIdx.end())
                return lab;
            size_t j = it->second + 1;
            if (j < cleaned.size() && cleaned[j].isLabel)
            {
                lab = cleaned[j].label;
                continue;
            }
            return lab;
        }
        return lab;
    };

    // Un bloc reduit a "bra L" peut etre traverse par une autre branche
    // inconditionnelle. On evite ce threading pour les branches
    // conditionnelles, qui doivent rester forward.
    auto resolveBra = [&](int lab) {
        for (int guard = 0; guard < 64; ++guard)
        {
            lab = resolveEmpty(lab);
            auto it = labelIdx.find(lab);
            if (it == labelIdx.end())
                return lab;
            size_t j = it->second + 1;
            while (j < cleaned.size() && cleaned[j].isLabel)
                ++j;
            if (j < cleaned.size() && cleaned[j].insn.op == Op::Bra &&
                cleaned[j].insn.label >= 0)
            {
                lab = cleaned[j].insn.label;
                continue;
            }
            return lab;
        }
        return lab;
    };

    for (Item &it : cleaned)
    {
        if (it.isLabel)
            continue;
        Op op = it.insn.op;
        if (it.insn.label < 0)
            continue;
        if (op == Op::Bra)
            it.insn.label = resolveBra(it.insn.label);
        else if (isCond(op))
            it.insn.label = resolveEmpty(it.insn.label);
    }

    // Supprime les labels non references (symboles nommes proteges).
    std::set<int> protectedLabels;
    for (const auto &kv : prog.namedLabels)
        protectedLabels.insert(kv.second);
    std::set<int> referenced;
    for (const Item &it : cleaned)
        if (!it.isLabel && it.insn.label >= 0 &&
            (it.insn.op == Op::Bra || isCond(it.insn.op)))
            referenced.insert(it.insn.label);

    std::vector<Item> cfn;
    cfn.reserve(cleaned.size());
    for (const Item &it : cleaned)
    {
        if (it.isLabel && !referenced.count(it.label) &&
            !protectedLabels.count(it.label))
            continue;
        cfn.push_back(it);
    }

    // Supprime bra/branche conditionnelle vers l'instruction suivante.
    std::vector<Item> cfn2;
    cfn2.reserve(cfn.size());
    for (size_t k = 0; k < cfn.size(); ++k)
    {
        if (!cfn[k].isLabel &&
            (cfn[k].insn.op == Op::Bra || isCond(cfn[k].insn.op)))
        {
            int target = cfn[k].insn.label;
            bool toNext = false;
            for (size_t j = k + 1; j < cfn.size() && cfn[j].isLabel; ++j)
                if (cfn[j].label == target)
                    toNext = true;
            if (toNext)
                continue;
        }
        cfn2.push_back(cfn[k]);
    }

    prog.items.swap(cfn2);
}


} // namespace dsc
