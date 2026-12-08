#ifndef DSC_RISCV_COMPAT_H
#define DSC_RISCV_COMPAT_H

/* Declarations minimales pour compiler microui en assembleur RISC-V sans
 * linker de libc. Le build ne produit que du .s, donc seules les
 * declarations sont necessaires. */

#include <stddef.h>

extern void *stderr;

int fprintf(void *stream, const char *fmt, ...);
void abort(void);
void qsort(void *base, size_t nmemb, size_t size,
           int (*compar)(const void *, const void *));

#endif
