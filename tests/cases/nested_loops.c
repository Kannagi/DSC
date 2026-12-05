int main(void) {
    int s = 0;
    for (int i = 0; i < 5; ++i)
        for (int j = 0; j < 5; ++j)
            s += i * j;
    return s;
}
