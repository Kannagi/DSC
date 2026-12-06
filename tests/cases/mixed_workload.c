#include "dsc_test.h"

struct Node { int key; int value; };
volatile int seed = 3;
int table[8];

__attribute__((noinline)) int fill(struct Node *nodes, int n) {
    int total = 0;
    for (int i = 0; i < n; ++i) {
        nodes[i].key = i + seed;
        nodes[i].value = (i + 1) * (i + 2);
        total += nodes[i].key + nodes[i].value;
    }
    return total;
}

__attribute__((noinline)) int fib(int n) {
    if (n < 2)
        return n;
    return fib(n - 1) + fib(n - 2);
}

__attribute__((noinline)) int classify(int x) {
    switch (x) {
    case 0: return 1;
    case 1: return 2;
    case 2: return 3;
    case 3: return 5;
    default: return 7;
    }
}

int main(void) {
    struct Node nodes[4];
    int total = fill(nodes, 4);
    __dsc_write(1, total);
    __dsc_write(2, nodes[2].key);
    __dsc_write(3, nodes[2].value);

    int f = fib(7);
    __dsc_write(4, f);

    int s = 0;
    for (int i = 0; i < 8; ++i) {
        table[i] = classify(i & 3) + i;
        s += table[i];
    }
    __dsc_write(5, s);

    char c = 'A' + seed;
    short sh = 300 + total;
    __dsc_write(6, c + sh);

    return total + f + s;
}
