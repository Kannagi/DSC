#rmake

#name executable
exe_name:bin/vm_ax

#command execute
cmd_execute:cd bin/ && ./vm_ax -memory 1  -rom test.bin -test

#file .c or .cpp or folder : main.c;test.c , src;core;
add_folder:src;

#--------compiler option------------
libdirs: 
includes:-Iinclude

#-O1 -O2 -O3 -Wall -Wextra -pedantic
options:-Ofast -Wall -Wextra -fexpensive-optimizations -flto

#-lnamelib 
libs:

cmd_precompiler:
cmd_compiler:$compiler $options $includes -c $file -o $object
cmd_linker:$linker -s $libdirs $object -o $exe_name $libs
cmd_postcompiler:

#--------compiler config------------
compilerc:gcc
compilercpp:g++
linker:g++