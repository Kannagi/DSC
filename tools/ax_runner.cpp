// Petit executeur de ROM AX pour les tests du compilateur.
// Il utilise le coeur de AX_VM (execute.cpp / core_exe.cpp / init.cpp) et
// affiche la zone memoire reservee aux tests (adresses 0..255) ainsi que r1.
//
// compilation :
//   g++ -O2 -std=c++17 -IAXCPU/AX_VM/include \
//       tools/ax_runner.cpp AXCPU/AX_VM/src/execute.cpp \
//       AXCPU/AX_VM/src/core_exe.cpp AXCPU/AX_VM/src/init.cpp \
//       AXCPU/AX_VM/src/io_memory.cpp -o bin/ax_runner

#include <cstdint>
#include "AX.h"
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>

int main(int argc, char **argv)
{
    const char *rom = nullptr;
    int memoryMB = 1;
    int maxSteps = 20000000;

    for (int i = 1; i < argc; ++i)
    {
        if (std::strcmp(argv[i], "-rom") == 0 && i + 1 < argc)
            rom = argv[++i];
        else if (std::strcmp(argv[i], "-memory") == 0 && i + 1 < argc)
            memoryMB = std::atoi(argv[++i]);
        else if (std::strcmp(argv[i], "-steps") == 0 && i + 1 < argc)
            maxSteps = std::atoi(argv[++i]);
        else if (argv[i][0] != '-')
            rom = argv[i];
        else
        {
            std::fprintf(stderr, "usage: ax_runner [-rom FILE] [-memory MB] "
                                 "[-steps N]\n");
            return 2;
        }
    }

    if (!rom)
    {
        std::fprintf(stderr, "ax_runner: aucune ROM\n");
        return 2;
    }

    FILE *f = std::fopen(rom, "rb");
    if (!f)
    {
        std::perror(rom);
        return 1;
    }
    std::fseek(f, 0, SEEK_END);
    long sz = std::ftell(f);
    std::fseek(f, 0, SEEK_SET);
    if (sz <= 0)
    {
        std::fclose(f);
        std::fprintf(stderr, "ax_runner: ROM vide\n");
        return 1;
    }
    std::vector<uint8_t> data((size_t)sz);
    if (std::fread(data.data(), 1, data.size(), f) != data.size())
    {
        std::fclose(f);
        std::fprintf(stderr, "ax_runner: lecture incomplete\n");
        return 1;
    }
    std::fclose(f);

    AX ax;
    ax_init(ax, memoryMB, 0, 0, data.data(), (int)data.size());

    int rc = 0;
    int steps = 0;
    while ((rc = core_exe(ax)) == 0 && steps < maxSteps)
        ++steps;

    std::printf("halt=%d steps=%d a0=%u\n", rc, steps,
                (uint32_t)ax.reg.r[12]);
    // ax.memory est vu comme des mots de 64 bits par le coeur, mais la
    // convention de test utilise des cases de 32 bits (slot * 4 octets).
    const uint32_t *mem32 = reinterpret_cast<const uint32_t *>(ax.memory);
    for (int i = 0; i < 16; ++i)
        std::printf("[%02d] = %d (0x%08x)\n", i, (int32_t)mem32[i],
                    mem32[i]);

    std::free(ax.memory);
    return rc == 1 ? 0 : 1;
}
