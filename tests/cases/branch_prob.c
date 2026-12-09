/* Regression : metadonnees `branch_weights` (__builtin_expect).
 * Le layout doit placer l'arete probable en fallthrough sans changer le
 * resultat. Les branches restent visibles a -O1/-O2 a cause de l'appel
 * noinline et du volatile. */

volatile int branch_sink;

__attribute__((noinline)) int rare_path(int x)
{
    branch_sink = x;
    return 7;
}

int main(void)
{
    int sum = 0;
    for (int i = 0; i < 10; ++i)
    {
        if (__builtin_expect(i == 5, 0))
            sum += rare_path(i);
        else
            sum += i;
    }
    /* 0+1+2+3+4+7+6+7+8+9 = 47 */
    return sum;
}
