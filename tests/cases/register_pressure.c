volatile int vals[12] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12 };
int main(void) {
    int a = vals[0], b = vals[1], c = vals[2], d = vals[3];
    int e = vals[4], f = vals[5], g = vals[6], h = vals[7];
    int i = vals[8], j = vals[9], k = vals[10], l = vals[11];
    return a + b + c + d + e + f + g + h + i + j + k + l;
}
