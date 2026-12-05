struct P { int x; int y; };
int main(void) {
    struct P p = { 10, 32 };
    return p.x + p.y;
}
