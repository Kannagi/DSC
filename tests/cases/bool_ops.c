int main(void) {
    int a = 3, b = 4;
    int x = (a > 0 && b > 0);
    int y = (a > 5 || b > 2);
    int z = !a;
    return x * 100 + y * 10 + z;
}
