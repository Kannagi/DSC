// Copie parallele de phi float avec cycle : a et b s'echangent puis b
// recoit la somme. Valide le staging par registre reserve (v48) et
// l'absence de slots temporaires de phi dans le banc FPU.
volatile float fseed = 1.0f;

int main(void) {
    float a = fseed;
    float b = fseed + 1.0f;
    for (int i = 0; i < 4; ++i) {
        float t = a;
        a = b;
        b = t + b;
    }
    return (a == 8.0f && b == 13.0f) ? 0 : 1;
}
