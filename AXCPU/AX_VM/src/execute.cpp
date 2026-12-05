
#include <stdint.h>
#include <string.h>
#include <math.h>
#include "AX.h"


#define FLAG_Z		0x1u			/* equal					*/
#define FLAG_N		0x2u			/* less than (signed)				*/
#define FLAG_C		0x4u			/* less than (unsigned)			*/
#define FLAG_V		0x8u			/* signed overflow				*/


/* Les branches .b/.w/.l/.q comparent dans la largeur indiquee par `size`.
 * Le backend genere surtout .l (entiers 32 bits) : comparer en 64 bits des
 * valeurs chargees par ldu (donc zero-etendues) donnerait un resultat faux
 * pour les negatifs. */
static int64_t ax_sext(uint64_t v, uint32_t size)
{
	switch (size)
	{
	case 0:  return (int8_t)v;
	case 1:  return (int16_t)v;
	case 2:  return (int32_t)v;
	default: return (int64_t)v;
	}
}

static uint64_t ax_text(uint64_t v, uint32_t size)
{
	switch (size)
	{
	case 0:  return v & 0xFF;
	case 1:  return v & 0xFFFF;
	case 2:  return v & 0xFFFFFFFF;
	default: return v;
	}
}

static uint64_t ax_zext(uint64_t v, uint32_t size)
{
	switch (size)
	{
	case 0:  return (uint8_t)v;
	case 1:  return (uint16_t)v;
	case 2:  return (uint32_t)v;
	default: return v;
	}
}


/* Base de la memoire allouee par ax_init(). Les adresses AX sont des offsets
 * dans cette zone ; sans cette translation, les loads/stores utiliseraient
 * l'adresse hote brute (0x100, etc.) et provoqueraient un segfault. */
static uint8_t *ax_mem_base = NULL;

void ax_set_memory(void *base)
{
    ax_mem_base = (uint8_t *)base;
}

#define ROM_BOOT_BASE   0x00000000UL
#define SPM_L1_BASE     0x10000000UL
#define SPM_L2_BASE     0x20000000UL
#define IO_BASE         0x40000000UL
#define WRAM_BASE       0x80000000UL
#define WRAM_EXT_BASE   0x8000000000ULL

/* Les adresses AX de la WRAM sont prefixees par WRAM_BASE (ou
 * WRAM_EXT_BASE). La memoire hote allouee par ax_init() reste une image
 * contigue a l'offset 0 : on retire donc le prefixe avant d'ajouter la base. */
static uint8_t *mem_ptr(uint64_t addr)
{
    if (addr & WRAM_EXT_BASE)
        addr &= ~WRAM_EXT_BASE;
    else
        addr &= ~(uint64_t)WRAM_BASE;
    return ax_mem_base + (size_t)addr;
}

static uint8_t spm_l1[0x4000];
static uint8_t spm_l2[0x100000];



static void mem_read(uint64_t addr, void *data, int size)
{
    uint8_t *p;
	if( (addr & WRAM_BASE) || (addr & WRAM_EXT_BASE) )
	{
		p = mem_ptr(addr);
	}
	else if(addr & IO_BASE)
	{
		ax_io(1,addr,*(const uint32_t *)data);
		return;
	}
	else if(addr & SPM_L1_BASE)
	{
		p = spm_l1 + addr;
	}
	else if(addr & SPM_L2_BASE)
	{
		p = spm_l2 + addr;
	}
	else
	{
		return;
	}

    switch (size)
	{
        case 0: // 8 bits (1 octet)
            *(uint8_t *)data = *(volatile uint8_t *)p;
            break;
            
        case 1: // 16 bits (2 octets)
            *(uint16_t *)data = *(volatile uint16_t *)p;
            break;
            
        case 2: // 32 bits (4 octets)
            *(uint32_t *)data = *(volatile uint32_t *)p;
            break;
            
        case 3: // 64 bits (8 octets)
            *(uint64_t *)data = *(volatile uint64_t *)p;
            break;

    }

	
}



static void mem_write(uint64_t addr, const void *data, int size)
{
	uint8_t *p;
	if( (addr & WRAM_BASE) || (addr & WRAM_EXT_BASE) )
	{
		p = mem_ptr(addr);
	}
	else if(addr & IO_BASE)
	{
		ax_io(2,addr,*(const uint32_t *)data);
		return;
	}
	else if(addr & SPM_L1_BASE)
	{
		p = spm_l1 + addr;
	}
	else if(addr & SPM_L2_BASE)
	{
		p = spm_l2 + addr;
	}
	else
	{
		return;
	}

	switch (size)
	{
		case 0: // 8 bits (1 octet)
			*(volatile uint8_t *)p = *(const uint8_t *)data;
			break;
			
		case 1: // 16 bits (2 octets)
			*(volatile uint16_t *)p = *(const uint16_t *)data;
			break;
			
		case 2: // 32 bits (4 octets)
			*(volatile uint32_t *)p = *(const uint32_t *)data;
			break;
			
		case 3: // 64 bits (8 octets)
			*(volatile uint64_t *)p = *(const uint64_t *)data;
			break;
	}
}



#include <cstdio>
void  execute(AX_CPU_OPCODE &axc,AX_CPU_REGISTER &axr,uint32_t opcode, uint32_t id)
{
	uint32_t rA = axc.rA;
	uint32_t rB = axc.rB;
	uint32_t rC = axc.rC;

	uint32_t offset;
    uint32_t len;
	uint32_t shift;
	

	switch(opcode) // 0 - 127 instruction
    {
	/* ---------------- control transfer ---------------- */

	case 0x00: /* break / syscall */
		axr.ir = axr.pc;					/* save the return address */
		axr.pc = (uint32_t)(axc.imm3 & 0x1F) << 4;		/* jump to the trap vector */
		break;

	case 0x01:
		axr.pc = axr.ir;				
		break;

	case 0x02: /* beq rC, rB, label : branche si rC == rB */
		if (ax_zext(axr.r[axc.rC], axc.size) ==
		    ax_zext(axr.r[axc.rB], axc.size))
			axr.pc += axc.immbr1;
		break;

	case 0x03: /* bne rC, rB, label : branche si rC != rB */
		if (ax_zext(axr.r[axc.rC], axc.size) !=
		    ax_zext(axr.r[axc.rB], axc.size))
			axr.pc += axc.immbr1;
		break;

	case 0x04: /* blt rC, rB, label : branche si rC < rB (signé) */
		if (ax_sext(axr.r[axc.rC], axc.size) <
		    ax_sext(axr.r[axc.rB], axc.size))
			axr.pc += axc.immbr1;
		break;

	case 0x05: /* bge rC, rB, label : branche si rC >= rB (signé) */
		if (ax_sext(axr.r[axc.rC], axc.size) >=
		    ax_sext(axr.r[axc.rB], axc.size))
			axr.pc += axc.immbr1;
		break;

	case 0x06: /* bltu rC, rB, label : branche si rC < rB (non signé) */
		if (ax_zext(axr.r[axc.rC], axc.size) <
		    ax_zext(axr.r[axc.rB], axc.size))
			axr.pc += axc.immbr1;
		break;

	case 0x07: /* bgeu rC, rB, label : branche si rC >= rB (non signé) */
		if (ax_zext(axr.r[axc.rC], axc.size) >=
		    ax_zext(axr.r[axc.rB], axc.size))
			axr.pc += axc.immbr1;
		break;

	case 0x08: /* bra label */
		axr.pc += axc.immbr2;
		break;

	case 0x09: /* callr label */
		axr.r[rA] = axr.pc;
		axr.pc += axc.immbr2;
		break;

	case 0x0A: /* jump label */
		axr.pc = axc.immbr2;
		break;

	case 0x0B: /* call label */
		axr.r[rA] = axr.pc;
		axr.pc = axc.immbr2;
		break;

	case 0x0C: /* bra rB */
		axr.pc += axr.r[rB];
		break;

	case 0x0D: /* callr rB */
		axr.r[rA] = axr.pc;
		axr.pc += axr.r[rB];
		break;

	case 0x0E: /* jump rB */
		axr.pc = axr.r[rB];
		break;

	case 0x0F: /* call rB */
		axr.r[rA] = axr.pc;
		axr.pc = axr.r[rB];
		break;

	/* ---------------- alu ---------------- */

	case 0x10: /* add rA,rB,rC<<imm : rA = rB + (rC << imm) */
		axr.r[rA] = axr.r[rB] + (axr.r[rC] << axc.imm3);

		axr.r[rA] = ax_text(axr.r[rA],axc.size);
		break;

	case 0x11: /* sub rA,rB,rC<<imm : rA = rB - (rC << imm) */
		axr.r[rA] = axr.r[rB] - (axr.r[rC] << axc.imm3);

		axr.r[rA] = ax_text(axr.r[rA],axc.size);
		break;

	case 0x12: /* adds rA,rB,rC : rA = sext(rB + rC) */
		{
			uint32_t res = axr.r[rB] + axr.r[rC];
			shift = 64;

			if(axc.size == 0) shift = 8;
			if(axc.size == 1) shift = 16;
			if(axc.size == 2) shift = 32;

			axr.r[rA] = ax_sign(res,shift);
		}
		break;

	case 0x13: /* subs rA,rB,rC : rA = sext(rB - rC) */
		{
			uint64_t res = axr.r[rB] - axr.r[rC];
			shift = 64;

			if(axc.size == 0) shift = 8;
			if(axc.size == 1) shift = 16;
			if(axc.size == 2) shift = 32;

			axr.r[rA] = ax_sign(res,shift);
			//set_flags_sub(axr.r[rB], axr.r[rC], res);
		}
		break;

	case 0x14: /* se rA,rB,rC : rA = (rB == rC) */
		axr.r[rA] = (axr.r[rB] == axr.r[rC]) ? 1u : 0u;
		break;

	case 0x15: /* sen rA,rB,rC : rA = (rB != rC) */
		axr.r[rA] = (axr.r[rB] != axr.r[rC]) ? 1u : 0u;
		break;

	case 0x16: /* slts rA,rB,rC : rA = (rB < rC) signed */
		axr.r[rA] = ((int32_t)axr.r[rB] < (int32_t)axr.r[rC]) ? 1u : 0u;
		break;

	case 0x17: /* sltu rA,rB,rC : rA = (rB < rC) unsigned */
		axr.r[rA] = (axr.r[rB] < axr.r[rC]) ? 1u : 0u;
		break;

	case 0x18: /* min rA,rB,rC : rA = min(rB,rC) signed */
		axr.r[rA] = ((int32_t)axr.r[rB] < (int32_t)axr.r[rC]) ? axr.r[rB] : axr.r[rC];
		break;

	case 0x19: /* max rA,rB,rC : rA = max(rB,rC) signed */
		axr.r[rA] = ((int32_t)axr.r[rB] > (int32_t)axr.r[rC]) ? axr.r[rB] : axr.r[rC];
		break;

	case 0x1A: /* abs rA,rB : rA = |rB| */
		axr.r[rA] = (axr.r[rB] & 0x80000000u) ? (0u - axr.r[rB]) : axr.r[rB];
		break;

	case 0x1B: /* sbit rA,rB,rC : rA = (rB & rC) == rC */
		axr.r[rA] = ((axr.r[rB] & axr.r[rC]) == axr.r[rC]) ? 1u : 0u;
		break;

	case 0x1C: /* cntp rA,rB : rA = cntp(rB) */
		axr.r[rA] = (uint32_t)__builtin_popcount(axr.r[rB]);
		break;

	case 0x1D: /* cntzr rA,rB : rA = number of zero bits on the right */
		axr.r[rA] = (axr.r[rB] != 0) ? (uint32_t)__builtin_ctz(axr.r[rB]) : 32u;
		break;

	case 0x1E: /* cntzl rA,rB : rA = number of zero bits on the left */
		axr.r[rA] = (axr.r[rB] != 0) ? (uint32_t)__builtin_clz(axr.r[rB]) : 32u;
		break;

	case 0x1F: /* andn rA,rB,rC : rA = rB & -rC */
		axr.r[rA] = axr.r[rB] & (0u - axr.r[rC]);
		break;

	/* ---------------- logic ---------------- */

	case 0x20: // nop
		
		break;

	case 0x21: /* movei rA,imm : rA = imm */
		axr.r[rA] = axc.imm;
		break;

	case 0x22: /* xor rA,rB,rC : rA = rB ^ rC */
		axr.r[rA] = axr.r[rB] ^ axr.r[rC];
		break;

	case 0x23: /* or rA,rB,rC : rA = rB | rC */
		axr.r[rA] = axr.r[rB] | axr.r[rC];
		break;

	case 0x24: /* and rA,rB,rC : rA = rB & rC */
		axr.r[rA] = axr.r[rB] & axr.r[rC];
		break;

	case 0x25: /* cmove rA,rB,rC : rA = (rB == 0) ? rC : rA */
		if (axr.r[rB] == 0)
			axr.r[rA] = axr.r[rC];
		break;

	case 0x26: /* cmove rA,rB,rC : rA = (rB != 0) ? rC : rA */
		if (axr.r[rB] != 0)
			axr.r[rA] = axr.r[rC];
		break;

	case 0x27: /* rev rA,rB : rA = rev(rB) */
		{
			uint32_t src = axr.r[rB];
			uint32_t dst = 0;
			int i;

			for (i = 0; i < 32; i++)
			{
				dst = (dst << 1) | (src & 1u);
				src >>= 1;
			}
			axr.r[rA] = dst;
		}
		break;

	/* ---------------- shifts ---------------- */

	case 0x28: /* lsl rA,rB,rC : rA = rB << rC */
		axr.r[rA] = axr.r[rB] << (axr.r[rC] & 31u);
		break;

	case 0x29: /* asr rA,rB,rC : rA = rB >> rC (arithmetic) */
		axr.r[rA] = axr.r[rB] >> (axr.r[rC] & 31u);
		break;

	case 0x2A: /* lsr rA,rB,rC : rA = rB >> rC (logical) */
		axr.r[rA] = axr.r[rB] >> (axr.r[rC] & 31u);
		break;

	case 0x2B: /* rtl rA,rB,rC : rA = rB rotate left rC */
		{
			uint32_t s = axr.r[rC] & 31u;

			axr.r[rA] = (s != 0) ? ((axr.r[rB] << s) | (axr.r[rB] >> (32u - s))) : axr.r[rB];
		}
		break;

	case 0x2C: /* rtr rA,rB,rC : rA = rB rotate right rC */
		{
			uint32_t s = axr.r[rC] & 31u;

			axr.r[rA] = (s != 0) ? ((axr.r[rB] >> s) | (axr.r[rB] << (32u - s))) : axr.r[rB];
		}
		break;

	case 0x2D: /* ext rA,rB,imm1,imm2 : rA = (rB >> imm1) & ((1 << imm2) - 1) */
		offset = axr.r[rC] & 0x1F;
    	len    = (axr.r[rC] >> 5) & 0x1F;

		axr.r[rA] = (axr.r[rB]>>offset)&((1<<len)-1);
		break;

	case 0x2E: /* ins rA,rB,imm1,imm2 : rA = (rB << imm1) & ((1 << imm2) - 1) */
		offset = axr.r[rC] & 0x1F;
    	len    = (axr.r[rC] >> 5) & 0x1F;
		axr.r[rA] = (axr.r[rB]<<offset)&((1<<len)-1);
		break;

	case 0x2F: /* sand rA,rB,rC : rA = rB & rC */
		axr.r[rA] = axr.r[rB] & axr.r[rC];
		break;

	/* ---------------- lsu ---------------- */

	case 0x30: /* ld rA,rC[rB<<imm] : rA = MEMORY(rB + rC) */
		{
			/* Calculer l'adresse avant de mettre rA a zero : rA et rC
			 * peuvent etre le meme registre (ldu rX, 0[rX]). */
			uint64_t addr = axr.r[rC]+(axr.r[rB]<<axc.imm3)+
			                (int32_t)axc.immbr2;
			/* mem_read ne remplit que les octets de la taille demandee : on
			 * remet le registre a zero avant, sinon les bits hauts gardent
			 * une valeur perimee (registres 64 bits). */
			axr.r[rA] = 0;
			mem_read(addr, &axr.r[rA], axc.size);

			uint64_t v = axr.r[rA];
			switch(axc.size)
			{
				case 0: if(v & 0x80ull)         v |= ~0xFFull;         break;
				case 1: if(v & 0x8000ull)       v |= ~0xFFFFull;       break;
				case 2: if(v & 0x80000000ull)   v |= ~0xFFFFFFFFull;   break;
				default: break;
			}
			axr.r[rA] = v;
		}
		break;

	case 0x31: /* ldu : unsigned (zero extended) variant of ld */
		{
			uint64_t addr = axr.r[rC]+(axr.r[rB]<<axc.imm3)+
			                (int32_t)axc.immbr2;
			axr.r[rA] = 0;
			mem_read(addr, &axr.r[rA], axc.size);
		}
		break;

	case 0x32: /* fld vA,rC[rB<<imm] : vA = MEMORY(rB + rC) */
			mem_read( axr.r[rC]+(axr.r[rB]<<axc.imm3)+(int32_t)axc.immbr2,
			          &axr.v[rA], axc.size);
		break;

	case 0x34: /* st rB,rC+imm : MEMORY(rC + imm) = rB */
			mem_write(axr.r[rC]+(int32_t)axc.immbr2, &axr.r[rB], axc.size);
		break;

	case 0x36: /* fst vB,rC+imm : MEMORY(rC + imm) = vB */
			mem_write(axr.r[rC]+(int32_t)axc.immbr2, &axr.r[rB], axc.size);
		break;

	/* ---------------- cache / fence ---------------- */

	case 0x38: /* prefetch : memory is always resident, nothing to do */
		break;

	case 0x39: /* invalidate : invalidate the cache line, no cache is modelled */
		break;

	case 0x3A: /* flush : flush the cache, no cache is modelled */
		break;

	case 0x3C: /* clear : clear the buffer, nothing to do */
		break;

	case 0x3D: /* fence : order the memory operations */
		
		break;

	case 0x3E: /* ld_acq : load with acquire semantics */
		//axr.r[rA] = mem_read32(axr.r[rC] + (axr.r[rB] << axc.imm3));
		
		break;

	case 0x3F: /* st_rel : store with release semantics */
		
		//mem_write32(axr.r[rC] + (uint32_t)imm, axr.r[rB]);
		break;

	/* ---------------- fpu ---------------- */

	case 0x40: /* fadd vA,vB,vC : vA = vB + vC */
		axr.v[rA] = axr.v[rB] + axr.v[rC];
		break;

	case 0x41: /* fsub vA,vB,vC : vA = vB - vC */
		axr.v[rA] = axr.v[rB] - axr.v[rC];
		break;

	case 0x42: /* fmul vA,vB,vC : vA = vB * vC */
		axr.v[rA] = axr.v[rB] * axr.v[rC];
		break;

	case 0x43: /* fnmul vA,vB,vC : vA = -vB * vC */
		axr.v[rA] = -(axr.v[rB] * axr.v[rC]);
		break;

	case 0x44: /* fmin vA,vB,vC : vA = min(vB,vC) */
		axr.v[rA] = (axr.v[rB] < axr.v[rC]) ? axr.v[rB] : axr.v[rC];
		break;

	case 0x45: /* fmax vA,vB,vC : vA = max(vB,vC) */
		axr.v[rA] = (axr.v[rB] > axr.v[rC]) ? axr.v[rB] : axr.v[rC];
		break;

	case 0x46: /* fneg vA,vB : vA = -vB */
		axr.v[rA] = -axr.v[rB];
		break;

	case 0x47: /* fabs vA,vB : vA = |vB| */
		axr.v[rA] = fabs(axr.v[rB]);
		break;

	case 0x48: /* fmadd : vA = vA + vB * vC */
		axr.v[48] = axr.v[48] + axr.v[rB] * axr.v[rC];
		break;

	case 0x49: /* fmsub : vA = vA - vB * vC */
		axr.v[48] = axr.v[48] - axr.v[rB] * axr.v[rC];
		break;

	case 0x4A: /* fcmove : vA = (vB != 0) ? vC : vA */
		if (axr.v[rB] != 0.0f)
			axr.v[rA] = axr.v[rC];
		break;

	case 0x4B: /* fe : flag = (vA == vB) */
		axr.v[rA] = (axr.v[rB] == axr.v[rC]);
		break;

	case 0x4C: /* fen : flag = (vA != vB) */
		axr.v[rA] = (axr.v[rB] != axr.v[rB]);
		break;

	case 0x4D: /* fslt : flag = (vA < vB) */
		axr.v[rA] = (axr.v[rC] < axr.v[rB]);
		break;

	case 0x4E: /* fmove vA,vB : vA = vB */
		axr.v[rA] = axr.v[rB];
		break;

	case 0x4F: /* fcmp vA,vB : compare and set the flags */
		axr.flags = 0;
		if (axr.v[rA] == axr.v[rB])
			axr.flags |= FLAG_Z;
		if (axr.v[rA] < axr.v[rB])
			axr.flags |= FLAG_N;
		break;

	case 0xFF: /* end */
				axr.r[40] = 0xFF;
				break;

	default:
		break;

    }

	if(id == 0)
	{
		switch(opcode)
    	{
			/* ---------------- mdu ---------------- */

			case 0x50: /* div rB,rC : axc.Q = rB / rC (signed) */
				if (axr.r[rC] == 0)
					axr.Q = 0;
				else if (axr.r[rB] == 0x80000000u && axr.r[rC] == 0xFFFFFFFFu)
					axr.Q = 0x80000000u;		/* INT_MIN / -1 overflow */
				else
					axr.Q = (uint32_t)((int32_t)axr.r[rB] / (int32_t)axr.r[rC]);
				break;

			case 0x51: /* divu rB,rC : axc.Q = rB / rC (unsigned) */
				axr.Q = (axr.r[rC] != 0) ? (axr.r[rB] / axr.r[rC]) : 0u;
				break;

			case 0x52: /* mul rB,rC : axc.P = rB * rC (signed) */
				axr.P = (uint64_t)((int64_t)(int32_t)axr.r[rB] * (int64_t)(int32_t)axr.r[rC]);
				break;

			case 0x53: /* mulu rB,rC : axc.P = rB * rC (unsigned) */
				axr.P = (uint64_t)axr.r[rB] * (uint64_t)axr.r[rC];
				break;

			case 0x54: /* getmd PQ,rA : rA = Q or the low half of P (imm1 selects) */
				axr.r[rA] = ((axc.imm3 & 1) != 0) ? axr.Q : (uint32_t)axr.P;
				break;

			case 0x55: /* setmd PQ,rB : Q or axc.P = rB (imm1 selects) */
				if ((axc.imm3 & 1) != 0)
					axr.Q = axr.r[rB];
				else
					axr.P = (uint64_t)axr.r[rB];
				break;

			/* ---------------- cu ---------------- */

			case 0x60: /* setfr rA : axc.flags rA */
				axr.flags = axr.r[rA];
				break;

			case 0x64: /* emmu rB : 0 = disable / 1 = enable */
				axr.mmu_enabled = (axr.r[rB] != 0) ? 1 : 0;
				break;

			case 0x65: /* setmmu rB */
				axr.mmu_ctrl = axr.r[rB];
				break;

			case 0x66: /* setptbr rB */
				axr.ptbr = axr.r[rB];
				break;

			case 0x67: /* tlbflush */
				axr.tlb_stamp = 1;
				break;
			default:
				break;
		}
	}
	else
	{
		switch(opcode)
    	{
			/* ---------------- efu ---------------- */

			case 0x50: /* FDIV */
					axr.FQ = axr.v[rB] / axr.v[rC];
				break;

			case 0x52: /* FSQRT */
                    axr.FQ = sqrt(axr.v[rB]);
                break;

            case 0x53: /* FSIN */
                    axr.FQ = sin(axr.v[rB]);
                break;

            case 0x54: /* FATAN */
                    axr.FQ = atan(axr.v[rB]);
                break;

            case 0x55: /* FEXP */
                    axr.FQ = exp(axr.v[rB]);
                break;

            case 0x56: /* FINVSQRT */
                    axr.FQ = 1.0 / sqrt(axr.v[rB]);
                break;


			case 0x5E: /* SETEF */
					axr.v[rA] = axr.FQ;
				break;

			case 0x5F: /* GETEF */
					axr.FQ = axr.v[rB];
				break;

			/* ---------------- vu ---------------- */


			default:
				break;
		}
	}
}
