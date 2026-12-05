// Coalescence retour/arguments et conservation des parametres a travers
// plusieurs appels (valeurs vivantes -> registres callee-saved).
volatile int S;
__attribute__((noinline)) int g(int x) { S = x; return x * 100 + 7; }
__attribute__((noinline)) int h(int x) { int y = g(x); return y + x; }
int f(int a) { int b = h(a); return a + b; }
int main(void) { volatile int v = 3; return f(v); } // (3*100+7)+3 + 3 = 313
