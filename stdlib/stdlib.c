/* Mini libC AX/DSC.
 *
 * - malloc/free/calloc sur un tas fixe en RAM (0x80100000, 7 Mo).
 *   Le runner doit etre lance avec -memory 8.
 * - putchar/puts/printf : sortie sur la console AX via __dsc_write.
 * - sprintf/snprintf : formatage en memoire.
 * - printf/sprintf/snprintf ont une arite fixe (8 arguments au total) :
 *   DSC ne supporte pas les varargs. Formats : %d %i %u %x %X %o %c %s %p %%.
 * - Pas de float/double, pas de fichiers.
 */

#include <stddef.h>
#include <stdint.h>
#include <string.h>

/* Runtime fourni par DSC. */
void __dsc_write(int slot, int value);

/* ------------------------------------------------------------------ */
/* Console                                                             */
/* ------------------------------------------------------------------ */

static int con_slot = 0;

int putchar(int c)
{
    __dsc_write(con_slot, c & 0xFF);
    con_slot = (con_slot + 1) & 0x3FFF;
    return c;
}

int puts(const char *s)
{
    while (*s != '\0')
        putchar(*s++);
    putchar('\n');
    return 0;
}

/* ------------------------------------------------------------------ */
/* Allocation memoire                                                  */
/* ------------------------------------------------------------------ */

#define HEAP_BASE  ((unsigned char *)0x80100000u)
#define HEAP_SIZE  (7u * 1024u * 1024u)
#define ALIGNMENT  8u

typedef struct block {
    size_t        size;
    struct block *next;
    int           free;
    size_t        _pad;
} block_t;

static block_t *blocks = NULL;

static void heap_init(void)
{
    blocks = (block_t *)HEAP_BASE;
    blocks->size = HEAP_SIZE - sizeof(block_t);
    blocks->next = NULL;
    blocks->free = 1;
}

void *malloc(size_t size)
{
    block_t *b;

    if (size == 0)
        return NULL;

    if (blocks == NULL)
        heap_init();

    size = (size + (ALIGNMENT - 1)) & ~(size_t)(ALIGNMENT - 1);

    for (b = blocks; b != NULL; b = b->next) {
        if (b->free && b->size >= size)
            break;
    }

    if (b == NULL)
        return NULL;

    if (b->size >= size + sizeof(block_t) + ALIGNMENT) {
        block_t *rest = (block_t *)((unsigned char *)(b + 1) + size);

        rest->size = b->size - size - sizeof(block_t);
        rest->next = b->next;
        rest->free = 1;

        b->size = size;
        b->next = rest;
    }

    b->free = 0;
    return (void *)(b + 1);
}

void *calloc(size_t nmemb, size_t size)
{
    size_t total = nmemb * size;
    void *p = malloc(total);

    if (p != NULL)
        memset(p, 0, total);

    return p;
}

void free(void *ptr)
{
    block_t *b;

    if (ptr == NULL)
        return;

    b = ((block_t *)ptr) - 1;
    b->free = 1;

    for (b = blocks; b != NULL && b->next != NULL; ) {
        if (b->free && b->next->free) {
            b->size += sizeof(block_t) + b->next->size;
            b->next = b->next->next;
        } else {
            b = b->next;
        }
    }
}

/* ------------------------------------------------------------------ */
/* Formatage                                                           */
/* ------------------------------------------------------------------ */

typedef void (*fmt_out_t)(void *ctx, int c);

__attribute__((noinline))
static int print_unsigned(fmt_out_t out, void *ctx, unsigned int value,
                          unsigned int base, int flags, int width, char sign)
{
    const char *digits = (flags & 1) ? "0123456789ABCDEF" : "0123456789abcdef";
    int zero = (flags & 2) != 0;
    int left = (flags & 4) != 0;
    char tmp[32];
    int len = 0;
    int total;

    if (value == 0) {
        tmp[len++] = '0';
    } else {
        while (value != 0) {
            tmp[len++] = digits[value % base];
            value /= base;
        }
    }

    total = len + (sign ? 1 : 0);

    if (!left && !zero && width > total) {
        int n = width - total;
        while (n-- > 0)
            out(ctx, ' ');
    }

    if (sign)
        out(ctx, sign);

    if (!left && zero && width > total) {
        int n = width - total;
        while (n-- > 0)
            out(ctx, '0');
    }

    while (len > 0)
        out(ctx, tmp[--len]);

    if (left && width > total) {
        int n = width - total;
        while (n-- > 0)
            out(ctx, ' ');
    }

    return width > total ? width : total;
}

static int fmt_core(fmt_out_t out, void *ctx, const char *fmt,
                    const int *args, int nargs)
{
    int count = 0;
    int argi = 0;

    while (*fmt != '\0') {
        int left = 0, zero = 0, plus = 0;
        int width = 0;
        char spec;
        int v;

        if (*fmt != '%') {
            out(ctx, *fmt++);
            count++;
            continue;
        }

        fmt++;

        if (*fmt == '%') {
            out(ctx, '%');
            count++;
            fmt++;
            continue;
        }

        while (*fmt == '-' || *fmt == '0' || *fmt == '+') {
            if (*fmt == '-')
                left = 1;
            if (*fmt == '0')
                zero = 1;
            if (*fmt == '+')
                plus = 1;
            fmt++;
        }

        while (*fmt >= '0' && *fmt <= '9') {
            width = width * 10 + (*fmt - '0');
            fmt++;
        }

        if (*fmt == 'l' || *fmt == 'h')
            fmt++;

        spec = *fmt;
        if (spec == '\0')
            break;
        fmt++;

        v = (argi < nargs) ? args[argi] : 0;
        argi++;

        switch (spec) {
        case 'c': {
            int c = v & 0xFF;
            if (!left && width > 1) {
                int n = width - 1;
                while (n-- > 0)
                    out(ctx, ' ');
            }
            out(ctx, c);
            if (left && width > 1) {
                int n = width - 1;
                while (n-- > 0)
                    out(ctx, ' ');
            }
            count += width > 1 ? width : 1;
            break;
        }

        case 's': {
            const char *str = (const char *)v;
            int len;

            if (str == NULL)
                str = "(null)";
            len = (int)strlen(str);

            if (!left && width > len) {
                int n = width - len;
                while (n-- > 0)
                    out(ctx, ' ');
            }
            while (*str != '\0')
                out(ctx, *str++);
            if (left && width > len) {
                int n = width - len;
                while (n-- > 0)
                    out(ctx, ' ');
            }
            count += width > len ? width : len;
            break;
        }

        case 'd':
        case 'i': {
            int sv = v;
            char sign = 0;
            unsigned int u;

            if (sv < 0) {
                sign = '-';
                u = (unsigned int)(-(sv + 1)) + 1u;
            } else {
                if (plus)
                    sign = '+';
                u = (unsigned int)sv;
            }
            count += print_unsigned(out, ctx, u, 10,
                                    (zero ? 2 : 0) | (left ? 4 : 0),
                                    width, sign);
            break;
        }

        case 'u':
            count += print_unsigned(out, ctx, (unsigned int)v, 10,
                                    (zero ? 2 : 0) | (left ? 4 : 0),
                                    width, 0);
            break;

        case 'x':
            count += print_unsigned(out, ctx, (unsigned int)v, 16,
                                    (zero ? 2 : 0) | (left ? 4 : 0),
                                    width, 0);
            break;

        case 'X':
            count += print_unsigned(out, ctx, (unsigned int)v, 16,
                                    1 | (zero ? 2 : 0) | (left ? 4 : 0),
                                    width, 0);
            break;

        case 'o':
            count += print_unsigned(out, ctx, (unsigned int)v, 8,
                                    (zero ? 2 : 0) | (left ? 4 : 0),
                                    width, 0);
            break;

        case 'p':
            out(ctx, '0');
            out(ctx, 'x');
            count += 2;
            count += print_unsigned(out, ctx, (unsigned int)v, 16, 0, 0, 0);
            break;

        default:
            out(ctx, '%');
            out(ctx, spec);
            count += 2;
            break;
        }
    }

    return count;
}

static void console_out(void *ctx, int c)
{
    (void)ctx;
    putchar(c);
}

/* 8 arguments au total (format + 7 valeurs). */
__attribute__((noinline))
int printf(const char *fmt, int a0, int a1, int a2, int a3,
           int a4, int a5, int a6)
{
    int args[7] = {a0, a1, a2, a3, a4, a5, a6};
    return fmt_core(console_out, NULL, fmt, args, 7);
}

struct sbuf {
    char *p;
};

static void sbuf_out(void *ctx, int c)
{
    struct sbuf *b = (struct sbuf *)ctx;
    *b->p++ = (char)c;
}

/* 8 arguments au total (buffer + format + 6 valeurs). */
__attribute__((noinline))
int sprintf(char *str, const char *fmt, int a0, int a1, int a2,
            int a3, int a4, int a5)
{
    struct sbuf b;
    int args[6] = {a0, a1, a2, a3, a4, a5};
    int n;

    b.p = str;
    n = fmt_core(sbuf_out, &b, fmt, args, 6);
    *b.p = '\0';
    return n;
}

struct nbuf {
    char   *p;
    size_t  left;
};

static void nbuf_out(void *ctx, int c)
{
    struct nbuf *b = (struct nbuf *)ctx;

    if (b->left > 1) {
        *b->p++ = (char)c;
        b->left--;
    }
}

/* 8 arguments au total (buffer + taille + format + 5 valeurs). */
__attribute__((noinline))
int snprintf(char *str, size_t size, const char *fmt, int a0, int a1,
             int a2, int a3, int a4)
{
    struct nbuf b;
    int args[5] = {a0, a1, a2, a3, a4};
    int n;

    b.p = str;
    b.left = size;
    n = fmt_core(nbuf_out, &b, fmt, args, 5);
    if (size > 0)
        *b.p = '\0';
    return n;
}

/* ------------------------------------------------------------------ */
/* Conversions et nombres aleatoires                                   */
/* ------------------------------------------------------------------ */

int atoi(const char *s)
{
    int value = 0;
    int neg = 0;

    if (s == NULL)
        return 0;

    while (*s == ' ' || *s == '\t' || *s == '\n' || *s == '\r' ||
           *s == '\f' || *s == '\v')
        s++;

    if (*s == '+' || *s == '-') {
        neg = (*s == '-');
        s++;
    }

    while (*s >= '0' && *s <= '9') {
        value = value * 10 + (*s - '0');
        s++;
    }

    return neg ? -value : value;
}

int abs(int v)
{
    return v < 0 ? -v : v;
}

static unsigned int rand_state = 1;

void srand(unsigned int seed)
{
    rand_state = (seed != 0) ? seed : 1;
}

int rand(void)
{
    rand_state = rand_state * 1103515245u + 12345u;
    return (int)((rand_state >> 16) & 0x7FFF);
}
