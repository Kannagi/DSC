#!/usr/bin/env bash
# Lance la suite de tests DSC.
#
# Chaque cas est un fichier tests/cases/NAME.c accompagne de
# tests/cases/NAME.expected :
#   - la premiere ligne est la valeur de retour attendue (r1 / case 0) ;
#   - les lignes suivantes, optionnelles, sont de la forme "slot valeur"
#     et verifient la case memoire slot*4 (zone reservee 0x0000..0x00FF).
#
# Usage : ./tests/run_tests.sh [options dsc...]
#   ex. ./tests/run_tests.sh -O0  (teste le backend sans optimisations LLVM)
set -uo pipefail
cd "$(dirname "$0")/.."

if ! ./build.sh >/dev/null; then
    echo "echec de compilation du compilateur" >&2
    exit 1
fi
if ! ./tools/build_runner.sh >/dev/null; then
    echo "echec de compilation de ax_runner" >&2
    exit 1
fi

tmpdir=$(mktemp -d /tmp/dsc-tests-XXXXXX)
trap 'rm -rf "$tmpdir"' EXIT

# Options supplementaires transmises a dsc (ex. -O0 pour tester le backend
# sans les simplifications de LLVM).
extra=("$@")

pass=0
fail=0

for expected in tests/cases/*.expected; do
    name=$(basename "$expected" .expected)
    src="tests/cases/$name.c"
    bin="$tmpdir/$name.bin"
    log="$tmpdir/$name.log"

    if [[ ! -f "$src" ]]; then
        echo "FAIL $name : source manquante"
        fail=$((fail + 1))
        continue
    fi

    if ! ./bin/dsc "${extra[@]}" "$src" -o "$bin" >"$log" 2>&1; then
        echo "FAIL $name : compilation"
        sed 's/^/  /' "$log"
        fail=$((fail + 1))
        continue
    fi

    out=$(./bin/ax_runner -rom "$bin" 2>&1)
    if [[ "$out" != halt=1* ]]; then
        echo "FAIL $name : la VM n'a pas termine normalement"
        printf '%s\n' "$out" | sed 's/^/  /'
        fail=$((fail + 1))
        continue
    fi

    issues=""
    expected_ret=$(head -n1 "$expected" | tr -d '[:space:]')
    actual_ret=$(printf '%s\n' "$out" | sed -n 's/^halt=1 steps=[0-9]* a0=\([0-9-]*\)$/\1/p')
    if [[ "$actual_ret" != "$expected_ret" ]]; then
        issues+=" retour attendu=$expected_ret obtenu=$actual_ret;"
    fi

    while read -r slot value; do
        [[ -z "${slot:-}" ]] && continue
        disp=$(printf '%02d' "$slot")
        line=$(printf '%s\n' "$out" | grep -E "^\[$disp\] = ")
        actual=$(printf '%s\n' "$line" | sed -n 's/^\[[0-9]*\] = \([-0-9]*\) .*/\1/p')
        if [[ -z "$actual" ]]; then
            issues+=" slot $slot absent;"
        elif [[ "$actual" != "$value" ]]; then
            issues+=" slot $slot attendu=$value obtenu=$actual;"
        fi
    done < <(tail -n +2 "$expected")

    if [[ -z "$issues" ]]; then
        echo "PASS $name"
        pass=$((pass + 1))
    else
        echo "FAIL $name :$issues"
        fail=$((fail + 1))
    fi
done

echo
echo "$pass reussis, $fail echoues"
[[ $fail -eq 0 ]]
