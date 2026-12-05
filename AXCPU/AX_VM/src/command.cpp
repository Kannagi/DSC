/*--------------------------------------------------------------------------
 * AltairX virtual machine : command line argument handling
 *
 * Output is a fixed size option table of at most AX_OPTION_MAX (10) entries
 * plus the character buffer holding the -rom path :
 *
 *   option[AX_OPT_ROM]    = 1 when -rom  was given, path holds the name
 *   option[AX_OPT_VCPU]   = value of -vcpu
 *   option[AX_OPT_ELF]    = 1 when -elf   was given
 *   option[AX_OPT_DEBUG]  = 1 when -debug was given
 *   option[AX_OPT_CTYPE]  = value of -ctype
 *   option[AX_OPT_VERBOSE]= 1 when -v     was given
 *   option[6 .. 9]        = reserved, left to 0
 *
 * command() returns the mask of the options that were found (bit i set when
 * option[i] was given), or AX_COMMAND_ERROR (0xFFFFFFFF) on a malformed
 * command line (unknown option, missing argument, invalid number). A usage
 * message is printed on stderr in that case.
 *
 * The path buffer must be at least AX_PATH_MAX (1024) bytes long.
 *------------------------------------------------------------------------*/

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>

#include "AX.h"


static void command_usage(const char *prog)
{
	fprintf(stderr,
		"usage: %s [-rom path] [-tcpu number] [-elf] [-debug]"
		" [-model number] [-memory number] [-v]\n"
		"  -rom path       rom image to load\n"
		"  -tcpu number    cpu type\n"
		"  -elf            load the image as an elf file\n"
		"  -debug          enable debug output\n"
		"  -test           draw Frq\n"
		"  -model number   model computer\n"
		"  -v              verbose output\n"
        "  -memory number  memory size N x 1MB\n",
		(prog != NULL) ? prog : "vm_ax");
}

/* Parse a decimal / hexadecimal (0x...) unsigned number.
 * Returns 1 and stores the value on success, 0 on any parse error. */
static int command_number(const char *s, uint32_t *out)
{
	char *end;
	unsigned long v;

	if (s == NULL || *s == '\0')
		return 0;
	if (s[0] == '-' || s[0] == '+')		/* reject signed values		*/
		return 0;

	v = strtoul(s, &end, 0);

	if (end == s || *end != '\0')
		return 0;
	if (v > 0xFFFFFFFFul)
		return 0;

	*out = (uint32_t)v;
	return 1;
}

/* Copy src into dst, truncating safely at AX_PATH_MAX - 1 characters. */
static void command_path(char *dst, const char *src, const char *prog)
{
	size_t len = strlen(src);

	if (len > (size_t)(AX_PATH_MAX - 1))
	{
		fprintf(stderr, "%s: rom path truncated to %d characters\n",
			(prog != NULL) ? prog : "vm_ax", AX_PATH_MAX - 1);
		len = (size_t)(AX_PATH_MAX - 1);
	}

	memcpy(dst, src, len);
	dst[len] = '\0';
}

/*
 * Parse the command line argv (argc entries).
 *
 *   option : caller supplied array of AX_OPTION_MAX uint32_t, cleared first
 *   path   : caller supplied buffer of AX_PATH_MAX bytes for -rom
 *
 * Returns the mask of the options found, or AX_COMMAND_ERROR on error.
 */
int command(char *path, int argc, char **argv)
{
	const char *prog;
	uint32_t found = 0;
	uint32_t value;
	int i;

    

	path[0] = '\0';

	prog = (argc > 0 && argv != NULL && argv[0] != NULL) ? argv[0] : "vm_ax";
    if(argc < 2) command_usage(prog);
    

	for (i = 1; i < argc; i++)
	{
		const char *arg = argv[i];

		if (strcmp(arg, "-rom") == 0)
		{
			if (++i >= argc)
			{
				fprintf(stderr, "%s: -rom requires a path\n", prog);
				command_usage(prog);
				return AX_COMMAND_ERROR;
			}
			command_path(path, argv[i], prog);
			found |= AX_FOUND_ROM;
		}
		else if (strcmp(arg, "-tcpu") == 0)
		{
			if (++i >= argc)
			{
				fprintf(stderr, "%s: -tcpu requires a number\n", prog);
				command_usage(prog);
				return AX_COMMAND_ERROR;
			}
			if (!command_number(argv[i], &value))
			{
				fprintf(stderr, "%s: invalid -tcpu number '%s'\n", prog, argv[i]);
				command_usage(prog);
				return AX_COMMAND_ERROR;
			}

            found |= (value&0xF)<<8;
			found |= AX_FOUND_VCPU;
		}
		else if (strcmp(arg, "-model") == 0)
		{
			if (++i >= argc)
			{
				fprintf(stderr, "%s: -model requires a number\n", prog);
				command_usage(prog);
				return AX_COMMAND_ERROR;
			}
			if (!command_number(argv[i], &value))
			{
				fprintf(stderr, "%s: invalid -model number '%s'\n", prog, argv[i]);
				command_usage(prog);
				return AX_COMMAND_ERROR;
			}
            found |= (value&0xF)<<12;
			found |= AX_FOUND_CTYPE;
		}
        else if (strcmp(arg, "-memory") == 0)
		{
			if (++i >= argc)
			{
				fprintf(stderr, "%s: -memory requires a number\n", prog);
				command_usage(prog);
				return AX_COMMAND_ERROR;
			}
			if (!command_number(argv[i], &value))
			{
				fprintf(stderr, "%s: invalid -memory number '%s'\n", prog, argv[i]);
				command_usage(prog);
				return AX_COMMAND_ERROR;
			}
            found |= (value&0x7FFF)<<16;
			found |= AX_FOUND_MEMORY;
		}
		else if (strcmp(arg, "-elf") == 0)
		{
			found |= AX_FOUND_ELF;
		}
		else if (strcmp(arg, "-debug") == 0)
		{
			found |= AX_FOUND_DEBUG;
		}
		else if (strcmp(arg, "-test") == 0)
		{
			found |= AX_FOUND_TEST;
		}
		else if (strcmp(arg, "-v") == 0)
		{
			fprintf(stderr, "version 1%.2f\n",AX_VERSION);
		}
		else
		{
			fprintf(stderr, "%s: unknown option '%s'\n", prog, arg);
			command_usage(prog);
			return AX_COMMAND_ERROR;
		}
	}

	return found;
}