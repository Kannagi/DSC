struct FS { float x; int y; float z; };
float fg = 1.5f;

float fadd(float a, float b) { return a + b; }
float fdiv(float a, float b) { return a / b; }
float fneg(float a) { return -a; }
int flt(float a, float b) { return a < b; }
int feq(float a, float b) { return a == b; }
int fne(float a, float b) { return a != b; }
int funo(float a, float b) { return __builtin_isnan(a) || __builtin_isnan(b); }
int ftoi(float x) { return (int)x; }
unsigned ftou(float x) { return (unsigned)x; }
float itof(int x) { return (float)x; }
float mix(int a, float b, int c, float d) { return (float)(a + c) + b + d; }
float getfg(void) { return fg; }
float gets(struct FS *p) { return p->x + p->z; }
float maxf(float a, float b, float c) {
    float m = a;
    if (b > m) m = b;
    if (c > m) m = c;
    return m;
}
float sum(float *p, int n) {
    float s = 0.0f;
    for (int i = 0; i < n; ++i) s += p[i];
    return s;
}

int main(void)
{
    float nan = __builtin_nanf("");
    struct FS s;
    float a[3] = {1.0f, 2.0f, 3.5f};
    int r = 0;

    if (fadd(1.5f, 2.25f) != 3.75f) r |= 1;
    if (fdiv(2.25f, 1.5f) != 1.5f) r |= 2;
    if (fneg(1.5f) != -1.5f) r |= 4;
    if (!flt(1.0f, 2.0f)) r |= 8;
    if (!feq(2.0f, 2.0f) || fne(2.0f, 2.0f)) r |= 16;
    if (flt(nan, 1.0f) || feq(nan, nan) || !fne(nan, 1.0f)) r |= 32;
    if (!funo(nan, 1.0f)) r |= 64;
    if (ftoi(3.9f) != 3 || ftoi(-3.9f) != -3) r |= 128;
    if (ftou(3.9f) != 3u) r |= 256;
    if (itof(-7) != -7.0f) r |= 512;
    if (mix(1, 2.5f, 3, 4.5f) != 11.0f) r |= 1024;
    if (getfg() != 1.5f) r |= 2048;

    s.x = 1.25f; s.y = 4; s.z = 2.5f;
    if (gets(&s) != 3.75f) r |= 4096;
    if (maxf(2.0f, 5.0f, 3.0f) != 5.0f) r |= 8192;
    if (sum(a, 3) != 6.5f) r |= 16384;

    return r;
}
