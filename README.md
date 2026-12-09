# DSC — compilateur C vers AX

DSC compile du C (et un sous-ensemble de C++) vers l'ISA de la machine
virtuelle **AX** (`AXCPU/AX_VM`) et produit une **ROM brute** directement
exécutable.

La chaîne est volontairement simple :

```
source.c
  └─ clang --target=i386-unknown-elf [-O0..-O3] -emit-llvm
       └─ IR LLVM (.bc), éventuellement lié avec llvm-link pour plusieurs
          fichiers source
            └─ opt <niveau> -internalize -globaldce
                 -internalize-public-api-list=main
                 └─ backend maison (llvm-c) : IR LLVM → IR AX
                      └─ peephole / liveness / layout de CFG
                           └─ encodeur + linker intégrés → ROM binaire
```

Le backend consomme l'IR LLVM **déjà optimisé** : on bénéficie donc des
optimisations de clang/LLVM (inlining, propagation de constantes, repliement
de boucles, etc.) sans écrire de `TargetMachine` LLVM complet. Le niveau
d'optimisation LLVM est celui demandé à DSC (`-O2` par défaut) ; les passes
propres à DSC s'appliquent ensuite.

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
Le binaire `ax_runner` dépend de `AX_VM/` (lien vers `AXCPU/AX_VM` dans ce
dépôt) et de ses sources `execute.cpp`, `core_exe.cpp`, `init.cpp` et
`io_memory.cpp`.

## Utilisation

```sh
./bin/dsc programme.c -o programme.bin
./bin/dsc a.c b.c -o programme.bin          # plusieurs sources, liées
./bin/ax_runner -rom programme.bin
```

Options principales :

| option | description |
| --- | --- |
| `-O0` .. `-O3` | niveau d'optimisation LLVM (défaut `-O2`) |
| `-o FILE` | ROM de sortie (défaut : `source.bin`) |
| `--keep` | conserve les fichiers temporaires |
| `--keep-ir` | écrit l'IR LLVM optimisé (`sortie.ll`) à côté de la sortie |
| `--emit-asm FILE` | écrit un listing assembleur AX |
| `--stack-top=ADDR` | sommet de pile (défaut `0x80080000`, physique ou virtuel) |
| `--stdlib` | lie `stdlib/stdlib.c` et `stdlib/string.c` (mini libc, voir plus bas) |
| `--no-runtime` | n'émet pas `_start` / `__dsc_write` / `__dsc_read` (le programme doit fournir `_start`) |
| `--clang=PATH` | compilateur clang à utiliser |
| `-v` | affiche les commandes exécutées |
| `-h`, `--help` | aide |

> Si `-O2`/`-O3` produit des types entiers non standards (par exemple `i33`)
> que l'abaissement ne gère pas, DSC le signale et retente automatiquement en
> `-O1`, qui reste optimisé.

## Disposition mémoire

| plage | usage |
| --- | --- |
| `0x0000..0x00FF` | zone de test réservée (retour de `main` à l'adresse `0`, `__dsc_read`) |
| `0x0100..` | code (`_start` en premier) |
| après le code | données globales (offsets physiques dans la ROM) |
| `0x80000000..` | mémoire virtuelle AX (WRAM) : globales et pile |
| `SP` initial | `0x80080000` (la pile descend vers les données) |
| `0x80100000..` | tas de la mini libc (`--stdlib`, nécessite `-memory 8` pour `ax_runner`) |
| `0x400F0000` | **console de test** (IO, sortie de la VM) |

Les données (pile, globales) sont adressées dans la WRAM, préfixées par
`0x80000000` ; la VM retire ce préfixe pour accéder à la mémoire hôte. La
valeur retournée par `main` est écrite à l'adresse `0` (case `[00]`).
Les tests écrivent leurs résultats via `__dsc_write(slot, valeur)` (voir
`include/dsc_test.h`) : chaque écriture va sur la console `0x400F0000` et la
VM l'affiche sous la forme `slot valeur`. `__dsc_read(slot)` lit l'ancienne
zone `0x0000..0x00FF`.

## Convention d'appel

| registre | alias | rôle |
| --- | --- | --- |
| `r0` | — | caller-saved, pool d'allocation |
| `r1..r11` | `s0..s10` | callee-saved, pool d'allocation |
| `r12..r19` | `a0..a7` | arguments entiers ; retour en `a0` |
| `r20..r25` | `t0..t5` | temporaires internes réservés (constantes, adresses, asm) |
| `r26..r28` | `t6..t8` | caller-saved, pool d'allocation |
| `r29` | `lr` | link register logiciel |
| `r30` | `fp` | caller-saved, pool d'allocation (pas de frame pointer) |
| `r31` | `sp` | stack pointer |
| `r63` | `zero` | zéro câblé par la VM |

Banc FPU (float 32 bits) :

| registres | alias | rôle |
| --- | --- | --- |
| `v0..v7` | `va0..va7` | arguments / retour float (`v0`) |
| `v8..v27` | `vt0..vt19` | caller-saved |
| `v28..v47` | `vs0..vs19` | callee-saved |
| `v48..v60` | — | réservés |
| `v61..v62` | — | réservés VM (accumulateur FMA) |
| `v63` | `vzero` | zéro flottant |

Le pool caller-saved réellement alloué pour les entiers est
`{t6, t7, t8, r0, fp}`. `fp` est initialisé à `sp` par `_start` mais n'est
**pas** un frame pointer : tous les slots sont adressés relativement à `SP`.

Prologue (frame pointer non utilisé) :

```asm
SP -= frameSize
[SP]       = LR          ; seulement si la fonction effectue des appels
[SP+base+8i] = si        ; callee-saved réellement utilisés, en .q (8 octets)
[...]      = vsi         ; callee-saved FPU, en .l (4 octets)
```

`base` vaut 8 si `LR` est sauvegardé, 0 sinon. La taille de frame est alignée
sur 8 octets. Épilogue : restauration des `vs`, des `sX`, de `LR` si
nécessaire, `SP += frameSize`, puis `jump LR`.

Une fonction sans frame (aucun slot/alloca) et sans registre callee-saved n'a
aucun prologue. Une fonction qui n'a que des tail calls ne sauvegarde pas
`LR` ; le frame éventuel ne sert alors qu'à ses slots locaux.

Les listings utilisent les alias (`a0`, `s0`, `t0`, `sp`, etc.). Les copies
de registre sont affichées avec les pseudo-instructions `smove` (copie
signée 32 bits, encodée comme `adds rA, rB, zero`) et `move` (copie brute,
affichée pour `add`/`or` avec `zero` comme second opérande).

## Tests

```sh
./tests/run_tests.sh
./tests/run_tests.sh -O0
./tests/run_tests.sh -O1
./tests/run_tests.sh -O2
```

Chaque cas `tests/cases/NAME.c` est associé à `tests/cases/NAME.expected` :

- première ligne : valeur de retour attendue dans `a0` ;
- lignes suivantes `<slot> <valeur>` : sorties console attendues
  (`__dsc_write`).

La suite couvre notamment : retour simple, appels, boucles, `if`, récursion,
tableaux globaux, pointeurs, `switch`, opérations binaires, `char`/`short`,
structures en mémoire, division/modulo, comparaisons signées, écriture
mémoire, float, ainsi que des cas dédiés aux optimisations du backend
(liveness/DCE, accès indexés, fusion d'offsets, copies de phi, layout,
`__builtin_expect`).

### Listings assembleur

Le dossier `asm_tests/` contient le listing assembleur AX de chaque cas de
test (`NAME.c` → `asm_tests/NAME.asm`). Pour le régénérer après une
modification du backend :

```sh
./tests/gen_asm.sh
```

Un listing peut aussi être produit à la demande :

```sh
./bin/dsc programme.c -o programme.bin --emit-asm programme.asm
```

Les listings de référence de `asm/microui/` et `riscv-asm/out/` servent aux
comparaisons de taille de code ; `riscv-asm/build-riscv.sh` compile les mêmes
sources en assembleur RISC-V.

Dans les listings, le suffixe de taille (`.b/.w/.l/.q`) n'est affiché que pour
les instructions qui portent réellement une largeur dans l'ISA : les accès
mémoire (`ldu`, `st`) et `add/sub/adds/subs` (dont `add` immédiat). Les autres
opcodes (`and`, `or`, `xor`, décalages, comparaisons, `cmove`, `mulu`, `div`,
`divu`, etc.) sont écrits sans suffixe ; la largeur par défaut est `.l`.

## Optimisations du backend

Après l'abaissement LLVM, DSC applique plusieurs familles de passes.

### Allocation de registres et frame

- allocation par intervalles de vie (linear scan) :
  - valeurs vivantes à travers un appel → `s0..s10` (callee-saved),
    sauvegardés uniquement s'ils sont réellement utilisés ;
  - valeurs ne traversant pas d'appel → `t6..t8`, `r0` et `fp`
    (caller-saved), sans sauvegarde ;
- copies de `phi` en copie parallèle de registres, sans staging mémoire ; les
  cycles sont cassés par un temporaire réservé ;
- coalescence du retour : une valeur (ou un phi) utilisée uniquement par
  `ret` est affectée directement à `a0` ; son producteur est calculé dans
  `a0` quand il n'a qu'un seul usage ;
- coalescence des arguments : un temporaire utilisé une seule fois comme
  argument est calculé directement dans `a0..a7` ;
- un paramètre vivant à travers un appel est alloué dans `s0..s10` ;
- le banc FPU a sa propre allocation (`vt0..vt19` caller, `vs0..vs19`
  callee) ; les `vs` utilisés sont sauvegardés/restaurés en 4 octets ;
- les valeurs float ne prennent un slot de pile qu'en cas de pression de
  registres ou de variable dont l'adresse est prise ;
- frame minimale SP-relative : seules les valeurs non allouées, les `alloca`,
  les sauvegardes `vs` et les slots de spill occupent la pile ;
- frame pointer omis : plus de sauvegarde/restauration de `FP`, prologue
  supprimé pour les fonctions sans frame.

### Instructions et adressage

- **immediats ALU** : `add/sub/and/or/xor` avec une petite constante devient
  `add.l d, src, imm` (ou `and d, src, imm`) au lieu de matérialiser la
  constante dans un registre ; `add`/`sub` couvrent jusqu'à 32 bits via la
  forme `eimm` + extension dans `word1` ;
- **adressage indexé** : `base + index << imm3 + déplacement` pour les accès
  tableaux/pointeurs ; les déplacements constants sont repliés dans
  `ldu/st` (`ldu.l a0, C[base]`) ;
- **fusion `lsl` + add/sub** : `a + (b << n)` devient `add d, a, b<<n` grâce
  au champ `imm3` ;
- **Li32Sym** : une adresse de globale est matérialisée en une seule
  instruction (`adds dst, zero, imm32`) par le linker ;
- **min/max** : `llvm.smax/smin/umax/umin` sont abaissés en comparaison
  (`slts`/`sltu`) + `cmove`, avec l'ordre des opérandes correct ;
- **branches** : une seule branche conditionnelle par `br`, directement sur
  les registres de la comparaison (`blt rC, rB, arête_false`, etc.) sans
  `se`/`setfr` ; un `icmp` utilisé uniquement par des `br` n'est pas
  matérialisé ; les 10 prédicats `icmp` sont mappés ;
- **tail calls** : un appel `tail` avec retour direct devient un `jump` après
  restauration de la frame ; une fonction qui n'a que des tail calls ne
  sauvegarde ni `LR` ni frame (récursion terminale en boucle) ; à `-O0`, les
  pointeurs passés via un spill sont reconnus sûrs s'ils ne peuvent pas
  pointer vers la frame courante ;
- **switch** : abaissé en chaîne de comparaisons et branches (pas encore de
  table de saut).

### Peephole, liveness et layout

- **peephole** : propagation de copies, forwarding `store` → `load` sur les
  cases de frame, CSE des adresses/constantes, suppression des moves morts,
  des calculs d'adresse morts, des stores de spill morts et des `bra` vers
  l'instruction suivante ; simplifications algébriques (`x+0`, `x|0`, `x^0`,
  `x*1`, `and x,0`, `x^x`, décalage par 0) et réductions MDU (`x*0`, `x*1`,
  `x/1`) ;
- **liveness CFG** : live-in/live-out par bloc, DCE inter-blocs, DSE des
  slots de spill entiers et float, suppression des blocs inaccessibles ;
- **layout de CFG par fonction** : les arêtes de fallthrough forment des
  chaînes, ordonnées pour que les `bra` forward tombent sur leur cible ; les
  `bra` vers le bloc physiquement suivant sont supprimés ;
- **fusion de trampolines** : un bloc `label: bra C` sans chute entrante est
  supprimé et ses prédécesseurs sont retargetés vers `C` ; seules les boucles
  volontaires `L: bra L` et les étiquettes de fonction sont conservées ;
- **tail merging / cross-jumping** : les suffixes communs de longueur >= 3
  entre blocs d'une même fonction sont émis une seule fois dans un bloc
  partagé, avec vérification du gain strict ;
- **layout guidé par les probabilités** : lecture des métadonnées LLVM
  `!prof !{!"branch_weights", …}` (issues de `__builtin_expect` ou d'un
  profil). L'arête la plus probable devient le fallthrough (inversion de la
  condition si nécessaire) et les chaînes chaudes sont placées avant les
  froides. Sans métadonnées, le layout historique est conservé.

## Mini libc (`--stdlib`)

`--stdlib` ajoute `stdlib/stdlib.c` et `stdlib/string.c` :

- `malloc`, `calloc`, `free` sur un tas fixe à `0x80100000` (7 Mo) ;
  `ax_runner` doit alors être lancé avec `-memory 8` ;
- `memset`, `memcpy`, `strlen`, comparaisons/recherches de chaînes ;
- `putchar`/`puts`/`printf` vers la console AX ; `sprintf`/`snprintf` en
  mémoire.

Les fonctions de formatage n'utilisent **pas** de varargs : leur arité est
fixe (8 arguments au total, format inclus) et les formats supportés sont
`%d %i %u %x %X %o %c %s %p %%` (pas de `%f`).

## Limites actuelles

- `float` 32 bits supporté (arithmétique, comparaisons, conversions) ;
  `double` refusé.
- Le cas nominal est l'entier 32 bits. Les types 64 bits sont
  **partiellement** supportés : accès `.q`, add/sub/and/or/xor/décalages,
  mul/div, comparaisons et passage d'arguments/retour fonctionnent sur les
  motifs courants, mais certains cas restent moins couverts. Les types
  entiers non standards produits par certaines optimisations LLVM (ex.
  `i33`) peuvent forcer un repli en `-O1`.
- Pas de varargs ; au plus 8 arguments entiers (`a0..a7`) et 8 arguments
  float (`v0..v7`) par appel ; pas d'arguments passés sur la pile.
- Structures passées ou retournées **par valeur** non supportées ; les
  structures en mémoire (champs, tableaux de structures) le sont.
- Pas de libc par défaut ; `--stdlib` fournit une mini libc sans varargs.
- Pas de gestion des exceptions C++ ni de RTTI (`-fno-exceptions -fno-rtti`).
- Pas de vectorisation.

## Interface VM attendue

Le backend AX suppose une VM avec :

- des registres 64 bits et `r63` câblé à zéro ;
- une ROM chargée à l'adresse physique `0`, le code commençant à `0x100` ;
- une mémoire virtuelle WRAM préfixée par `0x80000000`, le préfixe étant
  retiré par la VM pour accéder à la mémoire hôte ;
- des bundles de 8 octets, avec un déplacement mémoire signé 25 bits dans
  `word1` et un NOP dans le slot 2 ;
- des branches conditionnelles comparant directement `rC` et `rB` dans la
  largeur de `axc.size`, uniquement vers l'avant, sans lecture de flags ;
- des immédiats `eimm` sign-étendus et des `ldu/ld` qui remettent `rA` à zéro
  avant lecture, tout en acceptant `ldu rX, 0[rX]` (base == destination) ;
- une API `ax_init` / `core_exe` utilisable par `tools/ax_runner.cpp`.

Les détails de l'ABI et de l'encodage sont documentés dans `abi.txt` ;
l'état des optimisations est suivi dans `opti.txt`.

## Structure du dépôt

```
include/dsc.h              API publique (lowerModule)
include/dsc/               types AX, ABI, builder, encodeur, linker, passes
include/dsc_test.h         prototypes __dsc_write / __dsc_read
src/main.cpp               driver clang / llvm-link / opt / ROM
src/backend.cpp            point d'entrée de l'abaissement LLVM → AX
src/lower/                 abaissement LLVM (fonctions, appels, contrôle,
                           mémoire, arithmétique, float, ABI, regalloc)
src/opt/peephole.cpp       peephole, liveness, DSE, layout, cross-jumping
src/ax/                    builder, encodeur, linker et dump du listing AX
tools/ax_runner.cpp        exécuteur de ROM pour les tests
tools/build_runner.sh      construction de bin/ax_runner
tests/run_tests.sh         suite de tests
tests/gen_asm.sh           régénère asm_tests/
tests/cases/               cas de test + résultats attendus
asm_tests/                 listing assembleur AX de chaque cas de test
asm/microui/               listings AX de référence de microui
riscv-asm/                 comparaisons RISC-V et listings AX associés
stdlib/, std_include/      mini libc et en-têtes fournis avec --stdlib
third_party/llvm/          en-têtes C de LLVM (vendorisés)
opti.txt, abi.txt          suivi des optimisations et de l'ABI
```

## Licence

Voir `LICENSE`.
