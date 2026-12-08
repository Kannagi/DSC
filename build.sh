#!/bin/sh
set -e
cd "$(dirname "$0")"

mkdir -p bin obj

CXX=${CXX:-g++}
CXXFLAGS=${CXXFLAGS:--O2 -g -std=c++17 -Wall -Wextra}
# Runtime AX integree optionnelle : ajouter -DDSC_NO_RUNTIME a CXXFLAGS pour
# pouvoir fournir son propre _start / __dsc_write / __dsc_read.
INCLUDES="-Iinclude -Isrc -Ithird_party/llvm/include"
LIBS="-L/usr/lib/x86_64-linux-gnu -lLLVM-14"

$CXX $CXXFLAGS $INCLUDES src/*.cpp src/ax/*.cpp src/opt/*.cpp src/lower/*.cpp $LIBS -o bin/dsc

echo "dsc -> bin/dsc"
