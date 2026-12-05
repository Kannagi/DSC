#include "dsc_test.h"

// Masques et petits immediats logiques (eimm 10 bits).
volatile int VX = 0x1234;
volatile int VY = 0x0F0F;

int main(void)
{
    int x = VX;
    int y = VY;
    int a = x & 0xFF;
    int b = x | 1;
    int c = x ^ 3;
    int d = y & -16;
    return a + b + c + d;
}
