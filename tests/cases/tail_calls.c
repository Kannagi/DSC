#include "dsc_test.h"

// Recursion mutuelle terminale : sans tail calls, 100000 frames empilees
// depasseraient largement la pile (0x80000).
volatile int VN = 100000;
volatile int VSINK;

static int even(int n) __attribute__((noinline));
static int odd(int n) __attribute__((noinline));

static int even(int n)
{
    VSINK = n;
    if (n == 0)
        return 1;
    return odd(n - 1);
}

static int odd(int n)
{
    VSINK = n;
    if (n == 0)
        return 0;
    return even(n - 1);
}

int main(void) { return even(VN); }
