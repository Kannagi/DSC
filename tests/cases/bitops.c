int main(void) {
    int x = 0xF0;
    x = (x << 2) | 3;
    x ^= 0xFF;
    x &= 0x1FF;
    return x;
}
