/* Regression FPU : allocation va/vt/vs, select float et pression de
 * registres (20 vs + spills). */

volatile float vseed = 1.0f;
volatile int vcond = 1;

__attribute__((noinline)) float barrier(float x) { return x + 1.0f; }

float cross_call(float a, float b)
{
    return a + b + barrier(a) + barrier(b);
}

float choose(void)
{
    float a = vseed;
    float b = vseed + 8.0f;
    return vcond ? a : b;
}

float pressure(void)
{
    float a0 = vseed + 0.0f;
    float a1 = vseed + 1.0f;
    float a2 = vseed + 2.0f;
    float a3 = vseed + 3.0f;
    float a4 = vseed + 4.0f;
    float a5 = vseed + 5.0f;
    float a6 = vseed + 6.0f;
    float a7 = vseed + 7.0f;
    float a8 = vseed + 8.0f;
    float a9 = vseed + 9.0f;
    float a10 = vseed + 10.0f;
    float a11 = vseed + 11.0f;
    float a12 = vseed + 12.0f;
    float a13 = vseed + 13.0f;
    float a14 = vseed + 14.0f;
    float a15 = vseed + 15.0f;
    float a16 = vseed + 16.0f;
    float a17 = vseed + 17.0f;
    float a18 = vseed + 18.0f;
    float a19 = vseed + 19.0f;
    float a20 = vseed + 20.0f;
    float a21 = vseed + 21.0f;
    float a22 = vseed + 22.0f;
    float a23 = vseed + 23.0f;
    float a24 = vseed + 24.0f;
    float a25 = vseed + 25.0f;
    float a26 = vseed + 26.0f;
    float a27 = vseed + 27.0f;
    float a28 = vseed + 28.0f;
    float a29 = vseed + 29.0f;
    float z = barrier(vseed);

    return a0 + a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 +
           a10 + a11 + a12 + a13 + a14 + a15 + a16 + a17 + a18 + a19 +
           a20 + a21 + a22 + a23 + a24 + a25 + a26 + a27 + a28 + a29 + z;
}

int main(void)
{
    int r = 0;

    if (cross_call(2.0f, 3.0f) != 12.0f)
        r |= 1;
    if (choose() != 1.0f)
        r |= 2;
    vcond = 0;
    if (choose() != 9.0f)
        r |= 4;
    if (pressure() != 467.0f)
        r |= 8;

    return r;
}
