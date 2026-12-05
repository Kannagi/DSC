int f(int x) { return x + 1; }
int main(void) {
    int a = 10;
    int b = f(a);
    int c = f(b);
    return a + b + c;
}
