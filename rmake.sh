#rmake

#name executable
exe_name:bin/dsc

#command execute
cmd_execute:./build.sh

#file .c or .cpp or folder : main.c;test.c , src;core;
add_folder: src;

#--------compiler option------------
libdirs:-L/usr/lib/x86_64-linux-gnu
includes:-Iinclude -Ithird_party/llvm/include

#-O1 -O2 -O3 -Wall -Wextra -pedantic
options:-O2 -g -std=c++17 -Wall -Wextra

#-lnamelib
libs:-lLLVM-14

cmd_precompiler:
cmd_compiler:$compiler $options $includes -c $file -o $object
cmd_linker:$linker $libdirs $object -o $exe_name $libs

cmd_postcompiler:

#--------compiler config------------
compilerc:gcc
compilercpp:g++
linker:g++
