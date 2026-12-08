/* Fonctions entieres pour comparer la sortie AX et RISC-V.
 * Le fichier ne contient pas de main : on compile seulement en .s. */

typedef struct { int x, y, w, h; } Rect;

Rect rects[16];
int gidx = -2;

__attribute__((noinline)) int sum_rect(int i)
{
    Rect r = rects[i];
    return r.x + r.y + r.w + r.h;
}

__attribute__((noinline)) int field_y(int i)
{
    return rects[i].y;
}

__attribute__((noinline)) int arr_sum(int *p, int i, int j)
{
    return p[i] + p[j] + p[i + 1];
}

__attribute__((noinline)) int load_idx(int *p)
{
    return p[gidx];
}

__attribute__((noinline)) int fib(int n)
{
    if (n < 2)
        return n;
    return fib(n - 1) + fib(n - 2);
}

__attribute__((noinline)) void copy_ints(int *dst, const int *src, int n)
{
    for (int i = 0; i < n; ++i)
        dst[i] = src[i];
}

__attribute__((noinline)) int checksum(const unsigned char *p, int n)
{
    int s = 0;
    for (int i = 0; i < n; ++i)
        s = (s << 5) - s + p[i];
    return s;
}

int main(void)
{
    int a[8] = { 1, 2, 3, 4, 5, 6, 7, 8 };
    int b[8];
    copy_ints(b, a, 8);
    return sum_rect(2) + field_y(3) + arr_sum(a, 1, 3) +
           load_idx(a + 4) + fib(6) + checksum((const unsigned char *)a, 8) +
           b[0];
}
