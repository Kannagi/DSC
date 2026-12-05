int sum(int *p, int n) {
    int s = 0;
    for (int i = 0; i < n; ++i)
        s += p[i];
    return s;
}
int main(void) {
    int a[5] = { 2, 4, 6, 8, 10 };
    return sum(a, 5);
}
