// Branches avec valeurs negatives (comparaison .l signee) et intrinsics
// llvm.smax/smin/umax/umin.
int main(void) {
    volatile int n = -5;
    volatile unsigned u = 10;
    int a = n;
    unsigned b = u;
    int s = 0;
    while (a < 3) { s += 1; a += 2; }   // 4 iterations -> a = 3
    int mx = a > 7 ? a : 7;             // 7
    int mn = a < 2 ? a : 2;             // 2
    unsigned umx = b > 12u ? b : 12u;   // 12
    unsigned umn = b < 4u ? b : 4u;     // 4
    return s + mx + mn + (int)umx + (int)umn; // 4+7+2+12+4 = 29
}
