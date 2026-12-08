#include "dsc/link.h"
#include "dsc/encode.h"

#include <algorithm>
#include <cstring>
#include <map>
#include <stdexcept>
#include <vector>

namespace dsc
{

namespace
{

uint32_t alignUp(uint32_t v, uint32_t a)
{
    if (a == 0)
        return v;
    return (v + a - 1) & ~(a - 1);
}

void put64(std::vector<uint8_t> &out, uint32_t at, uint64_t v)
{
    for (int i = 0; i < 8; ++i)
        out[at + i] = (uint8_t)((v >> (8 * i)) & 0xFF);
}

} // namespace

// ---------------------------------------------------------------------------
// Linker
// ---------------------------------------------------------------------------

LinkResult link(Program &prog, uint32_t codeBase, uint32_t stackTop)
{
    LinkResult res;
    std::map<int, uint32_t> labels;

    // Passe 1 : adresses du code.
    uint32_t pc = codeBase;
    for (const Item &it : prog.items)
    {
        if (it.isLabel)
        {
            labels[it.label] = pc;
        }
        else
        {
            pc += it.insn.bytes();
        }
    }
    res.codeEnd = pc;

    // Passe 1 bis : symboles nommes (fonctions, blocs nommes).
    for (const auto &kv : prog.namedLabels)
    {
        auto it = labels.find(kv.second);
        if (it == labels.end())
            throw std::runtime_error("dsc: etiquette nommee absente '" +
                                     kv.first + "'");
        res.symbols[kv.first] = it->second;
    }

    // Disposition des donnees globales apres le code.
    uint32_t data = alignUp(pc, 8);
    for (Global &g : prog.globals)
    {
        uint32_t a = std::max<uint32_t>(1, std::min<uint32_t>(g.align, 8));
        data = alignUp(data, a);
        g.addr = data;                            // offset physique dans la ROM
        res.symbols[g.name] = WRAM_BASE + data;   // adresse virtuelle (RAM AX)
        data += (uint32_t)g.bytes.size();
    }
    res.dataEnd = data;

    uint32_t stackPhys = stackTop;
    if (stackPhys >= WRAM_BASE)
        stackPhys -= WRAM_BASE;
    if (res.dataEnd >= stackPhys)
        throw std::runtime_error("dsc: code + donnees depassent la pile "
                                 "(augmenter --stack-top ou reduire le programme)");

    uint32_t imageSize = std::max<uint32_t>(codeBase, res.dataEnd);
    res.rom.assign(imageSize, 0);

    // Passe 2 : encodage.
    pc = codeBase;
    for (const Item &it : prog.items)
    {
        if (it.isLabel)
            continue;

        const Insn &in = it.insn;
        if (in.op == Op::Li32Sym)
        {
            auto sit = res.symbols.find(in.sym);
            if (sit == res.symbols.end())
                throw std::runtime_error("dsc: adresse inconnue '" + in.sym + "'");
            uint32_t value = sit->second + (uint32_t)in.addend;
            int dst = in.ra;

            // Adds dst, zero, imm32 : la forme eimm (word1 comme extension)
            // charge n'importe quelle adresse 32 bits en un seul bundle.
            Insn ad;
            ad.op = Op::AddI;
            ad.size = 2;
            ad.ra = dst;
            ad.rb = REG_ZERO;
            ad.imm = (int64_t)(int32_t)value;
            put64(res.rom, pc, encodeInsn(ad, pc, labels, res.symbols));
            pc += 8;
        }
        else
        {
            uint64_t w = encodeInsn(in, pc, labels, res.symbols);
            put64(res.rom, pc, w);
            pc += 8;
        }
    }

    // Donnees.
    for (const Global &g : prog.globals)
    {
        if (!g.bytes.empty())
            std::memcpy(res.rom.data() + g.addr, g.bytes.data(), g.bytes.size());
    }

    return res;
}


} // namespace dsc
