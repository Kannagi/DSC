# Comparaison RISC-V

Ce dossier compile du code C en assembleur RISC-V (rv32) pour comparer
avec les listings AX generes par DSC.

## Build

```sh
./riscv-asm/build-riscv.sh
```

Par defaut le script utilise `riscv64-unknown-elf-gcc` en `rv32i/ilp32`,
et produit `-O0` et `-O1`. Il ne fait **aucun link** : uniquement des `.s`.

Options utiles :

```sh
CC=clang ./riscv-asm/build-riscv.sh
OPTS="-O2" ./riscv-asm/build-riscv.sh
MARCH=rv32im MABI=ilp32 ./riscv-asm/build-riscv.sh
OUT=/tmp/rv ./riscv-asm/build-riscv.sh
```

## Sorties

- `out/microui_int_rv32_O0.s`, `out/microui_int_rv32_O1.s`
- `out/compare_rv32_O0.s`, `out/compare_rv32_O1.s`
- `out/compare_ax_O0.asm`, `out/compare_ax_O1.asm` (si `bin/dsc` existe)
- `out/src/microui_int/` : copie patchee de microui

Le microui du depot n'est pas modifie. La copie dans `out/src/` passe
`MU_REAL` en `int`, `MU_REAL_FMT`/`MU_SLIDER_FMT` en `%d`, et remplace
`strtod` par `atoi`. Cela evite tout code flottant et se rapproche du
mode entier de DSC.

`compare.c` contient des fonctions entieres representatives : champs de
struct, index dynamique, tableau, recursion, copie de tableau, checksum.

## Comparer avec AX

Le script genere aussi `compare_ax_O*.asm` si `bin/dsc` existe. Sinon :

```sh
./build.sh
./bin/dsc -O1 riscv-asm/compare.c -o /tmp/compare.bin \
    --emit-asm riscv-asm/out/compare_ax_O1.asm
```

`compare.c` contient un `main` minimal et des fonctions `noinline`, donc
les memes fonctions restent visibles dans les deux listings.
