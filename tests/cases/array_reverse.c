int main(void) {
    int a[6] = { 1, 2, 3, 4, 5, 6 };
    for (int i = 0; i < 3; ++i) {
        int t = a[i];
        a[i] = a[5 - i];
        a[5 - i] = t;
    }
    int s = 0;
    for (int i = 0; i < 6; ++i)
        s = s * 10 + a[i];
    return s;
}
