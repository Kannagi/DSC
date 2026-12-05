volatile int N = 3;
int main(void) {
    int n = N;
    int a = 1, b = 2;
    for (int i = 0; i < n; ++i) {
        int t = a;
        a = b;
        b = t;
    }
    return a * 10 + b;
}
