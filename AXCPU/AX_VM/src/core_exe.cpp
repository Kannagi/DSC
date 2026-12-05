#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>

#include "AX.h"


uint32_t ax_sign(uint32_t value, int nbit)
{
    uint32_t m = 1U << (nbit - 1);
    return (value ^ m) - m;
}

int  core_exe(AX &ax)
{
    AX_CPU_REGISTER &axr = ax.reg;
    AX_CPU_OPCODE axo1;
    AX_CPU_OPCODE axo2;

    uint32_t imm,eimm,tmp;
    float fimm;

    uint32_t pc = axr.pc>>3;
    
	uint32_t opcode1 = ax.memory[pc];
    uint32_t opcode2 = ax.memory[pc]>>32;
    axr.pc += 8;

    ax.opcode1 = opcode1;
    ax.opcode2 = opcode2;

    //-------------
    axo1.size = (opcode1>>7)&3;
	axo1.imm3 = (opcode1>>10)&7;
	axo1.rC = (opcode1>>14)&0x1F;
	axo1.rB = (opcode1>>20)&0x1F;
	axo1.rA = (opcode1>>26)&0x1F;
    eimm = (opcode1>>9)&1;

    uint32_t inst1 = opcode1&0x7F;
    uint32_t inst2 = opcode2&0x7F;

    if(inst1 == 0) return 1;

    
    axo1.immbr1 = ( ( (opcode1>>10)&0xF) | ( (opcode2>>7)<<4) ) << 3;
    axo1.immbr2 = ax_sign(opcode2>>7,25);
    

    if( inst1 == 0x21)
    {
        imm = ax_sign(  (opcode1>>7)&0x7FFFF,19);
        axo1.imm = imm;
    }
    else
    if(eimm == 1)
    {
        tmp = 0;
	    if( inst2 == 0)
		    tmp = opcode2>>7;
        imm = ax_sign( (opcode1>>10)&0x3FF,10) | ( tmp << 10);
	    fimm = ( (opcode1>>10)&0x3FF ) | ( tmp << 10);
        axo1.imm = imm;
        axo1.rC = 47;
        axr.r[47] = (uint64_t)(int64_t)(int32_t)imm;
        axr.v[47] = fimm;
        axo1.imm3 = 0;
    }

    //-------------
    axo2.size = (opcode2>>7)&3;
	axo2.imm3 = (opcode2>>10)&7;
	axo2.rC = (opcode2>>14)&0x1F;
	axo2.rB = (opcode2>>20)&0x1F;
	axo2.rA = (opcode2>>26)&0x1F;

    eimm = (opcode2>>9)&1;
	
    if( inst2 == 0x21)
    {
        imm = ax_sign(  (opcode2>>7)&0x7FFFF,19);
        axo2.imm = imm;
    }
    else
    if(eimm == 1)
    {
        imm = ax_sign( (opcode1>>10)&0x3FF,10);
	    fimm = ( (opcode2>>10)&0x3FF );
        axo2.imm = imm;
        axo2.rC = 46;
        axr.r[46] = (uint64_t)(int64_t)(int32_t)imm;
        axr.v[46] = fimm;
        axo2.imm3 = 0;
    }

    //-----
    
    execute(axo1,axr,opcode1&0x7F,0);
    if( (opcode1&0x70) == 0 ) opcode2 = 0x20;
    execute(axo2,axr,opcode2&0x7F,1);

	return 0;
}

