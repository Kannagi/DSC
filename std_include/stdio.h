#ifndef _STDIO_H
#define _STDIO_H

/* Mini libC AX/DSC.
 *
 * printf/sprintf/snprintf sont a arite fixe : le compilateur DSC ne
 * supporte pas les varargs. Les definitions prennent 8 arguments au total
 * (format inclus) et lisent les arguments dans a0..a7.
 * Formats supportes : %d %i %u %x %X %o %c %s %p %% (pas de %f).
 */

#include <stddef.h>

#ifdef __cplusplus
extern "C" {
#endif

int printf(const char *format, ...);
int sprintf(char *str, const char *format, ...);
int snprintf(char *str, size_t size, const char *format, ...);

int puts(const char *s);
int putchar(int c);

#ifdef __cplusplus
}
#endif

#endif /* _STDIO_H */
