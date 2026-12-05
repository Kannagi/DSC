#!/bin/sh
# Regenere asm_tests/ : un listing assembleur AX par cas de test.
set -e
cd "$(dirname "$0")/.."

./build.sh >/dev/null
mkdir -p asm_tests

for src in tests/cases/*.c; do
    name=$(basename "$src" .c)
    ./bin/dsc "$src" -o "/tmp/dsc_asm_$name.bin" \
        --emit-asm "asm_tests/$name.asm" >/dev/null 2>&1
    echo "asm_tests/$name.asm"
done

echo "listings generes dans asm_tests/"
