__attribute__((noinline)) int sum_pairs(const int *p, int n) {
    int s = 0;
    for (int i = 0; i < n; ++i) {
        s += p[0] + p[1];
        p += 2;
    }
    return s;
}

int main(void) {
    int a[10] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 };
    return sum_pairs(a, 5);
}
