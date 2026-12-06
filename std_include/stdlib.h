#ifndef _STDLIB_H
#define _STDLIB_H

/* Mini libC AX/DSC : allocation, conversion, aleatoire. */

#include <stddef.h>

#ifdef __cplusplus
extern "C" {
#endif

#ifndef RAND_MAX
#define RAND_MAX 0x7FFF
#endif

void *malloc(size_t size);
void *calloc(size_t nmemb, size_t size);
void free(void *ptr);

int atoi(const char *s);
int abs(int v);

void srand(unsigned int seed);
int rand(void);

int puts(const char *s);

#ifdef __cplusplus
}
#endif

#endif /* _STDLIB_H */
