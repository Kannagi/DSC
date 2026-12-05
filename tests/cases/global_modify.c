int g = 1;
int bump(int x) { g += x; return g; }
int main(void) { bump(5); bump(6); return g; }
