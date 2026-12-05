#!/bin/sh
set -e
cd "$(dirname "$0")"

mkdir -p bin obj

CXX=${CXX:-g++}
CXXFLAGS=${CXXFLAGS:--O2 -g -std=c++17 -Wall -Wextra}
INCLUDES="-Iinclude -Ithird_party/llvm/include"
LIBS="-L/usr/lib/x86_64-linux-gnu -lLLVM-14"

$CXX $CXXFLAGS $INCLUDES src/*.cpp $LIBS -o bin/dsc

echo "dsc -> bin/dsc"
