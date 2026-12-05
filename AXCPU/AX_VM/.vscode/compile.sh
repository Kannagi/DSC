#!/bin/sh

g++ -Ofast -Wall -Wextra -fexpensive-optimizations -flto -Iinclude -c src/main.cpp -o obj/src/main.o
g++ -Ofast -Wall -Wextra -fexpensive-optimizations -flto -Iinclude -c src/execute.cpp -o obj/src/execute.o
g++ -Ofast -Wall -Wextra -fexpensive-optimizations -flto -Iinclude -c src/core_exe.cpp -o obj/src/core_exe.o
g++ -Ofast -Wall -Wextra -fexpensive-optimizations -flto -Iinclude -c src/debug.cpp -o obj/src/debug.o
g++ -Ofast -Wall -Wextra -fexpensive-optimizations -flto -Iinclude -c src/command.cpp -o obj/src/command.o
g++ -Ofast -Wall -Wextra -fexpensive-optimizations -flto -Iinclude -c src/init.cpp -o obj/src/init.o
g++ -Ofast -Wall -Wextra -fexpensive-optimizations -flto -Iinclude -c src/load_file.cpp -o obj/src/load_file.o

g++ -s   obj/src/main.o obj/src/execute.o obj/src/core_exe.o obj/src/debug.o obj/src/command.o obj/src/init.o obj/src/load_file.o  -o bin/vm_ax 


