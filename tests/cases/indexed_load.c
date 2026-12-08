/* Adressage indexe : un GEP avec un index dynamique et des offsets
 * constants est replie en (index << shift) + base, puis le load utilise
 * le deplacement pour les champs constants. Couvre aussi les index
 * negatifs charges depuis la memoire (zero-etendus par ldu.l). */

typedef struct { int x, y, w, h; } Rect;

Rect rects[16];
int gidx = -2;
int gidx2 = 3;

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

__attribute__((noinline)) int load_rect_y(void)
{
    return rects[gidx2].y;
}

int main(void)
{
    for (int i = 0; i < 16; ++i) {
        rects[i].x = i;
        rects[i].y = i + 1;
        rects[i].w = i + 2;
        rects[i].h = i + 3;
    }
    int a[8] = { 10, 20, 30, 40, 50, 60, 70, 80 };
    return sum_rect(3) + field_y(4) + arr_sum(a + 2, 1, 3) +
           load_idx(a + 4) + load_rect_y();
}
