#ifndef DSC_TEST_H
#define DSC_TEST_H

// Zone de test reservee par la ROM AX : 64 mots de 32 bits a l'adresse 0.
// L'adresse 0 recoit aussi la valeur retournee par main().

#ifdef __cplusplus
extern "C" {
#endif

void __dsc_write(int slot, int value);
int __dsc_read(int slot);

#ifdef __cplusplus
}
#endif

#endif
