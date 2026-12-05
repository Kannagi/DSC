int main(void) {
    int a = 20, b = 22;
    int *p = &a, *q = &b;
    int t = *p;
    *p = *q;
    *q = t;
    return a + b;
}
