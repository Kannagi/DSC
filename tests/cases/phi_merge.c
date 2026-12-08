// Fusion de copies de phi dont le resultat est utilise hors d'un `ret`
// (ici multiplication puis addition) : le phi doit partager le registre
// de la valeur entrante sans casser la copie sur l'arete.
__attribute__((noinline)) int pick(int c, int a, int b) {
    int x;
    if (c)
        x = a + 1;
    else
        x = b * 2;
    return x * 3 + 1;
}

int main(void) {
    int r = 0;
    r += pick(1, 4, 7) == 16;  // x = 5  -> 16
    r += pick(0, 4, 7) == 43;  // x = 14 -> 43
    r += pick(1, 0, 0) == 4;   // x = 1  -> 4
    return r == 3 ? 0 : 1;
}
