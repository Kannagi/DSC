volatile int g1;
volatile int g2;

__attribute__((noinline)) int work(void) {
    g1 = 10;
    int a = g1 + 1;
    int b = g1 + 2;
    g2 = a + b;
    g1 = g2 + g1;
    return g1 + g2 + a + b;
}

int main(void) { return work(); }
