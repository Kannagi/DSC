// Recursion terminale passant un pointeur vers une variable de main.
// A -O0, le pointeur est spille/recharge depuis un alloca avant l'appel :
// le backend doit quand meme reconnaitre le tail call (et donc ne pas
// sauvegarder LR).
static int sum_ptr(int *p, int n) __attribute__((noinline));

static int sum_ptr(int *p, int n)
{
    if (n == 0)
        return *p;
    return sum_ptr(p, n - 1);
}

int main(void)
{
    int x = 7;
    return sum_ptr(&x, 3);
}
