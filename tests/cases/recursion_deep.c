int sumto(int n) {
    if (n == 0)
        return 0;
    return n + sumto(n - 1);
}
int main(void) { return sumto(20); }
