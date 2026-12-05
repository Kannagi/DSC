#!/bin/sh
# Construit l'executeur de ROM AX utilise par les tests.
set -e
cd "$(dirname "$0")/.."

CXX=${CXX:-g++}
VM=../AXCPU/AX_VM

$CXX -O2 -std=c++17 -I"$VM/include" \
    tools/ax_runner.cpp \
    "$VM/src/execute.cpp" "$VM/src/core_exe.cpp" "$VM/src/init.cpp" \
    "$VM/src/io_memory.cpp" \
    -o bin/ax_runner

echo "ax_runner -> bin/ax_runner"
