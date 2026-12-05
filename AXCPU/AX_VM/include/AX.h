#pragma once

typedef struct
{
    uint32_t rA;
    uint32_t rB;
    uint32_t rC;

    uint32_t size;
    uint32_t imm3;
    uint32_t imm;
    uint32_t immbr1;
    uint32_t immbr2;
    float    fimm;

} AX_CPU_OPCODE;

typedef struct
{
    uint64_t P;
    uint64_t Q;
    float FQ;

    uint32_t pc;
    uint32_t ir;
    uint32_t flags;

    uint64_t r[64];
    float    v[64];

    uint32_t	mmu_enabled;		
    uint32_t	mmu_ctrl;	
    uint32_t	ptbr;			
    uint32_t	tlb_stamp;	
} AX_CPU_REGISTER;

typedef struct
{
    AX_CPU_REGISTER reg;
    uint64_t *memory;
    uint32_t opcode1,opcode2;

    int model,cpu;

} AX;


/* ---- output layout ---------------------------------------------------- */
#define AX_VERSION 1.0f

#define AX_OPTION_MAX	10		/* option[] holds at most 10 entries	*/
#define AX_PATH_MAX	1024		/* size of the path buffer		*/

#define AX_OPT_ROM	0		/* option[0] : rom path flag		*/
#define AX_OPT_VCPU	1		/* option[1] : vcpu count		*/
#define AX_OPT_ELF	2		/* option[2] : elf flag		*/
#define AX_OPT_DEBUG	3		/* option[3] : debug flag		*/
#define AX_OPT_CTYPE	4		/* option[4] : cpu type			*/
#define AX_OPT_VERBOSE	5		/* option[5] : verbose flag		*/
#define AX_OPT_MEMORY	6
#define AX_OPT_TEST	    7
/* ---- returned bit mask ------------------------------------------------ */

#define AX_FOUND_ROM	(1u << AX_OPT_ROM)
#define AX_FOUND_VCPU	(1u << AX_OPT_VCPU)
#define AX_FOUND_ELF	(1u << AX_OPT_ELF)
#define AX_FOUND_DEBUG	(1u << AX_OPT_DEBUG)
#define AX_FOUND_CTYPE	(1u << AX_OPT_CTYPE)
#define AX_FOUND_MEMORY	(1u << AX_OPT_MEMORY)
#define AX_FOUND_TEST	(1u << AX_OPT_TEST)

#define AX_COMMAND_ERROR	-1


uint32_t ax_sign(uint32_t value, int nbit);
int core_exe(AX &ax);
void ax_init(AX &ax,int memory,int model,int cpu,void *buffer,int sz);
void ax_set_memory(void *base);
void execute(AX_CPU_OPCODE &axc,AX_CPU_REGISTER &axr,uint32_t opcode, uint32_t id);
void ax_debug(AX &ax, int draw);
int command(char *path, int argc, char **argv);
void* loadFile(const char* filename,int &sz);
void ax_io(int rw, uint32_t addr,uint32_t data);