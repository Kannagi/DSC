#!/usr/bin/env bash
# Compile microui (mode int) et quelques fonctions entieres en assembleur
# RISC-V, sans edition de liens. Le microui du depot n'est pas modifie :
# une copie est patchee dans riscv-asm/out/src/.
#
# Usage :
#   ./riscv-asm/build-riscv.sh
#   CC=riscv64-unknown-elf-gcc ./riscv-asm/build-riscv.sh
#   OPTS="-O0 -O1 -O2" ./riscv-asm/build-riscv.sh
#   MARCH=rv32im MABI=ilp32 ./riscv-asm/build-riscv.sh
#
# Sorties : riscv-asm/out/*.s
set -euo pipefail

ROOT=$(cd "$(dirname "$0")/.." && pwd)
HERE="$ROOT/riscv-asm"
OUT=${OUT:-"$HERE/out"}
OPTS=${OPTS:-"-O0 -O1"}
MARCH=${MARCH:-rv32i}
MABI=${MABI:-ilp32}

pick_cc() {
    if [[ -n "${CC:-}" ]]; then
        printf '%s\n' "$CC"
        return
    fi
    if command -v riscv64-unknown-elf-gcc >/dev/null 2>&1; then
        printf '%s\n' riscv64-unknown-elf-gcc
        return
    fi
    if command -v riscv32-unknown-elf-gcc >/dev/null 2>&1; then
        printf '%s\n' riscv32-unknown-elf-gcc
        return
    fi
    if command -v clang >/dev/null 2>&1; then
        printf '%s\n' clang
        return
    fi
    printf '%s\n' ""
}

CC=$(pick_cc)
if [[ -z "$CC" ]]; then
    echo "build-riscv: aucun compilateur RISC-V trouve (gcc ou clang)" >&2
    exit 1
fi

case "$(basename "$CC")" in
    *clang*) TARGET=(--target=riscv32-unknown-elf -march="$MARCH" -mabi="$MABI") ;;
    *)       TARGET=(-march="$MARCH" -mabi="$MABI") ;;
esac

COMMON=(
    -std=gnu11
    -ffreestanding
    -fno-builtin
    -fno-common
    -fno-pic
    -fno-pie
    -fno-stack-protector
    -fno-asynchronous-unwind-tables
    -S
    -I "$ROOT/std_include"
    -I "$HERE"
    -include "$HERE/compat.h"
)

mkdir -p "$OUT/src/microui_int"

# Copie du microui officiel, puis passage en mode entier (MU_REAL = int).
cp "$ROOT/microui/microui.c" "$OUT/src/microui_int/microui.c"
cp "$ROOT/microui/microui.h" "$OUT/src/microui_int/microui.h"

python3 - "$OUT/src/microui_int/microui.c" \
              "$OUT/src/microui_int/microui.h" <<'PY'
import re
import sys

for path in sys.argv[1:]:
    s = open(path, encoding="utf-8").read()
    s = re.sub(r'#define MU_REAL\s+float',
               '#define MU_REAL                 int', s)
    s = re.sub(r'#define MU_REAL_FMT\s+"%\.3g"',
               '#define MU_REAL_FMT             "%d"', s)
    s = re.sub(r'#define MU_SLIDER_FMT\s+"%\.2f"',
               '#define MU_SLIDER_FMT           "%d"', s)
    s = s.replace('strtod(ctx->number_edit_buf, NULL)',
                  'atoi(ctx->number_edit_buf)')
    open(path, "w", encoding="utf-8").write(s)
PY

compile_one() {
    local src=$1
    local opt=$2
    local name=$3
    local out="$OUT/${name}_rv32_${opt#-}.s"
    echo "  $CC ${TARGET[*]} $opt $src"
    "$CC" "${TARGET[@]}" "${COMMON[@]}" "$opt" "$src" -o "$out"
    echo "    -> ${out#"$ROOT/"}"
}

echo "Compilateur : $CC (${TARGET[*]})"
echo "Sorties     : ${OUT#"$ROOT/"}"

for opt in $OPTS; do
    echo "[$opt]"
    compile_one "$OUT/src/microui_int/microui.c" "$opt" microui_int
    compile_one "$HERE/compare.c" "$opt" compare
done

# Bonus : listing AX du meme compare.c, si DSC est deja compile.
if [[ -x "$ROOT/bin/dsc" ]]; then
    echo
    echo "Listings AX (compare.c) :"
    for opt in $OPTS; do
        level=${opt#-}
        if "$ROOT/bin/dsc" "$opt" "$HERE/compare.c" \
            -o "/tmp/dsc_compare_${level}.bin" \
            --emit-asm "$OUT/compare_ax_${level}.asm" >/dev/null 2>&1; then
            echo "    -> ${OUT#"$ROOT/"}/compare_ax_${level}.asm"
        else
            echo "    (DSC a echoue pour $opt, listing AX ignore)"
        fi
    done
fi

echo
echo "microui int source : ${OUT#"$ROOT/"}/src/microui_int/"
echo "Listings           : ${OUT#"$ROOT/"}/"
