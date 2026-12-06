__attribute__((noinline)) int center(int *p) {
    return p[0] + p[-1] + p[-3] + p[2];
}

__attribute__((noinline)) int set_sides(int *p) {
    p[-2] = 5;
    p[3] = 7;
    return p[-2] + p[3];
}

int main(void) {
    int a[8] = { 10, 20, 30, 40, 50, 60, 70, 80 };
    int *m = a + 4;
    return center(m) + set_sides(m);
}
