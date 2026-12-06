#include "dsc.h"

#include <algorithm>
#include <cstdio>
#include <cstring>
#include <set>
#include <sstream>

namespace dsc
{

namespace
{

constexpr uint32_t INSTR_BYTES = 8;

uint32_t alignUp(uint32_t v, uint32_t a)
{
    if (a == 0)
        return v;
    return (v + a - 1) & ~(a - 1);
}

uint32_t encW0(uint32_t opcode, int size, int imm3, int rC, int rB, int rA,
               int eimm)
{
    return ((opcode & 0x7F) | ((uint32_t)(size & 3) << 7) |
            ((uint32_t)(eimm & 1) << 9) | ((uint32_t)(imm3 & 7) << 10) |
            ((uint32_t)(rC & 0x3F) << 14) | ((uint32_t)(rB & 0x3F) << 20) |
            ((uint32_t)(rA & 0x3F) << 26));
}

uint64_t pack(uint32_t w0, uint32_t w1 = 0x20)
{
    // Le slot 2 d'un bundle est toujours execute par le VM. word1 doit donc
    // contenir un NOP (0x20) quand l'instruction ne l'utilise pas comme
    // extension de branchement/immediat/deplacement. Un word1 nul serait
    // decode comme l'opcode break (0x00).
    return (uint64_t)w0 | ((uint64_t)w1 << 32);
}

// Deplacement memoire signe 25 bits dans word1 ; le slot 2 reste un NOP
// (opcode 0x20) car ses 7 bits bas ne font pas partie du deplacement.
uint32_t dispWord(int64_t disp)
{
    if (disp < -(1 << 24) || disp >= (1 << 24))
        throw std::runtime_error("dsc: deplacement memoire hors portee 25 bits");
    uint32_t w1 = (((uint32_t)disp & 0x1FFFFFFu) << 7) | 0x20u;
    return w1;
}

void put64(std::vector<uint8_t> &out, uint32_t at, uint64_t v)
{
    for (int i = 0; i < 8; ++i)
        out[at + i] = (uint8_t)((v >> (8 * i)) & 0xFF);
}

int pickScratch(int dst, int avoid, int start)
{
    for (int r = start; r < 32; ++r)
    {
        if (r == dst || r == avoid)
            continue;
        if (r == REG_ZERO || r == REG_LR || r == REG_FP || r == REG_SP)
            continue;
        return r;
    }
    throw std::runtime_error("dsc: plus de registre temporaire disponible");
}

} // namespace

// ---------------------------------------------------------------------------
// Program helpers
// ---------------------------------------------------------------------------

void Program::emitLi32(int dst, int64_t value, int scratch1, int scratch2)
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
    int s1 = pickScratch(dst, -1, REG_ASM_TMP);
    int s2 = pickScratch(dst, s1, REG_ASM_TMP);

    uint32_t hi = v >> 16;
    uint32_t lo = v & 0xFFFF;

    Insn mi;
    mi.op = Op::Movei;
    mi.ra = dst;
    mi.imm = hi;
    emit(mi);

    mi.ra = s1;
    mi.imm = 16;
    emit(mi);

    Insn sh;
    sh.op = Op::Lsl;
    sh.ra = dst;
    sh.rb = dst;
    sh.rc = s1;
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

void Program::emitLi32Sym(int dst, const std::string &sym, int64_t addend)
{
    Insn i;
    i.op = Op::Li32Sym;
    i.ra = dst;
    i.sym = sym;
    i.addend = addend;
    emit(i);
}

void Program::emitCallSym(const std::string &sym, int link)
{
    Insn i;
    i.op = Op::Call;
    i.ra = link;
    i.sym = sym;
    emit(i);
}

void Program::emitJumpSym(const std::string &sym)
{
    Insn i;
    i.op = Op::Jump;
    i.sym = sym;
    emit(i);
}

// ---------------------------------------------------------------------------
// Encodeur
// ---------------------------------------------------------------------------

uint64_t encodeInsn(const Insn &i, uint32_t addr,
                    const std::map<int, uint32_t> &labels,
                    const std::map<std::string, uint32_t> &symbols)
{
    auto symAddr = [&](const std::string &s) -> uint32_t {
        auto it = symbols.find(s);
        if (it == symbols.end())
            throw std::runtime_error("dsc: symbole non resolu '" + s + "'");
        return it->second;
    };

    auto getLabel = [&](int l) -> uint32_t {
        auto it = labels.find(l);
        if (it == labels.end())
            throw std::runtime_error("dsc: etiquette interne non resolue");
        return it->second;
    };

    switch (i.op)
    {
    case Op::Add:
        return pack(encW0(0x10, i.size, 0, i.rc, i.rb, i.ra, 0));
    case Op::Sub:
        return pack(encW0(0x11, i.size, 0, i.rc, i.rb, i.ra, 0));
    case Op::Adds:
        return pack(encW0(0x12, i.size, 0, i.rc, i.rb, i.ra, 0));
    case Op::Subs:
        return pack(encW0(0x13, i.size, 0, i.rc, i.rb, i.ra, 0));
    case Op::And:
    case Op::Or:
    case Op::Xor:
    {
        uint32_t opc = (i.op == Op::And) ? 0x24
                                          : (i.op == Op::Or ? 0x23 : 0x22);
        if (i.rc < 0)
        {
            // Forme immediate : eimm=1, bits [19:10] = imm10 signe.
            if (i.imm < -512 || i.imm > 511)
                throw std::runtime_error("dsc: immediat logique hors plage 10 bits");
            uint32_t w0 = encW0(opc, i.size, 0, 0, i.rb, i.ra, 1);
            w0 |= ((uint32_t)i.imm & 0x3FF) << 10;
            return pack(w0);
        }
        return pack(encW0(opc, i.size, 0, i.rc, i.rb, i.ra, 0));
    }
    case Op::Lsl:
        return pack(encW0(0x28, i.size, 0, i.rc, i.rb, i.ra, 0));
    case Op::Asr:
        return pack(encW0(0x29, i.size, 0, i.rc, i.rb, i.ra, 0));
    case Op::Lsr:
        return pack(encW0(0x2A, i.size, 0, i.rc, i.rb, i.ra, 0));
    case Op::Mul:
        return pack(encW0(0x53, i.size, 0, i.rc, i.rb, 0, 0));
    case Op::Div:
        return pack(encW0(0x50, i.size, 0, i.rc, i.rb, 0, 0));
    case Op::Divu:
        return pack(encW0(0x51, i.size, 0, i.rc, i.rb, 0, 0));
    case Op::GetmdP:
        return pack(encW0(0x54, i.size, 0, 0, 0, i.ra, 0));
    case Op::GetmdQ:
        return pack(encW0(0x54, i.size, 1, 0, 0, i.ra, 0));
    case Op::AddI:
    {
        if (i.imm < -(1 << 9) || i.imm >= (1 << 9))
            throw std::runtime_error("dsc: immediat add hors plage 10 bits");
        // adds (0x12) tronque/etend en 32 bits, ce qui correspond aux
        // semantiques entieres de la cible (et accepte les immediats negatifs
        // une fois r47 sign-etendu par core_exe).
        uint32_t w0 = encW0(0x12, i.size, 0, 0, i.rb, i.ra, 1);
        w0 |= ((uint32_t)i.imm & 0x3FF) << 10;
        return pack(w0);
    }
    case Op::Movei:
    {
        if (i.imm < -(1 << 18) || i.imm >= (1 << 18))
            throw std::runtime_error("dsc: immediat movei hors plage 19 bits");
        uint32_t w0 = 0x21 | (((uint32_t)i.imm & 0x7FFFF) << 7) |
                      ((uint32_t)(i.ra & 0x3F) << 26);
        return pack(w0);
    }
    case Op::Ldu:
        return pack(encW0(0x31, i.size, 0, i.rc, i.rb, i.ra, 0),
                    dispWord(i.imm));
    case Op::St:
        return pack(encW0(0x34, i.size, 0, i.rc, i.rb, 0, 0),
                    dispWord(i.imm));
    case Op::Se:
        return pack(encW0(0x14, i.size, 0, i.rc, i.rb, i.ra, 0));
    case Op::Sen:
        return pack(encW0(0x15, i.size, 0, i.rc, i.rb, i.ra, 0));
    case Op::Slts:
        return pack(encW0(0x16, i.size, 0, i.rc, i.rb, i.ra, 0));
    case Op::Sltu:
        return pack(encW0(0x17, i.size, 0, i.rc, i.rb, i.ra, 0));
    case Op::Cmove:
        return pack(encW0(0x25, i.size, 0, i.rc, i.rb, i.ra, 0));
    case Op::CmoveNe:
        return pack(encW0(0x26, i.size, 0, i.rc, i.rb, i.ra, 0));
    case Op::Setfr:
        return pack(encW0(0x60, i.size, 0, 0, 0, i.ra, 0));
    case Op::Nop:
        return pack(encW0(0x20, i.size, 0, 0, 0, 0, 0));
    case Op::Halt:
        return 0;
    case Op::Bra:
    {
        int64_t rel = (int64_t)getLabel(i.label) - (int64_t)(addr + INSTR_BYTES);
        if (rel < -(1 << 24) || rel >= (1 << 24))
            throw std::runtime_error("dsc: branchement bra hors portee");
        uint32_t w1 = ((uint32_t)rel & 0x1FFFFFF) << 7;
        return pack(encW0(0x08, i.size, 0, 0, 0, 0, 0), w1);
    }
    case Op::Beq:
    case Op::Bne:
    case Op::Blt:
    case Op::Bge:
    case Op::Bltu:
    case Op::Bgeu:
    {
        int64_t rel = (int64_t)getLabel(i.label) - (int64_t)(addr + INSTR_BYTES);
        if (rel < 0)
            throw std::runtime_error("dsc: branchement conditionnel negatif "
                                     "(le backend doit l'eviter)");
        if ((rel & 7) != 0)
            throw std::runtime_error("dsc: branchement conditionnel non aligne");
        uint64_t v = (uint64_t)rel >> 3;
        if (v >= (1ull << 29))
            throw std::runtime_error("dsc: branchement conditionnel hors portee");
        uint32_t opcode = 0;
        switch (i.op)
        {
        case Op::Beq: opcode = 0x02; break;
        case Op::Bne: opcode = 0x03; break;
        case Op::Blt: opcode = 0x04; break;
        case Op::Bge: opcode = 0x05; break;
        case Op::Bltu: opcode = 0x06; break;
        case Op::Bgeu: opcode = 0x07; break;
        default: break;
        }
        if (i.rb < 0 || i.rc < 0)
            throw std::runtime_error(
                "dsc: branchement conditionnel sans operandes");
        // rC (bits 14-18) = operande gauche, rB (bits 20-24) = droite.
        uint32_t w0 = encW0(opcode, i.size, (int)(v & 0xF), i.rb, i.rc, 0, 0);
        uint32_t w1 = ((uint32_t)(v >> 4) & 0x1FFFFFF) << 7;
        return pack(w0, w1);
    }
    case Op::Call:
    {
        uint32_t target = symAddr(i.sym) + (uint32_t)i.addend;
        if (target >= (1u << 24))
            throw std::runtime_error("dsc: cible d'appel hors portee 25 bits");
        uint32_t w1 = (target & 0x1FFFFFF) << 7;
        return pack(encW0(0x0B, i.size, 0, 0, 0, i.ra, 0), w1);
    }
    case Op::Jump:
    {
        uint32_t target = symAddr(i.sym) + (uint32_t)i.addend;
        if (target >= (1u << 24))
            throw std::runtime_error("dsc: cible de saut hors portee 25 bits");
        uint32_t w1 = (target & 0x1FFFFFF) << 7;
        return pack(encW0(0x0A, i.size, 0, 0, 0, 0, 0), w1);
    }
    case Op::CallR:
        return pack(encW0(0x0F, i.size, 0, 0, i.rb, i.ra, 0));
    case Op::JumpR:
        return pack(encW0(0x0E, i.size, 0, 0, i.rb, 0, 0));
    case Op::Li32Sym:
        throw std::runtime_error("dsc: Li32Sym doit etre expanse par le linker");
    }
    throw std::runtime_error("dsc: instruction non encodable");
}

// ---------------------------------------------------------------------------
// Linker
// ---------------------------------------------------------------------------

LinkResult link(Program &prog, uint32_t codeBase, uint32_t stackTop)
{
    LinkResult res;
    std::map<int, uint32_t> labels;

    // Passe 1 : adresses du code.
    uint32_t pc = codeBase;
    for (const Item &it : prog.items)
    {
        if (it.isLabel)
        {
            labels[it.label] = pc;
        }
        else
        {
            pc += it.insn.bytes();
        }
    }
    res.codeEnd = pc;

    // Passe 1 bis : symboles nommes (fonctions, blocs nommes).
    for (const auto &kv : prog.namedLabels)
    {
        auto it = labels.find(kv.second);
        if (it == labels.end())
            throw std::runtime_error("dsc: etiquette nommee absente '" +
                                     kv.first + "'");
        res.symbols[kv.first] = it->second;
    }

    // Disposition des donnees globales apres le code.
    uint32_t data = alignUp(pc, 8);
    for (Global &g : prog.globals)
    {
        uint32_t a = std::max<uint32_t>(1, std::min<uint32_t>(g.align, 8));
        data = alignUp(data, a);
        g.addr = data;                            // offset physique dans la ROM
        res.symbols[g.name] = WRAM_BASE + data;   // adresse virtuelle (RAM AX)
        data += (uint32_t)g.bytes.size();
    }
    res.dataEnd = data;

    uint32_t stackPhys = stackTop;
    if (stackPhys >= WRAM_BASE)
        stackPhys -= WRAM_BASE;
    if (res.dataEnd >= stackPhys)
        throw std::runtime_error("dsc: code + donnees depassent la pile "
                                 "(augmenter --stack-top ou reduire le programme)");

    uint32_t imageSize = std::max<uint32_t>(codeBase, res.dataEnd);
    res.rom.assign(imageSize, 0);

    // Passe 2 : encodage.
    pc = codeBase;
    for (const Item &it : prog.items)
    {
        if (it.isLabel)
            continue;

        const Insn &in = it.insn;
        if (in.op == Op::Li32Sym)
        {
            auto sit = res.symbols.find(in.sym);
            if (sit == res.symbols.end())
                throw std::runtime_error("dsc: adresse inconnue '" + in.sym + "'");
            uint32_t value = sit->second + (uint32_t)in.addend;

            int dst = in.ra;
            int s1 = pickScratch(dst, -1, REG_ASM_TMP);
            int s2 = pickScratch(dst, s1, REG_ASM_TMP);

            Insn mi;
            mi.op = Op::Movei;
            mi.ra = dst;
            mi.imm = (value >> 16) & 0xFFFF;
            put64(res.rom, pc, encodeInsn(mi, pc, labels, res.symbols));
            pc += 8;

            mi.ra = s1;
            mi.imm = 16;
            put64(res.rom, pc, encodeInsn(mi, pc, labels, res.symbols));
            pc += 8;

            Insn sh;
            sh.op = Op::Lsl;
            sh.ra = dst;
            sh.rb = dst;
            sh.rc = s1;
            put64(res.rom, pc, encodeInsn(sh, pc, labels, res.symbols));
            pc += 8;

            // (hi << 16) tient deja sur 32 bits : plus d'`adds` de troncature.

            mi.ra = s2;
            mi.imm = value & 0xFFFF;
            put64(res.rom, pc, encodeInsn(mi, pc, labels, res.symbols));
            pc += 8;

            Insn tr;
            tr.op = Op::Adds;
            tr.size = 2;
            tr.ra = dst;
            tr.rb = dst;
            tr.rc = s2;
            put64(res.rom, pc, encodeInsn(tr, pc, labels, res.symbols));
            pc += 8;
        }
        else
        {
            uint64_t w = encodeInsn(in, pc, labels, res.symbols);
            put64(res.rom, pc, w);
            pc += 8;
        }
    }

    // Donnees.
    for (const Global &g : prog.globals)
    {
        if (!g.bytes.empty())
            std::memcpy(res.rom.data() + g.addr, g.bytes.data(), g.bytes.size());
    }

    return res;
}

// ---------------------------------------------------------------------------
// Peephole
// ---------------------------------------------------------------------------

namespace
{

bool peepTrackable(int r) { return r >= 1 && r <= 28; }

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
        for (int x = 1; x <= 28; ++x)
            if (copyValid[x] && resolve(copyOf[x]) == r)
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
                in.op = Op::Adds;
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
                for (int r = 1; r <= 28; ++r)
                {
                    if (r == d0 || !hasSym[r])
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
                        in.op = Op::Adds;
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
        // Analyse de vivacite locale, conservative aux frontieres de blocs.
        std::vector<bool> keepItem(src.size(), true);
        bool used[32] = {false};
        auto markAll = [&]() {
            for (int r = 1; r <= 28; ++r)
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
            if (term == Op::Jump || term == Op::JumpR)
                markArgsAndCallee();
            else if (term != Op::Halt)
                markAll(); // branche / continuation : conservateur

            for (size_t k = blockEnd; k-- > blockStart;)
            {
                const Insn &in = src[k].insn;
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
                if (dst >= 0 && dst < 32)
                    used[dst] = false;
                markSources(in);
            }
            blockEnd = blockStart; // l'etiquette sera sautee au tour suivant
        }

        std::vector<Item> dced;
        dced.reserve(src.size());
        for (size_t k = 0; k < src.size(); ++k)
            if (keepItem[k])
                dced.push_back(src[k]);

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

    // Le pliage peut rendre certains adds morts : on relance le DCE.
    for (;;)
    {
        std::vector<Item> next = deadPasses(cleaned);
        if (next.size() == cleaned.size())
            break;
        cleaned.swap(next);
    }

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

// ---------------------------------------------------------------------------
// Listing assembleur
// ---------------------------------------------------------------------------

namespace
{

const char *sizeSuffix(int size)
{
    switch (size)
    {
    case 0: return ".b";
    case 1: return ".w";
    case 2: return ".l";
    case 3: return ".q";
    default: return ".l";
    }
}

std::string regName(int r)
{
    if (r == REG_ZERO)
        return "zero";
    if (r >= 1 && r <= 11)
        return "s" + std::to_string(r - 1);
    if (r >= 12 && r <= 19)
        return "a" + std::to_string(r - 12);
    if (r >= 20 && r <= 28)
        return "t" + std::to_string(r - 20);
    if (r == 29)
        return "lr";
    if (r == 30)
        return "fp";
    if (r == 31)
        return "sp";
    return "r" + std::to_string(r);
}

std::string hex32(uint32_t v)
{
    std::ostringstream os;
    os << "0x" << std::hex << v;
    return os.str();
}

} // namespace

std::string emitAsm(const Program &prog, uint32_t codeBase)
{
    // Adresses du code (meme calcul que le linker).
    std::map<int, uint32_t> labelAddr;
    uint32_t pc = codeBase;
    for (const Item &it : prog.items)
    {
        if (it.isLabel)
            labelAddr[it.label] = pc;
        else
            pc += it.insn.bytes();
    }
    uint32_t codeEnd = pc;

    // Adresse des donnees globales.
    uint32_t data = alignUp(codeEnd, 8);
    std::map<std::string, uint32_t> globalAddr;
    for (const Global &g : prog.globals)
    {
        uint32_t a = std::max<uint32_t>(1, std::min<uint32_t>(g.align, 8));
        data = alignUp(data, a);
        globalAddr[g.name] = data;
        data += (uint32_t)g.bytes.size();
    }

    // Noms des etiquettes : symboles nommes d'abord, puis .L<id>.
    std::map<int, std::string> labelName;
    for (const auto &kv : prog.namedLabels)
    {
        if (labelAddr.count(kv.second))
            labelName[kv.second] = kv.first;
    }
    auto nameOf = [&](int id) -> std::string {
        auto it = labelName.find(id);
        if (it != labelName.end())
            return it->second;
        return ".L" + std::to_string(id);
    };

    auto symExpr = [](const std::string &sym, int64_t addend) {
        if (addend == 0)
            return sym;
        if (addend > 0)
            return sym + " + " + std::to_string(addend);
        return sym + " - " + std::to_string(-addend);
    };

    std::ostringstream os;
    os << "# Listing assembleur AX genere par DSC\n";
    os << "# Disposition : code a " << hex32(codeBase)
       << ", fin du code " << hex32(codeEnd)
       << ", fin des donnees " << hex32(data) << "\n\n";

    pc = codeBase;
    for (const Item &it : prog.items)
    {
        if (it.isLabel)
        {
            os << nameOf(it.label) << ":\n";
            continue;
        }

        const Insn &in = it.insn;
        os << "    ";

        // Seules les operations qui definissent leur largeur dans l'ISA
        // portent un suffixe de taille : LSU et add/sub/adds/subs.
        auto regs3 = [&](const char *mn) {
            os << mn << " " << regName(in.ra) << ", "
               << regName(in.rb) << ", ";
            if (in.rc < 0)
                os << in.imm;
            else
                os << regName(in.rc);
        };
        auto regs3sized = [&](const char *mn) {
            os << mn << sizeSuffix(in.size) << " " << regName(in.ra) << ", "
               << regName(in.rb) << ", ";
            if (in.rc < 0)
                os << in.imm;
            else
                os << regName(in.rc);
        };
        auto br = [&](const char *mn) {
            os << mn << " " << nameOf(in.label);
        };
        auto bcond = [&](const char *mn) {
            os << mn << " " << regName(in.rb) << ", " << regName(in.rc)
               << ", " << nameOf(in.label);
        };

        switch (in.op)
        {
        case Op::Add: 
            if (in.rc == REG_ZERO)
                os << "move " << regName(in.ra) << ", " << regName(in.rb);
            else
                regs3sized("add");
            break;
        case Op::Sub: regs3sized("sub"); break;
        case Op::Adds:
            if (in.rc == REG_ZERO && in.ra != in.rb)
                os << "smove " << regName(in.ra) << ", " << regName(in.rb);
            else
                regs3sized("adds");
            break;
        case Op::Subs: regs3sized("subs"); break;
        case Op::And: regs3("and"); break;
        case Op::Or:
            if (in.rc == REG_ZERO)
                os << "move " << regName(in.ra) << ", " << regName(in.rb);
            else
                regs3("or");
            break;
        case Op::Xor: regs3("xor"); break;
        case Op::Lsl: regs3("lsl"); break;
        case Op::Lsr: regs3("lsr"); break;
        case Op::Asr: regs3("asr"); break;
        case Op::Se: regs3("se"); break;
        case Op::Sen: regs3("sen"); break;
        case Op::Slts: regs3("slts"); break;
        case Op::Sltu: regs3("sltu"); break;
        case Op::Cmove: regs3("cmove"); break;
        case Op::CmoveNe: regs3("cmove.ne"); break;
        case Op::Mul:
            os << "mulu " << regName(in.rb)
               << ", " << regName(in.rc);
            break;
        case Op::Div:
            os << "div " << regName(in.rb)
               << ", " << regName(in.rc);
            break;
        case Op::Divu:
            os << "divu " << regName(in.rb)
               << ", " << regName(in.rc);
            break;
        case Op::GetmdP:
            os << "getmd P, " << regName(in.ra);
            break;
        case Op::GetmdQ:
            os << "getmd Q, " << regName(in.ra);
            break;
        case Op::AddI:
            os << "add" << sizeSuffix(in.size) << " " << regName(in.ra)
               << ", " << regName(in.rb) << ", " << in.imm;
            break;
        case Op::Movei:
            os << "movei " << regName(in.ra) << ", " << in.imm;
            break;
        case Op::Ldu:
            os << "ldu" << sizeSuffix(in.size) << " " << regName(in.ra)
               << ", ";
            if (in.rb == REG_ZERO)
                os << in.imm << "[" << regName(in.rc) << "]";
            else
                os << regName(in.rb) << "<<0[" << in.imm << " + "
                   << regName(in.rc) << "]";
            break;
        case Op::St:
            os << "st" << sizeSuffix(in.size) << " " << regName(in.rb)
               << ", " << in.imm << "[" << regName(in.rc) << "]";
            break;
        case Op::Setfr:
            os << "setfr " << regName(in.ra);
            break;
        case Op::Bra: br("bra"); break;
        case Op::Beq: bcond("beq"); break;
        case Op::Bne: bcond("bne"); break;
        case Op::Blt: bcond("blt"); break;
        case Op::Bge: bcond("bge"); break;
        case Op::Bltu: bcond("bltu"); break;
        case Op::Bgeu: bcond("bgeu"); break;
        case Op::Call:
            os << "call " << regName(in.ra) << ", "
               << symExpr(in.sym, in.addend);
            break;
        case Op::Jump:
            os << "jump " << symExpr(in.sym, in.addend);
            break;
        case Op::CallR:
            os << "callr " << regName(in.ra) << ", " << regName(in.rb);
            break;
        case Op::JumpR:
            os << "jump " << regName(in.rb);
            break;
        case Op::Nop:
            os << "nop";
            break;
        case Op::Halt:
            os << "break 0";
            break;
        case Op::Li32Sym:
        {
            // Pseudo-instruction : on reproduit son expansion (5 instructions).
            int dst = in.ra;
            int s1 = pickScratch(dst, -1, REG_ASM_TMP);
            int s2 = pickScratch(dst, s1, REG_ASM_TMP);
            std::string e = symExpr(in.sym, in.addend);
            os << "# " << e << " -> " << regName(dst) << "\n";
            os << "    movei " << regName(dst) << ", (" << e << ") >> 16\n";
            os << "    movei " << regName(s1) << ", 16\n";
            os << "    lsl " << regName(dst) << ", " << regName(dst)
               << ", " << regName(s1) << "\n";
            os << "    movei " << regName(s2) << ", (" << e << ") & 0xFFFF\n";
            os << "    adds.l " << regName(dst) << ", " << regName(dst)
               << ", " << regName(s2);
            pc += in.bytes();
            os << "\n";
            continue;
        }
        }
        os << "\n";
        pc += in.bytes();
    }

    if (!prog.globals.empty())
    {
        os << "\n# ------------------------------------------------------------------\n";
        os << "# Donnees globales\n";
        os << "# ------------------------------------------------------------------\n";
        for (const Global &g : prog.globals)
        {
            os << g.name << ":    # " << hex32(globalAddr[g.name]) << "\n";
            if (g.bytes.empty())
            {
                os << "    .data.b 0x00\n";
                continue;
            }
            for (size_t i = 0; i < g.bytes.size(); i += 16)
            {
                os << "    .data.b ";
                size_t end = std::min(g.bytes.size(), i + 16);
                for (size_t j = i; j < end; ++j)
                {
                    if (j != i)
                        os << ", ";
                    char buf[8];
                    std::snprintf(buf, sizeof(buf), "0x%02x", g.bytes[j]);
                    os << buf;
                }
                os << "\n";
            }
        }
    }

    return os.str();
}

} // namespace dsc
