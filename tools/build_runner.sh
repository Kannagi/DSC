#!/bin/sh
# Construit l'executeur de ROM AX utilise par les tests.
set -e
cd "$(dirname "$0")/.."

CXX=${CXX:-g++}
# AX_VM est le plus souvent un lien symbolique vers le depot de la VM.
VM=${AX_VM_DIR:-AX_VM}
if [ ! -d "$VM" ]; then
    VM=AXCPU/AX_VM
fi

$CXX -O2 -std=c++17 -I"$VM/include" \
    tools/ax_runner.cpp \
    "$VM/src/execute.cpp" "$VM/src/core_exe.cpp" "$VM/src/init.cpp" \
    "$VM/src/io_memory.cpp" \
    -o bin/ax_runner

echo "ax_runner -> bin/ax_runner"
