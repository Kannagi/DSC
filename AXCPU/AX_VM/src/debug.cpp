/* -------------------------------------------------------------------------
 * AltairX virtual machine : ASM / disassembly debug module (implementation)
 *
 * See include/debug.h for the public API. This file reproduces the field
 * extraction and immediate reconstruction performed by core_emulate() so
 * that the very same instruction words can be printed as assembly text.
 * It does not depend on, nor modify, execute.cpp or core_emu.cpp.
 * ---------------------------------------------------------------------- */

#include <stdio.h>
#include <string.h>
#include <stdarg.h>
#include <stdint.h>

#include "AX.h"


/* Render one decoded slot into `buf` (NUL terminated). Returns the number of
 * characters written, or 0 on error. */
static void ax_debug_op(uint32_t opcode,uint32_t opcode2, char *buf,int id)
{

	//uint32_t size = (opcode>>7)&3;
	uint32_t imm3 = (opcode>>10)&7;
	uint32_t rC = (opcode>>14)&0x1F;
	uint32_t rB = (opcode>>20)&0x1F;
	uint32_t rA = (opcode>>26)&0x1F;

    uint32_t immbr1 = ( ( (opcode>>10)&0xF) | ( (opcode2>>7)<<4) ) << 3;
    uint32_t immbr2 = ax_sign(opcode2>>7,25);

    uint32_t eimm = (opcode>>9)&1;

	uint32_t tmp = 0;
	if( (opcode2 & 0x7F) == 0)
		tmp = opcode2>>7;

	uint32_t imm = ax_sign( (opcode>>10)&0x3FF,10) | ( tmp << 10);
	//uint32_t fimm = ( (opcode>>10)&0x3FF ) | ( tmp << 10);


	int immx = 0;

    if( (opcode&0x7F) == 0x21)
	{
		imm = ax_sign(  (opcode>>7)&0x7FFFF,19);
		eimm = 0;
	}
		
        

    if(eimm == 1)
    {
        imm3 = 0;
		immx = 1;
		rC = 0;
    }

	opcode = opcode&0x7F;

	switch (opcode)
	{
	/* ---------------- control transfer ---------------- */
	case 0x00: sprintf(buf, "break    0x%x", imm3); break;
	case 0x01: sprintf(buf, "reti"); break;
	case 0x02: sprintf(buf, "beq      0x%x", (unsigned)immbr1); break;
	case 0x03: sprintf(buf, "bne      0x%x", (unsigned)immbr1); break;
	case 0x04: sprintf(buf, "blt      0x%x", (unsigned)immbr1); break;
	case 0x05: sprintf(buf, "bge      0x%x", (unsigned)immbr1); break;
	case 0x06: sprintf(buf, "bltu     0x%x", (unsigned)immbr1); break;
	case 0x07: sprintf(buf, "bgeu     0x%x", (unsigned)immbr1); break;

	case 0x08: sprintf(buf, "bra      0x%x", (unsigned)immbr2); break;
	case 0x09: sprintf(buf, "callr    r%u, 0x%x", rA, (unsigned)immbr2); break;
	case 0x0A: sprintf(buf, "jump     0x%x", (unsigned)immbr2); break;
	case 0x0B: sprintf(buf, "call     r%u, 0x%x", rA, (unsigned)immbr2); break;
	case 0x0C: sprintf(buf, "bra      r%u", rB); break;
	case 0x0D: sprintf(buf, "callr    r%u, r%u", rA, rB); break;
	case 0x0E: sprintf(buf, "jump     r%u", rB); break;
	case 0x0F: sprintf(buf, "call     r%u, r%u", rA, rB); break;

	/* ---------------- alu ---------------- */
	case 0x10: sprintf(buf, "add      r%u, r%u, r%u<<%u", rA, rB, rC, imm3); break;
	case 0x11: sprintf(buf, "sub      r%u, r%u, r%u<<%u", rA, rB, rC, imm3); break;
	case 0x12: sprintf(buf, "adds     r%u, r%u, r%u", rA, rB, rC); break;
	case 0x13: sprintf(buf, "subs     r%u, r%u, r%u", rA, rB, rC); break;
	case 0x14: sprintf(buf, "se       r%u, r%u, r%u", rA, rB, rC); break;
	case 0x15: sprintf(buf, "sen      r%u, r%u, r%u", rA, rB, rC); break;
	case 0x16: sprintf(buf, "slts     r%u, r%u, r%u", rA, rB, rC); break;
	case 0x17: sprintf(buf, "sltu     r%u, r%u, r%u", rA, rB, rC); break;
	case 0x18: sprintf(buf, "min      r%u, r%u, r%u", rA, rB, rC); break;
	case 0x19: sprintf(buf, "max      r%u, r%u, r%u", rA, rB, rC); break;
	case 0x1A: sprintf(buf, "abs      r%u, r%u", rA, rB); break;
	case 0x1B: sprintf(buf, "sbit     r%u, r%u, r%u", rA, rB, rC); break;
	case 0x1C: sprintf(buf, "cntp     r%u, r%u", rA, rB); break;
	case 0x1D: sprintf(buf, "cntzr    r%u, r%u", rA, rB); break;
	case 0x1E: sprintf(buf, "cntzl    r%u, r%u", rA, rB); break;
	case 0x1F: sprintf(buf, "andn     r%u, r%u, r%u", rA, rB, rC); break;

	/* ---------------- logic ---------------- */
	case 0x20: sprintf(buf, "nop"); break;
	case 0x21: sprintf(buf, "movei    r%u, 0x%x", rA, (unsigned)imm); break;
	case 0x22: sprintf(buf, "xor      r%u, r%u, r%u", rA, rB, rC); break;
	case 0x23: sprintf(buf, "or       r%u, r%u, r%u", rA, rB, rC); break;
	case 0x24: sprintf(buf, "and      r%u, r%u, r%u", rA, rB, rC); break;
	case 0x25: sprintf(buf, "cmove    r%u, r%u, r%u", rA, rB, rC); break;
	case 0x26: sprintf(buf, "cmove.ne r%u, r%u, r%u", rA, rB, rC); break;
	case 0x27: sprintf(buf, "rev      r%u, r%u", rA, rB); break;

	/* ---------------- shifts ---------------- */
	case 0x28: sprintf(buf, "lsl      r%u, r%u, r%u", rA, rB, rC); break;
	case 0x29: sprintf(buf, "asr      r%u, r%u, r%u", rA, rB, rC); break;
	case 0x2A: sprintf(buf, "lsr      r%u, r%u, r%u", rA, rB, rC); break;
	case 0x2B: sprintf(buf, "rtl      r%u, r%u, r%u", rA, rB, rC); break;
	case 0x2C: sprintf(buf, "rtr      r%u, r%u, r%u", rA, rB, rC); break;
	case 0x2D: sprintf(buf, "ext      r%u, r%u, r%u", rA, rB, rC); break;
	case 0x2E: sprintf(buf, "ins      r%u, r%u, r%u", rA, rB, rC); break;
	case 0x2F: sprintf(buf, "sand     r%u, r%u, r%u", rA, rB, rC); break;

	/* ---------------- lsu ---------------- */
	case 0x30: sprintf(buf, "ld       r%u, r%u<<%u[r%u]", rA, rC, imm3, rB); break;
	case 0x31: sprintf(buf, "ldu      r%u, r%u<<%u[r%u]", rA, rC, imm3, rB); break;
	case 0x32: sprintf(buf, "fld      v%u, r%u<<%u[r%u]", rA, rC, imm3, rB); break;
	case 0x34: sprintf(buf, "st       r%u, [r%u<<%u]", rB, rC,imm3); break;
	case 0x36: sprintf(buf, "fst      v%u, [r%u<<%u]", rB, rC,imm3); break;

	/* ---------------- cache / fence ---------------- */
	case 0x38: sprintf(buf, "prefetch"); break;
	case 0x39: sprintf(buf, "invalidate"); break;
	case 0x3A: sprintf(buf, "flush"); break;
	case 0x3C: sprintf(buf, "clear"); break;
	case 0x3D: sprintf(buf, "fence"); break;
	case 0x3E: sprintf(buf, "ld_acq   r%u, r%u<<%u[r%u]", rA, rB, imm3, rC); break;
	case 0x3F: sprintf(buf, "st_rel   r%u, 0x%x[r%u]", rB, (unsigned)imm, rC); break;

	/* ---------------- fpu ---------------- */
	case 0x40: sprintf(buf, "fadd     v%u, v%u, v%u", rA, rB, rC); break;
	case 0x41: sprintf(buf, "fsub     v%u, v%u, v%u", rA, rB, rC); break;
	case 0x42: sprintf(buf, "fmul     v%u, v%u, v%u", rA, rB, rC); break;
	case 0x43: sprintf(buf, "fnmul    v%u, v%u, v%u", rA, rB, rC); break;
	case 0x44: sprintf(buf, "fmin     v%u, v%u, v%u", rA, rB, rC); break;
	case 0x45: sprintf(buf, "fmax     v%u, v%u, v%u", rA, rB, rC); break;
	case 0x46: sprintf(buf, "fneg     v%u, v%u", rA, rB); break;
	case 0x47: sprintf(buf, "fabs     v%u, v%u", rA, rB); break;
	case 0x48: sprintf(buf, "fmadd    v%u, v%u, v%u", rA, rB, rC); break;
	case 0x49: sprintf(buf, "fmsub    v%u, v%u, v%u", rA, rB, rC); break;
	case 0x4A: sprintf(buf, "fcmove   v%u, v%u, v%u", rA, rB, rC); break;
	case 0x4B: sprintf(buf, "fe       v%u, v%u, v%u", rA, rB, rC); break;
	case 0x4C: sprintf(buf, "fen      v%u, v%u, v%u", rA, rB, rC); break;
	case 0x4D: sprintf(buf, "fslt     v%u, v%u, v%u", rA, rB, rC); break;
	case 0x4E: sprintf(buf, "fmove    v%u, v%u", rA, rB); break;
	case 0x4F: sprintf(buf, "fcmp     v%u, v%u", rA, rB); break;

	}


	if(id == 0)
	{
		switch (opcode)
		{
			/* ---------------- mdu ---------------- */
			case 0x50: sprintf(buf, "div      r%u, r%u", rB, rC); break;
			case 0x51: sprintf(buf, "divu     r%u, r%u", rB, rC); break;
			case 0x52: sprintf(buf, "mul      r%u, r%u", rB, rC); break;
			case 0x53: sprintf(buf, "mulu     r%u, r%u", rB, rC); break;
			case 0x54: sprintf(buf, "getmd    %s, r%u", (imm3 & 1u) ? "Q" : "P", rA); break;
			case 0x55: sprintf(buf, "setmd    %s, r%u", (imm3 & 1u) ? "Q" : "P", rB); break;

			/* ---------------- cu ---------------- */
			case 0x60: sprintf(buf, "setfr    r%u", rA); break;
			case 0x64: sprintf(buf, "emmu     r%u", rB); break;
			case 0x65: sprintf(buf, "setmmu   r%u", rB); break;
			case 0x66: sprintf(buf, "setptbr  r%u", rB); break;
			case 0x67: sprintf(buf, "tlbflush"); break;
		}
	}
	else
	{
		switch (opcode)
		{
			/* ---------------- efu ---------------- */
			case 0x50: sprintf(buf, "fdiv       r%u, r%u", rB, rC); break;
			case 0x51: sprintf(buf, "fatan2     r%u, r%u", rB, rC); break;
			case 0x52: sprintf(buf, "fsqrt      r%u", rB); break;
			case 0x53: sprintf(buf, "fsin       r%u", rB); break;
			case 0x54: sprintf(buf, "fatan      r%u", rB); break;
			case 0x55: sprintf(buf, "fexp       r%u", rB); break;
			case 0x56: sprintf(buf, "finvsqrt   r%u", rB); break;

			case 0x5E: sprintf(buf, "setef      r%u = FQ", rA); break;
			case 0x5F: sprintf(buf, "getef      FQ = r%u", rB); break;
		}
	}

	char buf2[64];
	if(immx == 1)
	{
		sprintf(buf2, "(0x%0x)", imm);
		strcat(buf,buf2);
	}
	


}

void ax_debug(AX &ax, int draw)
{
	char buffer1[256];
	char buffer2[256];

	ax_debug_op(ax.opcode1,ax.opcode2,buffer1,0);
	ax_debug_op(ax.opcode2,0,buffer2,1);

	if(draw == 1)
	{
		printf("%s   |   ", buffer1);
		printf("%s\n", buffer2);
	}

	if(draw == 2)
	{
		printf("%s\n", buffer1);
		printf("%s\n", buffer2);
	}
	
}
