# DSC — compilateur C vers AX

DSC compile du C (et un peu de C++) vers l'ISA de la machine virtuelle **AX**
(`AXCPU/AX_VM`) et produit une **ROM brute** directement exécutable.

La chaîne est volontairement simple :

```
source.c
  └─ clang --target=i386-unknown-elf -O2 -emit-llvm
       └─ IR LLVM optimisé (.bc)
            └─ backend maison (llvm-c)  →  programme AX
                 └─ assembleur/linker intégré  →  ROM binaire
```

Le backend consomme l'IR LLVM **déjà optimisé** : on bénéficie donc des
optimisations de clang/LLVM (inlining, repliement de boucles, propagation de
constantes, etc.) sans écrire de `TargetMachine` LLVM complet.

## Prérequis

- `clang` / `clang++` (testé avec LLVM 14)
- `llvm-link`, `llvm-dis`, `opt` (paquet `llvm-14`)
- `libLLVM-14.so` et les en-têtes C de LLVM (vendorisés dans
  `third_party/llvm/include`)
- `g++` pour construire le compilateur et l'exécuteur de test

## Construction

```sh
./build.sh              # produit bin/dsc
./tools/build_runner.sh # produit bin/ax_runner (exécuteur de ROM pour les tests)
```

`build.sh` peut aussi être lancé via `rmake.sh` ou les scripts `.vscode/`.

## Utilisation

```sh
./bin/dsc programme.c -o programme.bin
./bin/ax_runner -rom programme.bin
```

Options principales :

| option | description |
| --- | --- |
| `-O0` .. `-O3` | niveau d'optimisation LLVM (défaut `-O2`) |
| `-o FILE` | ROM de sortie |
| `--keep` | conserve les fichiers temporaires |
| `--keep-ir` | écrit l'IR LLVM optimisé à côté de la sortie |
| `--emit-asm FILE` | écrit un listing assembleur AX du programme |
| `--stack-top=ADDR` | sommet de pile (défaut `0x80080000`) |
| `--clang=PATH` | compilateur clang à utiliser |
| `-v` | affiche les commandes exécutées |
| `-h`, `--help` | aide |

> Si `-O2`/`-O3` fait apparaître des entiers de plus de 32 bits (certaines
> transformations de LLVM créent des types `i33`), DSC le signale et recompile
> automatiquement en `-O1`, qui reste optimisé.

## Disposition mémoire

| plage | usage |
| --- | --- |
| `0x0000..0x00FF` | ancienne zone de test (retour de `main` en `0`) |
| `0x0100..` | code |
| après le code | données globales (offsets physiques) |
| `SP` initial | `0x80080000` (WRAM) |
| `0x400F0000` | **console de test** (IO, sortie `printf` de la VM) |

Les données (pile, globales) sont adressées dans la WRAM, préfixées par
`0x80000000` ; la VM retire ce préfixe pour accéder à la mémoire hôte. La
valeur retournée par `main` est écrite à l'adresse `0` (case `[00]`).
Les tests écrivent leurs résultats via `__dsc_write(slot, valeur)` (voir
`include/dsc_test.h`) : chaque écriture va sur la console `0x400F0000` et la
VM l'affiche sous la forme `slot valeur`. `__dsc_read(slot)` lit toujours
l'ancienne zone `0x0000..0x00FF`.

## Convention d'appel

| registre | alias | rôle |
| --- | --- | --- |
| `r0` | — | caller-saved, pool d'allocation |
| `r1..r11` | `s0..s10` | callee-saved, pool d'allocation |
| `r12..r19` | `a0..a7` | arguments ; retour en `a0` |
| `r20..r28` | `t0..t8` | caller-saved / temporaires internes |
| `r29` | `lr` | link register logiciel |
| `r30` | `fp` | caller-saved, pool d'allocation (pas de frame pointer) |
| `r31` | `sp` | stack pointer |
| `r63` | `zero` | zéro câblé par la VM |

`r28` était prévu comme `tr` (thread register) mais n'a pas d'usage dans la VM
actuelle : il est réutilisé en `t8`.

Prologue (frame pointer non utilisé, accès `SP`-relatifs) :

```asm
SP -= frameSize
[SP]       = LR          ; seulement si la fonction effectue des appels
[SP+4+4i]  = si          ; callee-saved réellement utilisés
```

Épilogue : restauration des `sX`, de `LR` (si nécessaire), `SP += frameSize`,
puis `jump LR`. Une fonction feuille sans registre callee-saved et sans slot
n'a aucun prologue.

Les listings utilisent les alias (`a0`, `s0`, `t0`, `sp`, etc.) ; les noms
numériques `rN` restent acceptés par l'encodeur interne. Les copies de
registre sont affichées avec les pseudo-instructions `smove` (copie signée
32 bits, encodée comme `adds rA, rB, zero`) et `move` (copie brute, encodée
comme `or rA, rB, zero`) ; `asm_ax.py` accepte les deux.

## Tests

```sh
./tests/run_tests.sh
```

Chaque cas `tests/cases/NAME.c` est associé à `tests/cases/NAME.expected` :

- première ligne : valeur de retour attendue ;
- lignes suivantes `<slot> <valeur>` : cases mémoire attendues.

Exemple :

```
0
1 123
2 130
```

La suite couvre : retour simple, appels, boucles, `if`, récursion, tableaux
globaux, pointeurs, `switch`, opérations binaires, `char`/`short`, structures,
division/modulo, comparaisons signées et écriture mémoire. Elle inclut aussi
des cas dédiés aux optimisations du backend : accès à offset constant
(fusion `add` + load/store, offsets négatifs), CSE des adresses de globales,
élimination de code mort, structures imbriquées, parcours de pointeurs et une
charge mixte combinant appels, récursion, `switch`, globales et console.

Les options supplémentaires sont transmises à `dsc`. La même suite est
notamment vérifiée sans optimisations LLVM, ce qui exerce les `alloca`, les
GEP et les valeurs vivantes à travers les boucles :

```sh
./tests/run_tests.sh -O0
```

### Listings assembleur

Le dossier `asm_tests/` contient le listing assembleur AX de **chaque cas de
test** (`NAME.c` → `asm_tests/NAME.asm`). Pour le régénérer après une
modification du backend :

```sh
./tests/gen_asm.sh
```

Un listing peut aussi être produit à la demande :

```sh
./bin/dsc programme.c -o programme.bin --emit-asm programme.asm
```

Dans les listings, le suffixe de taille (`.b/.w/.l/.q`) n'est affiché que pour
les instructions qui portent réellement une largeur dans l'ISA : les accès
mémoire (`ldu`, `st`) et `add/sub/adds/subs` (dont `add` immédiat). Les autres
opcodes (`and`, `or`, `xor`, décalages, comparaisons, `cmove`, `mulu`, `div`,
`divu`, etc.) sont écrits sans suffixe ; l'assembleur applique alors `.l` par
défaut.

## Optimisations du backend

Le driver relance `opt` après `llvm-link` pour profiter de l'inlining et du
DCE inter-fichiers, puis deux passes améliorent le code produit après
l'abaissement LLVM :

- **allocation de registres** par intervalles de vie (linear scan) :
  - valeurs vivantes à travers un appel → `s0..s10` (callee-saved), sauvegardés
    uniquement s'ils sont réellement utilisés ;
  - valeurs locales à un bloc → `t6..t8`, `r0` et `fp` (caller-saved),
    sans sauvegarde ;
  - les copies de `phi` forment une copie parallèle en registres, sans
    staging mémoire ; les cycles sont cassés par un temporaire réservé ;
  - coalescence du retour : une valeur (ou un phi) utilisée uniquement par
    `ret` est affectée directement à `a0` ; son producteur est calculé dans
    `a0` quand il n'a qu'un seul usage, ce qui supprime les copies
    `adds t7, t6, 0` / `adds a0, t7, 0` ;
  - coalescence des arguments : un temporaire utilisé une seule fois comme
    argument est calculé directement dans `a0..a7` (`add a0, s0, -1` au lieu
    de `add t6, ...` puis `adds a0, t6, 0`) ;
  - un paramètre vivant à travers un appel est bien alloué dans `s0..s10`
    (son intervalle commence avant la première instruction) ;
  - le banc FPU a sa propre allocation : `vt0..vt19` (`v8..v27`,
    caller-saved) pour les valeurs locales, `vs0..vs19` (`v28..v47`,
    callee-saved) pour les valeurs vivant à travers un appel ; les `vs`
    utilisés sont sauvegardés/restaurés en 4 octets dans la frame ;
  - les valeurs float ne prennent un slot de pile qu'en cas de pression de
    registres ou de variable dont l'adresse est prise ;
- **frame minimale** : seules les valeurs non allouées, le stockage des
  `alloca`, les sauvegardes `vs` et les temporaires de `phi` (si nécessaire)
  occupent la pile ;
- **immediats ALU** : `add/sub/and/or/xor` avec une petite constante devient
  `add.l d, src, imm` (ou `and d, src, imm`) au lieu de matérialiser la
  constante dans un registre ;
- **min/max** : `llvm.smax/smin/umax/umin` sont rabaissés en comparaison
  (`slts`/`sltu`) + `cmove`, avec l'ordre des opérandes correct pour les
  variantes signées et non signées ;
- **tail calls** : un appel marqué `tail` dont le retour est direct devient un
  `jump` après restauration de la frame ; une fonction qui n'a que des tail
  calls ne sauvegarde ni `LR` ni frame (récursion terminale en boucle) ; à
  `-O0`, les pointeurs passés via un spill sont reconnus sûrs s'ils ne peuvent
  pas pointer vers la frame courante, ce qui étend la reconnaissance des tail
  calls ;
- **branches** : une seule branche conditionnelle par `br`, directement sur
  les registres de la comparaison (`blt rC, rB, arete_false`, etc.) sans
  passer par `se`/`setfr` ; en tête du bloc d'entrée, un paramètre est testé
  directement dans son registre d'argument `a0..a7` (pas via la copie `smove`) ; un `icmp` utilisé uniquement par des `br` n'est
  pas matérialisé dans un registre ; les 10 prédicats `icmp` sont mappés, les labels
  vides sont threadés et les branches vers l'instruction suivante supprimées ;
- **frame pointer omis** : les slots sont adressés via `SP`, plus de
  sauvegarde/restauration de `FP`, et prologue supprimé pour les feuilles ;
- **peephole** : propagation de copies, forwarding `store` → `load` sur les
  cases de frame, élimination des adresses/constantes recalculées, suppression
  des moves morts, des stores de staging morts, des calculs d'adresse morts et
  des `bra` vers l'instruction suivante ; simplifications algébriques
  (`x+0`, `x|0`, `x^0`, `x*1`, `and x,0`, `x^x`, décalage par 0) ;
- **déplacement mémoire** : les accès aux slots de frame utilisent directement
  `ldu rA, disp[sp]` / `st rB, disp[sp]` au lieu de calculer l'adresse.

Les listings `asm_tests/` sont générés après ces passes et reflètent donc le
code réellement émis.

## Limites actuelles

- `float` 32 bits supporté (arithmétique, comparaisons, conversions) ;
  `double` non supporté. Le banc FPU suit l'ABI `va0..va7` / `vt0..vt19` /
  `vs0..vs19` ; `v61`/`v62` sont réservés à la VM (accumulateur FMA).
- Pas de libc complète, pas de varargs, au plus 8 arguments entiers
  (`a0..a7`) et 8 arguments float (`v0..v7`) par appel.
- Les opérations sur des entiers de plus de 32 bits ne sont pas supportées
  (repli automatique en `-O1`).
- Structures passées/retournées par valeur non supportées.
- Pas d'allocation dynamique (`malloc`), pas de gestion des exceptions C++.

## Correctifs VM nécessaires

Le backend suppose quelques corrections dans `AXCPU/AX_VM` :

1. `execute.cpp` : base mémoire (`ax_set_memory` / `mem_ptr`) pour que les
   loads/stores utilisent des offsets et non des adresses hôte brutes.
2. `execute.cpp` : `ld`/`ldu` remettent le registre à zéro avant lecture et
   étendent correctement la valeur (les registres font 64 bits).
3. `execute.cpp` : les loads/stores ajoutent le déplacement signé 25 bits
   (`immbr2`, encodé dans `word1`) à l'adresse ; le slot 2 reste un NOP.
4. `core_exe.cpp` : `r47`/`r46` sont sign-étendus sur 64 bits pour que les
   immediats `eimm` négatifs (`add.l d, src, -1`) soient corrects.
5. `core_exe.cpp` : renseigne `axo1.imm` / `axo2.imm` pour `movei` et les
   immédiats `eimm`.
6. `init.cpp` / `AX.h` : appel et déclaration de `ax_set_memory`.
7. `execute.cpp` : les branches conditionnelles comparent leurs deux
   registres (`rC`, `rB`) dans la largeur de `axc.size` (`.l` = 32 bits
   signé/non signé), sans lire les flags ; les anciens tests de flags sont
   retirés. Les comparaisons `se/sen/slts/sltu` ne touchent plus aux flags.
8. `execute.cpp` : `ld`/`ldu` calculent l'adresse avant de remettre `rA` à
   zéro, pour accepter `ldu rX, 0[rX]` (base == destination).

## Structure du dépôt

```
include/dsc.h          types Op/Insn/Program, constantes ABI et mémoire
include/dsc_test.h     prototypes __dsc_write / __dsc_read
src/asm.cpp            encodeur AX, assembleur et linker de ROM
src/backend.cpp        abaissement LLVM IR → AX
src/main.cpp           driver clang / llvm-link / écriture de la ROM
tools/ax_runner.cpp    exécuteur de ROM pour les tests
tools/build_runner.sh  construction de bin/ax_runner
tests/run_tests.sh     suite de tests
tests/gen_asm.sh       régénère asm_tests/
tests/cases/           cas de test + résultats attendus
asm_tests/             listing assembleur AX de chaque cas de test
third_party/llvm/      en-têtes C de LLVM (vendorisés)
```
