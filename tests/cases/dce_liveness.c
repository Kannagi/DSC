volatile int sink;

__attribute__((noinline)) int with_dead_values(int x) {
    int a = x + 1;
    int b = x + 2;
    int c = x * 3;
    int d = a + b + c;
    int e = d + 100;   /* mort */
    int f = a * 2;     /* mort */
    sink = d;
    return x;
}

__attribute__((noinline)) int dead_before_return(int x) {
    int a = x + 5;
    int b = x + 6;
    return x;
}

int main(void) {
    return with_dead_values(1) + dead_before_return(2);
}
