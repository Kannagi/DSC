#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <ctime>
#include "AX.h"

int main(int argc, char **argv)
{
	char path[512];

	int option = command(path,argc, argv);

	if( option == 0 ) return 0;

	int sz = 0;
	void *buffer = loadFile(path,sz);

	if(sz == 0) return 0;

	int memory = option>>16;
	int model  = (option>>8)&0xF;
	int cpu    = (option>>12)&0xF;


	AX ax;
	ax_init(ax,memory,model,cpu,buffer,sz);
	int run = 0;
	int i = 200000000;
	

	if(option & AX_FOUND_DEBUG)
	{
		printf("MODE DEBUG:\n");
		while(run == 0)
		{
			run = core_exe(ax);
			ax_debug(ax,1);

			i--;
			if(i == 0) return 0;
		}

		
		return 0;
	}


	if(option & AX_FOUND_TEST)
	{
		printf("MODE TEST:\n");
		int batch_loops = 0;
		const int CHECK_INTERVAL = 1000000;

		clock_t start_time = clock();
		int cycle  = 0;
		while(run == 0)
		{
			run = core_exe(ax);

			batch_loops++;
			cycle++;

			if(batch_loops > CHECK_INTERVAL)
			{			
				if(clock() > (start_time+CLOCKS_PER_SEC) )
				{
					float frq = (float)cycle / 1000000.0f;
					printf("Frequence : %.2f MHz\n",frq);

					cycle = 0;
					start_time = clock();
				}

				batch_loops = 0;
				
			}
		}
		return 0;
	}

	printf("MODE NORMAL:\n");

	while(run == 0)
	{
		run = core_exe(ax);
	}

	return 0;
}

