#include "dsc/encode.h"

#include <cstdint>
#include <map>
#include <stdexcept>
#include <string>

namespace dsc
{

namespace
{

constexpr uint32_t INSTR_BYTES = 8;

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

} // namespace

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
        // rA = rB + (rC << imm3)
        return pack(encW0(0x10, i.size, i.imm3, i.rc, i.rb, i.ra, 0));
    case Op::Sub:
        // rA = rB - (rC << imm3)
        return pack(encW0(0x11, i.size, i.imm3, i.rc, i.rb, i.ra, 0));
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
    case Op::Asr:
    case Op::Lsr:
    {
        uint32_t opc = (i.op == Op::Lsl) ? 0x28
                                         : (i.op == Op::Asr ? 0x29 : 0x2A);
        if (i.rc < 0)
        {
            // Forme immediate : eimm=1, bits [19:10] = imm10 signe.
            if (i.imm < -512 || i.imm > 511)
                throw std::runtime_error(
                    "dsc: immediat de decalage hors plage 10 bits");
            uint32_t w0 = encW0(opc, i.size, 0, 0, i.rb, i.ra, 1);
            w0 |= ((uint32_t)i.imm & 0x3FF) << 10;
            return pack(w0);
        }
        return pack(encW0(opc, i.size, 0, i.rc, i.rb, i.ra, 0));
    }
    case Op::Mul:
        return pack(encW0(0x53, i.size, 0, i.rc, i.rb, 0, 0));
    case Op::Div:
        return pack(encW0(0x50, i.size, 0, i.rc, i.rb, 0, 0));
    case Op::Divu:
        return pack(encW0(0x51, i.size, 0, i.rc, i.rb, 0, 0));
    case Op::FAdd:
        return pack(encW0(0x40, 0, 0, i.rc, i.rb, i.ra, 0));
    case Op::FSub:
        return pack(encW0(0x41, 0, 0, i.rc, i.rb, i.ra, 0));
    case Op::FMul:
        return pack(encW0(0x42, 0, 0, i.rc, i.rb, i.ra, 0));
    case Op::FNeg:
        return pack(encW0(0x46, 0, 0, 0, i.rb, i.ra, 0));
    case Op::FAbs:
        return pack(encW0(0x47, 0, 0, 0, i.rb, i.ra, 0));
    case Op::FMove:
        // 0x4E est maintenant FEN : un deplacement float se fait via
        // fadd vA, vB, v63 (v63 = 0.0).
        return pack(encW0(0x40, 0, 0, REG_ZERO, i.rb, i.ra, 0));
    case Op::FCMove:
        return pack(encW0(0x4C, 0, 0, i.rc, i.rb, i.ra, 0));
    case Op::FDiv:
    {
        // EFU slot 1 : FDIV vB, vC -> FQ, slot 0 = NOP.
        uint32_t w1 = 0x50 | ((uint32_t)(i.rc & 0x3F) << 14) |
                      ((uint32_t)(i.rb & 0x3F) << 20);
        return pack(encW0(0x20, 0, 0, 0, 0, 0, 0), w1);
    }
    case Op::FSetef:
    {
        // EFU slot 1 : SETEF vA = FQ, slot 0 = NOP.
        uint32_t w1 = 0x5E | ((uint32_t)(i.ra & 0x3F) << 26);
        return pack(encW0(0x20, 0, 0, 0, 0, 0, 0), w1);
    }
    case Op::FItoF:
        return pack(encW0(0x40, 2, 0, 0, i.rb, i.ra, 0));
    case Op::FUtF:
        return pack(encW0(0x41, 2, 0, 0, i.rb, i.ra, 0));
    case Op::FToI:
        return pack(encW0(0x42, 2, 0, 0, i.rb, i.ra, 0));
    case Op::FToU:
        return pack(encW0(0x43, 2, 0, 0, i.rb, i.ra, 0));
    case Op::FEq:
        return pack(encW0(0x48, 2, 0, i.rc, i.rb, i.ra, 0));
    case Op::FLt:
        return pack(encW0(0x49, 2, 0, i.rc, i.rb, i.ra, 0));
    case Op::FUno:
        return pack(encW0(0x4A, 2, 0, i.rc, i.rb, i.ra, 0));
    case Op::FOrd:
        return pack(encW0(0x4B, 2, 0, i.rc, i.rb, i.ra, 0));
    case Op::Fld:
        return pack(encW0(0x32, 2, i.imm3, i.rc, i.rb, i.ra, 0),
                    dispWord(i.imm));
    case Op::Fst:
        return pack(encW0(0x36, 2, 0, i.rc, i.rb, 0, 0),
                    dispWord(i.imm));
    case Op::GetmdP:
        return pack(encW0(0x54, i.size, 0, 0, 0, i.ra, 0));
    case Op::GetmdQ:
        return pack(encW0(0x54, i.size, 1, 0, 0, i.ra, 0));
    case Op::AddI:
    {
        if (i.imm < -(1LL << 31) || i.imm > (1LL << 31) - 1)
            throw std::runtime_error("dsc: immediat add hors plage 32 bits");
        // adds (0x12) tronque/etend en 32 bits, ce qui correspond aux
        // semantiques entieres de la cible. La forme eimm place imm10 dans
        // [19:10] ; les bits superieurs passent par word1>>7 :
        //   VM : imm = sign10(imm10) ^ ((word1>>7) << 10)
        // d'ou word1 = 0x20 | (((imm ^ sign10(imm10)) >> 10) << 7), les 7
        // bits bas restant le NOP 0x20 qui declenche le decodage eimm.
        uint32_t imm = (uint32_t)(int32_t)i.imm;
        uint32_t low10 = imm & 0x3FFu;
        uint32_t sign10 = (low10 & 0x200u) ? (low10 | 0xFFFFFC00u) : low10;
        uint32_t hi = (imm ^ sign10) >> 10;
        uint32_t w0 = encW0(0x12, i.size, 0, 0, i.rb, i.ra, 1);
        w0 |= low10 << 10;
        uint32_t w1 = 0x20u | ((hi & 0x1FFFFFFu) << 7);
        return pack(w0, w1);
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
        return pack(encW0(0x31, i.size, i.imm3, i.rc, i.rb, i.ra, 0),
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
        // Le deplacement est decompose en 4 bits bas (imm3 + bit 13) et le
        // reste dans word1 ; encW0 ne place que 3 bits de imm3, donc on
        // ajoute explicitement le 4e bit (bit 13, libre car rC commence a 14).
        uint32_t w0 = encW0(opcode, i.size, (int)(v & 0x7), i.rb, i.rc, 0, 0);
        w0 |= ((uint32_t)(v & 0x8) >> 3) << 13;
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


} // namespace dsc
