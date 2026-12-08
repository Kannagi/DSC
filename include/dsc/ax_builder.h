#pragma once

// =============================================================================
// AxBuilder - emission d'instructions AX
//
// Centralise la selection de forme (registre vs immediat) pour eviter que
// chaque chemin de lowering reimplemente movei + shift, etc.
// =============================================================================

#include "dsc/ax_ir.h"

namespace dsc
{

class AxBuilder
{
public:
    explicit AxBuilder(Program &prog) : prog_(prog) {}

    Program &program() { return prog_; }
    const Program &program() const { return prog_; }

    void emit(const Insn &insn) { prog_.emit(insn); }

    // Copie registre -> registre. wide=false tronque/sign-etend en 32 bits.
    void move(int dst, int src, bool wide = false);

    // Decalages. shift() prend un registre, shiftImm() un immediat (eimm).
    void shift(int dst, int src, int amount,
               Op op = Op::Lsl, int size = 2);
    void shiftImm(int dst, int src, int amount,
                  Op op = Op::Lsl, int size = 2);

    // Materialisation de constantes / adresses.
    void emitLi32(int dst, int64_t value,
                  int scratch1 = REG_TMP0, int scratch2 = REG_TMP0 + 1);
    void emitLi32Sym(int dst, const std::string &sym, int64_t addend = 0);

    void emitCallSym(const std::string &sym, int link = REG_LR);
    void emitJumpSym(const std::string &sym);

private:
    Program &prog_;
};

} // namespace dsc
