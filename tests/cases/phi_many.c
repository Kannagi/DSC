volatile int N = 10;
volatile int V[2] = { 1, 2 };
int main(void) {
    int n = N;
    int a = 0, b = 1, c = 2, d = 3, e = 4, f = 5;
    for (int i = 0; i < n; ++i) {
        int v = V[i & 1];
        a += i * v;
        b += (i + 1) * v;
        c += (i + 2) * v;
        d += (i + 3) * v;
        e += (i + 4) * v;
        f += (i + 5) * v;
    }
    return a + b + c + d + e + f;
}
