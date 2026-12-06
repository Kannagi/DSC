struct S { int a, b, c, d; };

__attribute__((noinline)) int load_fields(int *p) {
    return p[3] + p[7];
}

__attribute__((noinline)) int store_then_load(int *p) {
    p[2] = 40;
    p[8] = 2;
    return p[2] + p[8];
}

__attribute__((noinline)) int struct_fields(struct S *s) {
    s->b = 20;
    s->d = 22;
    return s->a + s->b + s->c + s->d;
}

int main(void) {
    int a[10];
    for (int i = 0; i < 10; ++i)
        a[i] = i + 1;
    struct S s = { 1, 2, 3, 4 };
    return load_fields(a) + store_then_load(a) + struct_fields(&s);
}
