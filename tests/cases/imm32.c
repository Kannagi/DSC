/* Regression : immediats add 32 bits (eimm + extension word1).
 * Couvre a la fois l'arithmetique directe (add_big/sub_big) et la fusion
 * du depliage constant dans le deplacement memoire (load_pos/load_neg). */

int big[4096];

__attribute__((noinline)) int add_big(int x) { return x + 1234567; }
__attribute__((noinline)) int sub_big(int x) { return x - 1234567; }

/* +4464 : au-dela des 10 bits, dans la portee du deplacement 25 bits. */
__attribute__((noinline)) int load_pos(int *p) { return p[1116]; }

/* -4464 : meme offset, signe negatif. */
__attribute__((noinline)) int load_neg(int *p) { return p[-1116]; }

int main(void)
{
    volatile int seed = 2000000;
    int x = seed;

    big[0] = 9;
    big[1116] = 7;
    int *mid = big + 1116;

    return add_big(x) + sub_big(x) + load_pos(big) + load_neg(mid);
}
