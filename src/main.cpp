#include "dsc.h"

#include <llvm-c/BitReader.h>
#include <llvm-c/Core.h>

#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <string>
#include <sys/wait.h>
#include <unistd.h>
#include <vector>

namespace fs = std::filesystem;

namespace
{

std::string shellQuote(const std::string &s)
{
    std::string out = "'";
    for (char c : s)
    {
        if (c == '\'')
            out += "'\\''";
        else
            out += c;
    }
    out += "'";
    return out;
}

int run(const std::string &cmd)
{
    int rc = std::system(cmd.c_str());
    if (rc == -1)
        return -1;
    if (WIFEXITED(rc))
        return WEXITSTATUS(rc);
    return -1;
}

std::string exeDir(const char *argv0)
{
    std::error_code ec;
    fs::path p = fs::absolute(argv0, ec);
    if (ec)
        return ".";
    return p.parent_path().string();
}

std::string stemOf(const std::string &path)
{
    fs::path p(path);
    return (p.parent_path() / p.stem()).string();
}

bool endsWith(const std::string &s, const std::string &suffix)
{
    return s.size() >= suffix.size() &&
           s.compare(s.size() - suffix.size(), suffix.size(), suffix) == 0;
}

void usage()
{
    std::fprintf(stderr,
                 "usage: dsc [options] source.c... [-o sortie.bin]\n"
                 "\n"
                 "  -O0/-O1/-O2/-O3   niveau d'optimisation LLVM (defaut: -O2)\n"
                 "  -o FILE           binaire ROM de sortie\n"
                 "  --keep            conserve les fichiers temporaires\n"
                 "  --keep-ir         ecrit l'IR LLVM optimise a cote de la sortie\n"
                 "  --emit-asm FILE   ecrit un listing assembleur AX\n"
                 "  --stack-top=ADDR  sommet de pile (defaut: 0x80080000)\n"
                 "  --stdlib          lie stdlib/stdlib.c et stdlib/string.c\n"
                 "  --no-runtime      n'emet pas _start/__dsc_write/__dsc_read\n"
                 "  --clang=PATH      compilateur clang a utiliser\n"
                 "  -v                affiche les commandes executees\n");
}

// Construit une ROM pour un niveau d'optimisation donne.
// Retourne 0 en cas de succes, 1 en cas d'echec generique, 2 si le programme
// necessite des entiers de plus de 32 bits (on peut alors retenter en -O1).
int buildRom(const std::vector<std::string> &inputs, const std::string &clang,
             const std::string &optLevel, const std::string &output,
             const std::string &edir, uint32_t stackTop, bool keep,
             bool keepIr, const std::string &asmOut, bool useStdlib,
             bool useRuntime, bool verbose)
{
    // Repertoire temporaire.
    char tmpl[] = "/tmp/dsc-XXXXXX";
    char *td = mkdtemp(tmpl);
    if (!td)
    {
        std::perror("dsc: mkdtemp");
        return 1;
    }
    std::string tmp = td;

    std::string inc1 = edir + "/../include";
    std::string inc2 = "include";
    std::string stdInc = edir + "/../std_include";

    std::vector<std::string> srcs = inputs;
    if (useStdlib)
    {
        srcs.push_back(edir + "/../stdlib/stdlib.c");
        srcs.push_back(edir + "/../stdlib/string.c");
    }

    std::vector<std::string> bcs;
    for (size_t i = 0; i < srcs.size(); ++i)
    {
        const std::string &src = srcs[i];
        bool cpp = endsWith(src, ".cpp") || endsWith(src, ".cc") ||
                   endsWith(src, ".cxx");
        std::string cc = cpp ? (clang + "++") : clang;
        std::string bc = tmp + "/in" + std::to_string(i) + ".bc";
        bcs.push_back(bc);

        std::string cmd = shellQuote(cc) +
                          " --target=i386-unknown-elf -ffreestanding"
                          " -fno-builtin -fno-common -fno-stack-protector"
                          " -fno-asynchronous-unwind-tables -fno-pic -fno-pie"
                          " -fno-exceptions -fno-rtti -Wno-unused-command-line-argument"
                          " " + optLevel + " -emit-llvm -c " +
                          shellQuote(src) + " -o " + shellQuote(bc) +
                          " -I" + shellQuote(inc1) + " -I" + shellQuote(inc2) +
                          " -I" + shellQuote(stdInc);
        if (verbose)
            std::fprintf(stderr, "%s\n", cmd.c_str());
        if (run(cmd) != 0)
        {
            std::fprintf(stderr, "dsc: echec de compilation de %s\n", src.c_str());
            if (!keep)
                fs::remove_all(tmp);
            return 1;
        }
    }

    std::string bcAll = bcs[0];
    if (bcs.size() > 1)
    {
        bcAll = tmp + "/all.bc";
        std::string cmd = "llvm-link";
        for (const std::string &b : bcs)
            cmd += " " + shellQuote(b);
        cmd += " -o " + shellQuote(bcAll);
        if (verbose)
            std::fprintf(stderr, "%s\n", cmd.c_str());
        if (run(cmd) != 0)
        {
            std::fprintf(stderr, "dsc: echec de llvm-link\n");
            if (!keep)
                fs::remove_all(tmp);
            return 1;
        }
    }

    // Optimisation (inter-modules) puis internalisation + globaldce : sans
    // internalisation, les fonctions/globales a visibilite externe ne sont
    // jamais supprimees par LLVM. Seul `main` doit rester visible.
    {
        std::string bcOpt = tmp + "/opt.bc";
        std::string optCmd = "opt " + optLevel +
                             " -internalize -globaldce"
                             " -internalize-public-api-list=main " +
                             shellQuote(bcAll) + " -o " + shellQuote(bcOpt);
        if (verbose)
            std::fprintf(stderr, "%s\n", optCmd.c_str());
        if (run(optCmd) == 0)
            bcAll = bcOpt;
        else if (verbose)
            std::fprintf(stderr, "dsc: opt indisponible, module conserve\n");
    }

    if (keepIr)
    {
        std::string irOut = stemOf(output) + ".ll";
        std::string cmd = "llvm-dis " + shellQuote(bcAll) + " -o " +
                          shellQuote(irOut);
        if (verbose)
            std::fprintf(stderr, "%s\n", cmd.c_str());
        run(cmd);
    }

    // Lecture du bitcode.
    LLVMMemoryBufferRef buf = nullptr;
    char *msg = nullptr;
    if (LLVMCreateMemoryBufferWithContentsOfFile(bcAll.c_str(), &buf, &msg))
    {
        std::fprintf(stderr, "dsc: %s\n", msg ? msg : "lecture impossible");
        if (msg)
            LLVMDisposeMessage(msg);
        if (!keep)
            fs::remove_all(tmp);
        return 1;
    }

    LLVMContextRef ctx = LLVMContextCreate();
    LLVMModuleRef mod = nullptr;
    if (LLVMParseBitcodeInContext2(ctx, buf, &mod))
    {
        std::fprintf(stderr, "dsc: bitcode LLVM invalide\n");
        LLVMContextDispose(ctx);
        LLVMDisposeMemoryBuffer(buf);
        if (!keep)
            fs::remove_all(tmp);
        return 1;
    }

    int result = 0;
    try
    {
        dsc::Program prog;
        dsc::lowerModule(mod, prog, stackTop, useRuntime);
        dsc::peephole(prog);

        if (!asmOut.empty())
        {
            std::ofstream asmFile(asmOut);
            if (!asmFile)
                throw std::runtime_error("dsc: impossible d'ecrire '" +
                                         asmOut + "'");
            asmFile << dsc::emitAsm(prog);
            asmFile.close();
        }

        dsc::LinkResult res = dsc::link(prog, dsc::CODE_BASE, stackTop);

        std::ofstream out(output, std::ios::binary);
        if (!out)
            throw std::runtime_error("dsc: impossible d'ecrire '" + output + "'");
        out.write((const char *)res.rom.data(), (std::streamsize)res.rom.size());
        out.close();

        std::fprintf(stderr,
                     "dsc: %s -> %s (code %u octets, data fin 0x%x, "
                     "%zu octets de ROM)\n",
                     inputs[0].c_str(), output.c_str(), res.codeEnd,
                     res.dataEnd, res.rom.size());
    }
    catch (const std::exception &e)
    {
        std::string what = e.what();
        std::fprintf(stderr, "%s\n", what.c_str());
        // Signale les cas ou un repli vers -O1 peut eviter les entiers larges.
        if (what.find("64 bits") != std::string::npos)
            result = 2;
        else
            result = 1;
    }

    LLVMContextDispose(ctx);
    LLVMDisposeMemoryBuffer(buf);
    if (!keep)
        fs::remove_all(tmp);
    return result;
}

} // namespace

int main(int argc, char **argv)
{
    std::vector<std::string> inputs;
    std::string output;
    std::string clang = "clang";
    std::string optLevel = "-O2";
    uint32_t stackTop = dsc::STACK_TOP;
    bool keep = false;
    bool keepIr = false;
    std::string asmOut;
    bool useStdlib = false;
    bool useRuntime = true;
    bool verbose = false;

    for (int i = 1; i < argc; ++i)
    {
        std::string a = argv[i];
        if (a == "-h" || a == "--help")
        {
            usage();
            return 0;
        }
        else if (a == "-o")
        {
            if (++i >= argc)
            {
                std::fprintf(stderr, "dsc: -o attend un argument\n");
                return 2;
            }
            output = argv[i];
        }
        else if (a.rfind("-O", 0) == 0 && a.size() == 3 &&
                 a[2] >= '0' && a[2] <= '3')
        {
            optLevel = a;
        }
        else if (a == "--keep")
            keep = true;
        else if (a == "--keep-ir")
            keepIr = true;
        else if (a == "--emit-asm")
        {
            if (++i >= argc)
            {
                std::fprintf(stderr, "dsc: --emit-asm attend un argument\n");
                return 2;
            }
            asmOut = argv[i];
        }
        else if (a.rfind("--emit-asm=", 0) == 0)
            asmOut = a.substr(12);
        else if (a == "--stdlib")
            useStdlib = true;
        else if (a == "--no-runtime")
            useRuntime = false;
        else if (a == "-v")
            verbose = true;
        else if (a.rfind("--stack-top=", 0) == 0)
        {
            stackTop = (uint32_t)std::strtoul(a.c_str() + 12, nullptr, 0);
        }
        else if (a.rfind("--clang=", 0) == 0)
        {
            clang = a.substr(8);
        }
        else if (!a.empty() && a[0] == '-')
        {
            std::fprintf(stderr, "dsc: option inconnue '%s'\n", a.c_str());
            return 2;
        }
        else
        {
            inputs.push_back(a);
        }
    }

    if (inputs.empty())
    {
        usage();
        return 2;
    }

    // --stack-top accepte une adresse physique (ex. 0x80000) ou virtuelle
    // (deja prefixee par WRAM_BASE).
    if (stackTop < dsc::WRAM_BASE)
        stackTop += dsc::WRAM_BASE;

    if (output.empty())
        output = stemOf(inputs[0]) + ".bin";

    std::string edir = exeDir(argv[0]);

    int rc = buildRom(inputs, clang, optLevel, output, edir, stackTop, keep,
                      keepIr, asmOut, useStdlib, useRuntime, verbose);
    // Certaines optimisations agressives de -O2/-O3 introduisent des types
    // entiers > 32 bits (ex. i33) que le backend ne gere pas encore. On
    // retente alors en -O1, qui reste optimise mais evite cette legalisation.
    if (rc == 2 && optLevel != "-O1" && optLevel != "-O0")
    {
        std::fprintf(stderr,
                     "dsc: entiers > 32 bits produits par %s, repli sur -O1\n",
                     optLevel.c_str());
        rc = buildRom(inputs, clang, "-O1", output, edir, stackTop, keep,
                      keepIr, asmOut, useStdlib, useRuntime, verbose);
    }
    return rc == 0 ? 0 : 1;
}
