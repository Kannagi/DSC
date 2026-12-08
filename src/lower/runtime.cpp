#include "lower/lowerer.h"

#include "dsc/abi.h"

namespace dsc
{

#ifndef DSC_NO_RUNTIME

void Lowerer::emitRuntime()
{
    // _start : initialise r0/SP/FP/a0..a7, appelle main, depose a0 en 0.
    prog_.markNamed("_start");
    {
        Insn mi;
        mi.op = Op::Movei;
        mi.ra = REG_ZERO;
        mi.imm = 0;
        prog_.emit(mi);

        ax_.emitLi32(REG_SP, stackTop_);
        Insn mv;
        mv.op = Op::Adds;
        mv.size = 2;
        mv.ra = REG_FP;
        mv.rb = REG_SP;
        mv.rc = REG_ZERO;
        prog_.emit(mv);

        for (int i = 0; i <= 7; ++i)
        {
            Insn a;
            a.op = Op::Movei;
            a.ra = abi::kArgFirst + i;
            a.imm = 0;
            prog_.emit(a);
        }

        ax_.emitCallSym("main", abi::kLinkReg);

        // Adresse 0 : valeur de retour de main (a0).
        Insn st;
        st.op = Op::St;
        st.size = 2;
        st.rb = abi::kReturnReg;
        st.rc = REG_ZERO;
        prog_.emit(st);

        Insn h;
        h.op = Op::Halt;
        prog_.emit(h);
    }

    // void __dsc_write(int slot, int value) :
    //   CONSOLE[slot*4] = value   (IO 0x400F0000, sortie printf de la VM)
    prog_.markNamed("__dsc_write");
    {
        Insn l;
        l.op = Op::Lsl;
        l.size = 2;
        l.ra = REG_TMP1;      // TMP1 = slot * 4
        l.rb = abi::kArgFirst;
        l.rc = -1;            // decalage immediat (eimm)
        l.imm = 2;
        prog_.emit(l);

        // TMP2 = CONSOLE_BASE, puis TMP1 = CONSOLE_BASE + slot*4.
        ax_.emitLi32(REG_TMP2, CONSOLE_BASE);
        Insn add;
        add.op = Op::Add;
        add.size = 2;
        add.ra = REG_TMP1;
        add.rb = REG_TMP2;
        add.rc = REG_TMP1;
        add.imm = 0;
        prog_.emit(add);

        Insn stc;
        stc.op = Op::St;
        stc.size = 2;
        stc.rb = abi::kArgFirst + 1;
        stc.rc = REG_TMP1;
        prog_.emit(stc);

        Insn r;
        r.op = Op::JumpR;
        r.rb = abi::kLinkReg;
        prog_.emit(r);
    }

    // int __dsc_read(int slot) : return MEM[slot*4] dans a0
    prog_.markNamed("__dsc_read");
    {
        Insn l;
        l.op = Op::Lsl;
        l.size = 2;
        l.ra = REG_TMP1;
        l.rb = abi::kArgFirst;
        l.rc = -1;            // decalage immediat (eimm)
        l.imm = 2;
        prog_.emit(l);
        Insn ld;
        ld.op = Op::Ldu;
        ld.size = 2;
        ld.ra = abi::kReturnReg;
        ld.rb = REG_ZERO;
        ld.rc = REG_TMP1;
        prog_.emit(ld);
        Insn r;
        r.op = Op::JumpR;
        r.rb = abi::kLinkReg;
        prog_.emit(r);
    }
}

#endif

} // namespace dsc
