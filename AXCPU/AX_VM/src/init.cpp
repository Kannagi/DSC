#include <stdlib.h>
#include <cstdio>
#include <stdint.h>
#include <cstring>
#include "AX.h"



void ax_init(AX &ax,int memory,int model,int cpu,void *buffer,int sz)
{
    ax.memory = (uint64_t*)malloc(memory<<20);
	if (ax.memory == NULL)
	{
		fprintf(stderr, "Memory VM allocation error : %d\n",sz);
		return;
	}

    ax_set_memory(ax.memory);

    ax.model = model;
    ax.cpu = cpu;

    ax.reg.pc = 0x100;
    ax.reg.r[40] = 0;

    if(sz == 0) return;
    
    memcpy(ax.memory, buffer, sz);
}