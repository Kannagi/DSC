#pragma once

// =============================================================================
// DSC - compilateur C vers AX (AltairX)
//
// Le backend consomme de l'IR LLVM deja optimise et produit un programme AX
// sous forme d'une liste d'items (etiquettes + instructions) plus des donnees
// globales. L'assembleur/linker integre encode le tout en une ROM brute
// chargee par la VM AX (code a 0x100, donnees en WRAM, console IO a 0x400F0000).
// =============================================================================

#include <cstdint>
#include <map>
#include <stdexcept>
#include <string>
#include <vector>

#include <llvm-c/Types.h>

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
    GetmdP,    // rA = P (moitie basse)
    GetmdQ,    // rA = Q
    Movei,     // rA = imm19 signe
    Li32Sym,   // pseudo : rA = adresse(sym) + addend (5 instructions)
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
    int label = -1;        // cible des branches internes
    std::string sym;       // symbole pour Call/Jump/Li32Sym
    int64_t addend = 0;
    // Acces memoire a un emplacement temporaire de frame. frameLocal indique
    // que l'emplacement n'est utilise que dans le bloc courant (staging phi).
    int frameOff = -1;
    bool frameLocal = false;

    uint32_t bytes() const
    {
        if (op == Op::Li32Sym)
            return 5 * 8;
        return 8;
    }
};

struct Item
{
    bool isLabel = false;
    int label = -1;
    Insn insn;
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

    // Charge une constante 32 bits dans dst. Choisit la sequence la plus
    // courte possible ; scratch1/scratch2 ne doivent pas valoir dst.
    void emitLi32(int dst, int64_t value,
                  int scratch1 = REG_TMP0, int scratch2 = REG_TMP0 + 1);

    // Charge une adresse symbolique (sym + addend) dans dst. La taille est
    // fixe (5 instructions) pour ne pas dependre de la disposition finale.
    void emitLi32Sym(int dst, const std::string &sym, int64_t addend = 0);

    void emitCallSym(const std::string &sym, int link = REG_LR);
    void emitJumpSym(const std::string &sym);

private:
    int nextLabel_ = 0;
};

// ---------------------------------------------------------------------------
// Assembleur / linker
// ---------------------------------------------------------------------------

struct LinkResult
{
    std::vector<uint8_t> rom;
    std::map<std::string, uint32_t> symbols;
    uint32_t codeEnd = CODE_BASE;
    uint32_t dataEnd = CODE_BASE;
};

LinkResult link(Program &prog, uint32_t codeBase = CODE_BASE,
                uint32_t stackTop = STACK_TOP);

// Abaisse un module LLVM (deja optimise) en programme AX.
void lowerModule(LLVMModuleRef mod, Program &prog, uint32_t stackTop = STACK_TOP);

// Encode une instruction AX de 64 bits. Expose pour les tests / le dump.
uint64_t encodeInsn(const Insn &insn, uint32_t addr,
                    const std::map<int, uint32_t> &labels,
                    const std::map<std::string, uint32_t> &symbols);

// Produit un listing assembleur AX lisible a partir du programme.
std::string emitAsm(const Program &prog, uint32_t codeBase = CODE_BASE);

// Passe peephole sur les instructions AX (copies, store->load, adresses).
void peephole(Program &prog);

} // namespace dsc
