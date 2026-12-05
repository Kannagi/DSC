int main(void) {
    int x = 10;
    int *p = &x;
    *p = 20;
    int y = x;
    *p = 30;
    return x + y;
}
