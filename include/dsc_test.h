#ifndef DSC_TEST_H
#define DSC_TEST_H

// Console de test exposee par la VM AX : chaque appel a __dsc_write ecrit un
// mot de 32 bits a CONSOLE_BASE + slot*4 (0x400F0000) et la VM l'affiche sous
// la forme "slot valeur". Slot 0..16383 (64 Kio). __dsc_read lit l'ancienne
// zone 0x0000..0x00FF.

#ifdef __cplusplus
extern "C" {
#endif

void __dsc_write(int slot, int value);
int __dsc_read(int slot);

#ifdef __cplusplus
}
#endif

#endif
