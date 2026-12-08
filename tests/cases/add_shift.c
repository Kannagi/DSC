/* Regression : fusion `lsl` + `add/sub` via le champ imm3 (a + b<<n).
 * Couvre le decalage porte par rB (add commutatif, operandes echanges),
 * par rC, la soustraction, et un shift reutilise qui doit rester vivant. */

__attribute__((noinline)) int add_shl(int a, int b) { return a + (b << 3); }
__attribute__((noinline)) int sub_shl(int a, int b) { return a - (b << 5); }

__attribute__((noinline)) int shl_used_twice(int a, int b)
{
    int s = b << 4;
    return a + s + s;
}

int main(void)
{
    if (add_shl(100, -3) != 76)
        return 1;
    if (sub_shl(100, 3) != 4)
        return 2;
    if (shl_used_twice(5, -2) != -59)
        return 3;
    return 0;
}
