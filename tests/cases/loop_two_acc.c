int main(void) {
    int a = 0, b = 0;
    for (int i = 0; i < 10; ++i) {
        a += i;
        b += i * 2;
    }
    return a + b;
}
