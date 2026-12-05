int g[5] = { 1, 2, 3, 4, 5 };
int main(void) {
    int s = 0;
    for (int i = 0; i < 5; ++i)
        s += g[i];
    return s;
}
