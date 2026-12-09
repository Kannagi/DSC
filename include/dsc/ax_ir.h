#pragma once

// =============================================================================
// AX IR - representation cible independante de LLVM
//
// Ce header ne doit dependre que du C++ standard : ni LLVM, ni encodeur, ni
// linker. Les macros d'emission (li32, appels, shifts immediats) vivent dans
// ax_builder.h.
// =============================================================================

#include <cstdint>
#include <map>
#include <stdexcept>
#include <string>
#include <vector>

namespace dsc
{

// ---------------------------------------------------------------------------
// Disposition memoire
// ---------------------------------------------------------------------------

constexpr uint32_t CODE_BASE = 0x100;   // premiere instruction executee
constexpr uint32_t TEST_BASE = 0x000;   // zone reservee aux tests (256 octets)
constexpr uint32_t TEST_SIZE = 0x100;

// RAM de la VM AX : les adresses donnees (pile, globales) sont prefixees par
// WRAM_BASE. L'image ROM reste physique (offsets bas), le prefixe est retire
// par la VM avant d'acceder a la memoire hote.
constexpr uint32_t WRAM_BASE = 0x80000000;
constexpr uint32_t STACK_TOP = WRAM_BASE + 0x00080000; // 512 Kio, -memory 1

// Console de test (IO de la VM AX) : IO_BASE + offset IO_CONSOLE.
// AX_VM definit IO_BASE = 0x40000000 et IO_CONSOLE = 0x000F0000.
constexpr uint32_t IO_BASE = 0x40000000;
constexpr uint32_t IO_CONSOLE = 0x000F0000;
constexpr uint32_t CONSOLE_BASE = IO_BASE + IO_CONSOLE; // 0x400F0000

// Convention d'appel AX (etat actuel : 32 registres + zero r63) :
//   r0        inutilise
//   r1..r11   s0..s10   callee-saved, pool d'allocation
//   r12..r19  a0..a7    arguments, retour en a0
//   r20..r28  t0..t8    caller-saved / scratch
//   r29       lr
//   r30       fp
//   r31       sp
//   r63       zero (zero cable par la VM)
constexpr int REG_ZERO = 63;
constexpr int REG_RET  = 12;  // a0 : valeur de retour
constexpr int REG_ARG0 = 12;  // a0..a7 : arguments
constexpr int REG_ARG7 = 19;
constexpr int REG_CALLEE_FIRST = 1;
constexpr int REG_CALLEE_LAST = 11;
constexpr int REG_POOL_FIRST = REG_CALLEE_FIRST;
constexpr int REG_POOL_LAST = REG_CALLEE_LAST;
// Pool caller-saved pour les valeurs qui ne traversent pas d'appel.
constexpr int REG_CALLER_FIRST = 26;
constexpr int REG_CALLER_LAST = 28;
// Temporaires internes du backend (jamais alloues) : t0..t3.
constexpr int REG_SCRATCH0 = 20;
constexpr int REG_SCRATCH8 = 28;
constexpr int REG_TMP0 = 20;
constexpr int REG_TMP1 = 21;
constexpr int REG_TMP2 = 22;
constexpr int REG_TMP3 = 23;
// Materialisation de constantes 32 bits : t4..t5.
constexpr int REG_ASM_TMP = 24;
constexpr int REG_LR   = 29;
constexpr int REG_FP   = 30;
constexpr int REG_SP   = 31;

// Banc FPU (float 32 bits) :
//   v0..v7    va0..va7  arguments / retour v0, caller-saved
//   v8..v27   vt0..vt19 temporaires, caller-saved
//   v28..v47  vs0..vs19 valeurs durables, callee-saved
//   v48..v60  reserve
//   v61..v62  reserves VM (accumulateur FMA)
//   v63       zero flottant 0.0
// Les alias va/vt/vs servent au listing ; v0..v63 reste valide en asm.

// ---------------------------------------------------------------------------
// Instructions intermediaires
// ---------------------------------------------------------------------------

enum class Op
{
    Add,       // rA = rB + rC (64 bits, usage interne)
    AddI,      // rA = rB + imm10 signe
    Sub,       // rA = rB - rC
    Adds,      // rA = sext32(rB + rC) : addition 32 bits qui tronque
    Subs,      // rA = sext32(rB - rC) : soustraction 32 bits qui tronque
    And,
    Or,
    Xor,
    Lsl,
    Lsr,
    Asr,
    Mul,       // P = rB * rC (non signe, moitie basse identique)
    Div,       // Q = rB / rC signe
    Divu,      // Q = rB / rC non signe
    // FPU float 32 bits (registres v).
    FAdd,      // vA = vB + vC
    FSub,      // vA = vB - vC
    FMul,      // vA = vB * vC
    FDiv,      // FQ = vB / vC (EFU, slot 1)
    FSetef,    // vA = FQ (EFU, slot 1)
    FNeg,      // vA = -vB
    FAbs,      // vA = |vB|
    FMove,     // vA = vB
    FCMove,    // vA = (vC != 0) ? vB : vA
    FItoF,     // size=2 : vA = (float)(int32)rB
    FUtF,      // size=2 : vA = (float)(uint32)rB
    FToI,      // size=2 : rA = (int32)vB
    FToU,      // size=2 : rA = (uint32)vB
    FEq,       // size=2 : rA = (vB == vC)
    FLt,       // size=2 : rA = (vB < vC)
    FUno,      // size=2 : rA = unordered(vB, vC)
    FOrd,      // size=2 : rA = ordered(vB, vC)
    Fld,       // vA = MEM[rC + (rB << imm3) + disp]
    Fst,       // MEM[rC + disp] = vB
    GetmdP,    // rA = P (moitie basse)
    GetmdQ,    // rA = Q
    Movei,     // rA = imm19 signe
    Li32Sym,   // pseudo : rA = adresse(sym) + addend (4 instructions)
    Ldu,       // rA = MEM[rC + (rB << imm3)] zero-etendu
    St,        // MEM[rC] = rB
    Se,
    Sen,
    Slts,
    Sltu,
    Cmove,
    CmoveNe,
    Setfr,
    Bra,       // PC += rel25 (relatif a l'instruction suivante)
    Beq,
    Bne,
    Blt,
    Bge,
    Bltu,
    Bgeu,
    Call,      // r29 = PC suivant ; PC = cible absolue
    CallR,     // r29 = PC suivant ; PC = registre
    Jump,      // PC = cible absolue
    JumpR,     // PC = registre
    Nop,
    Halt,      // mot nul : termine la VM
};

struct Insn
{
    Op op = Op::Nop;
    int size = 2;          // 0=.b 1=.w 2=.l 3=.q
    int ra = -1;
    int rb = -1;
    int rc = -1;
    int64_t imm = 0;
    int imm3 = 0;          // decalage d'index (Ldu/Fld : rB << imm3)
    int label = -1;        // cible des branches internes
    // Probabilite (0..100) que l'arete "prise" d'une branche conditionnelle
    // soit executee, d'apres les metadonnees `branch_weights` de LLVM.
    // -1 = inconnue. Sert au layout, pas a l'encodage.
    int prob = -1;
    std::string sym;       // symbole pour Call/Jump/Li32Sym
    int64_t addend = 0;
    // Acces memoire a un emplacement temporaire de frame. frameLocal indique
    // que l'emplacement n'est utilise que dans le bloc courant (staging phi).
    int frameOff = -1;
    bool frameLocal = false;

    uint32_t bytes() const
    {
        // Pseudo-instruction : elle est remplacee par un seul adds avec
        // immediat 32 bits (eimm + extension word1).
        if (op == Op::Li32Sym)
            return 8;
        return 8;
    }
};

struct Item
{
    bool isLabel = false;
    int label = -1;
    Insn insn;
    // Etiquette du premier bloc d'une fonction : elle n'a pas de
    // predecesseur (entree LLVM), donc la propagation de copies/constantes
    // du prologue peut la traverser sans etre invalidee.
    bool entryBlock = false;
};

struct Global
{
    std::string name;
    std::vector<uint8_t> bytes;
    uint32_t align = 4;
    uint32_t addr = 0;
};

// ---------------------------------------------------------------------------
// Programme
// ---------------------------------------------------------------------------

struct Program
{
    std::vector<Item> items;
    std::vector<Global> globals;
    std::map<std::string, int> namedLabels;

    int newLabel() { return nextLabel_++; }

    void mark(int label)
    {
        Item it;
        it.isLabel = true;
        it.label = label;
        items.push_back(it);
    }

    void markEntry(int label)
    {
        Item it;
        it.isLabel = true;
        it.label = label;
        it.entryBlock = true;
        items.push_back(it);
    }

    int markNamed(const std::string &name)
    {
        auto it = namedLabels.find(name);
        if (it != namedLabels.end())
            return it->second;
        int l = newLabel();
        namedLabels[name] = l;
        mark(l);
        return l;
    }

    void emit(const Insn &insn) { items.push_back(Item{false, -1, insn}); }

private:
    int nextLabel_ = 0;
};

// Choisit un registre temporaire libre pour la materialisation de constantes.
inline int pickScratch(int dst, int avoid, int start = REG_ASM_TMP)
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

} // namespace dsc
