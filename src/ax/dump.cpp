#include "dsc/dump.h"
#include "dsc/abi.h"

#include <algorithm>
#include <cstdio>
#include <map>
#include <sstream>
#include <string>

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

} // namespace

// ---------------------------------------------------------------------------
// Listing assembleur
// ---------------------------------------------------------------------------

namespace
{

const char *sizeSuffix(int size)
{
    switch (size)
    {
    case 0: return ".b";
    case 1: return ".w";
    case 2: return ".l";
    case 3: return ".q";
    default: return ".l";
    }
}

std::string regName(int r)
{
    if (r == REG_ZERO)
        return "zero";
    if (r >= 1 && r <= 11)
        return "s" + std::to_string(r - 1);
    if (r >= 12 && r <= 19)
        return "a" + std::to_string(r - 12);
    if (r >= 20 && r <= 28)
        return "t" + std::to_string(r - 20);
    if (r == 29)
        return "lr";
    if (r == 30)
        return "fp";
    if (r == 31)
        return "sp";
    return "r" + std::to_string(r);
}

std::string vregName(int r)
{
    if (r == REG_ZERO)
        return "vzero";
    if (r >= abi::kFloatArgFirst && r <= abi::kFloatArgLast)
        return "va" + std::to_string(r - abi::kFloatArgFirst);
    if (r >= abi::kFloatCallerFirst && r <= abi::kFloatCallerLast)
        return "vt" + std::to_string(r - abi::kFloatCallerFirst);
    if (r >= abi::kFloatCalleeFirst && r <= abi::kFloatCalleeLast)
        return "vs" + std::to_string(r - abi::kFloatCalleeFirst);
    return "v" + std::to_string(r);
}

std::string hex32(uint32_t v)
{
    std::ostringstream os;
    os << "0x" << std::hex << v;
    return os.str();
}

} // namespace

std::string emitAsm(const Program &prog, uint32_t codeBase)
{
    // Adresses du code (meme calcul que le linker).
    std::map<int, uint32_t> labelAddr;
    uint32_t pc = codeBase;
    for (const Item &it : prog.items)
    {
        if (it.isLabel)
            labelAddr[it.label] = pc;
        else
            pc += it.insn.bytes();
    }
    uint32_t codeEnd = pc;

    // Adresse des donnees globales.
    uint32_t data = alignUp(codeEnd, 8);
    std::map<std::string, uint32_t> globalAddr;
    for (const Global &g : prog.globals)
    {
        uint32_t a = std::max<uint32_t>(1, std::min<uint32_t>(g.align, 8));
        data = alignUp(data, a);
        globalAddr[g.name] = data;
        data += (uint32_t)g.bytes.size();
    }

    // Noms des etiquettes : symboles nommes d'abord, puis .L<id>.
    std::map<int, std::string> labelName;
    for (const auto &kv : prog.namedLabels)
    {
        if (labelAddr.count(kv.second))
            labelName[kv.second] = kv.first;
    }
    auto nameOf = [&](int id) -> std::string {
        auto it = labelName.find(id);
        if (it != labelName.end())
            return it->second;
        return ".L" + std::to_string(id);
    };

    auto symExpr = [](const std::string &sym, int64_t addend) {
        if (addend == 0)
            return sym;
        if (addend > 0)
            return sym + " + " + std::to_string(addend);
        return sym + " - " + std::to_string(-addend);
    };

    auto symValue = [&](const std::string &sym, int64_t addend,
                        uint32_t &out) -> bool {
        auto g = globalAddr.find(sym);
        if (g != globalAddr.end())
        {
            out = WRAM_BASE + g->second + (uint32_t)addend;
            return true;
        }
        auto n = prog.namedLabels.find(sym);
        if (n != prog.namedLabels.end())
        {
            auto l = labelAddr.find(n->second);
            if (l != labelAddr.end())
            {
                out = l->second + (uint32_t)addend;
                return true;
            }
        }
        return false;
    };

    std::ostringstream os;
    os << "# Listing assembleur AX genere par DSC\n";
    os << "# Disposition : code a " << hex32(codeBase)
       << ", fin du code " << hex32(codeEnd)
       << ", fin des donnees " << hex32(data) << "\n\n";

    pc = codeBase;
    for (const Item &it : prog.items)
    {
        if (it.isLabel)
        {
            os << nameOf(it.label) << ":\n";
            continue;
        }

        const Insn &in = it.insn;
        os << "    ";

        // Seules les operations qui definissent leur largeur dans l'ISA
        // portent un suffixe de taille : LSU et add/sub/adds/subs.
        auto regs3 = [&](const char *mn) {
            os << mn << " " << regName(in.ra) << ", "
               << regName(in.rb) << ", ";
            if (in.rc < 0)
                os << in.imm;
            else
                os << regName(in.rc);
        };
        auto regs3sized = [&](const char *mn) {
            os << mn << sizeSuffix(in.size) << " " << regName(in.ra) << ", "
               << regName(in.rb) << ", ";
            if (in.rc < 0)
                os << in.imm;
            else
            {
                os << regName(in.rc);
                if (in.imm3 != 0)
                    os << "<<" << in.imm3;
            }
        };
        auto br = [&](const char *mn) {
            os << mn << " " << nameOf(in.label);
        };
        auto bcond = [&](const char *mn) {
            os << mn << " " << regName(in.rb) << ", " << regName(in.rc)
               << ", " << nameOf(in.label);
        };

        switch (in.op)
        {
        case Op::Add: 
            if (in.rc == REG_ZERO)
                os << "move " << regName(in.ra) << ", " << regName(in.rb);
            else
                regs3sized("add");
            break;
        case Op::Sub: regs3sized("sub"); break;
        case Op::Adds:
            if (in.rc == REG_ZERO && in.ra != in.rb)
                os << "smove " << regName(in.ra) << ", " << regName(in.rb);
            else
                regs3sized("adds");
            break;
        case Op::Subs: regs3sized("subs"); break;
        case Op::And: regs3("and"); break;
        case Op::Or:
            if (in.rc == REG_ZERO)
                os << "move " << regName(in.ra) << ", " << regName(in.rb);
            else
                regs3("or");
            break;
        case Op::Xor: regs3("xor"); break;
        case Op::Lsl: regs3("lsl"); break;
        case Op::Lsr: regs3("lsr"); break;
        case Op::Asr: regs3("asr"); break;
        case Op::Se: regs3("se"); break;
        case Op::Sen: regs3("sen"); break;
        case Op::Slts: regs3("slts"); break;
        case Op::Sltu: regs3("sltu"); break;
        case Op::Cmove: regs3("cmove"); break;
        case Op::CmoveNe: regs3("cmove.ne"); break;
        case Op::Mul:
            os << "mulu " << regName(in.rb)
               << ", " << regName(in.rc);
            break;
        case Op::Div:
            os << "div " << regName(in.rb)
               << ", " << regName(in.rc);
            break;
        case Op::Divu:
            os << "divu " << regName(in.rb)
               << ", " << regName(in.rc);
            break;
        case Op::GetmdP:
            os << "getmd P, " << regName(in.ra);
            break;
        case Op::GetmdQ:
            os << "getmd Q, " << regName(in.ra);
            break;
        case Op::FAdd:
            os << "fadd " << vregName(in.ra) << ", " << vregName(in.rb)
               << ", " << vregName(in.rc);
            break;
        case Op::FSub:
            os << "fsub " << vregName(in.ra) << ", " << vregName(in.rb)
               << ", " << vregName(in.rc);
            break;
        case Op::FMul:
            os << "fmul " << vregName(in.ra) << ", " << vregName(in.rb)
               << ", " << vregName(in.rc);
            break;
        case Op::FDiv:
            os << "fdiv " << vregName(in.rb) << ", " << vregName(in.rc);
            break;
        case Op::FSetef:
            os << "setef " << vregName(in.ra);
            break;
        case Op::FNeg:
            os << "fneg " << vregName(in.ra) << ", " << vregName(in.rb);
            break;
        case Op::FAbs:
            os << "fabs " << vregName(in.ra) << ", " << vregName(in.rb);
            break;
        case Op::FMove:
            os << "fmove " << vregName(in.ra) << ", " << vregName(in.rb);
            break;
        case Op::FCMove:
            os << "fcmove " << vregName(in.ra) << ", " << vregName(in.rb)
               << ", " << vregName(in.rc);
            break;
        case Op::FItoF:
            os << "itof " << vregName(in.ra) << ", " << regName(in.rb);
            break;
        case Op::FUtF:
            os << "utof " << vregName(in.ra) << ", " << regName(in.rb);
            break;
        case Op::FToI:
            os << "ftoi " << regName(in.ra) << ", " << vregName(in.rb);
            break;
        case Op::FToU:
            os << "ftou " << regName(in.ra) << ", " << vregName(in.rb);
            break;
        case Op::FEq:
            os << "feq " << regName(in.ra) << ", " << vregName(in.rb)
               << ", " << vregName(in.rc);
            break;
        case Op::FLt:
            os << "flt " << regName(in.ra) << ", " << vregName(in.rb)
               << ", " << vregName(in.rc);
            break;
        case Op::FUno:
            os << "funo " << regName(in.ra) << ", " << vregName(in.rb)
               << ", " << vregName(in.rc);
            break;
        case Op::FOrd:
            os << "ford " << regName(in.ra) << ", " << vregName(in.rb)
               << ", " << vregName(in.rc);
            break;
        case Op::Fld:
            os << "fld " << vregName(in.ra) << ", ";
            if (in.rb == REG_ZERO)
                os << in.imm << "[" << regName(in.rc) << "]";
            else
                os << regName(in.rb) << "<<" << in.imm3 << "[" << in.imm
                   << " + " << regName(in.rc) << "]";
            break;
        case Op::Fst:
            os << "fst " << vregName(in.rb) << ", " << in.imm
               << "[" << regName(in.rc) << "]";
            break;
        case Op::AddI:
            os << "add" << sizeSuffix(in.size) << " " << regName(in.ra)
               << ", " << regName(in.rb) << ", " << in.imm;
            break;
        case Op::Movei:
            os << "movei " << regName(in.ra) << ", " << in.imm;
            break;
        case Op::Ldu:
            os << "ldu" << sizeSuffix(in.size) << " " << regName(in.ra)
               << ", ";
            if (in.rb == REG_ZERO)
                os << in.imm << "[" << regName(in.rc) << "]";
            else
                os << regName(in.rb) << "<<" << in.imm3 << "[" << in.imm
                   << " + " << regName(in.rc) << "]";
            break;
        case Op::St:
            os << "st" << sizeSuffix(in.size) << " " << regName(in.rb)
               << ", " << in.imm << "[" << regName(in.rc) << "]";
            break;
        case Op::Setfr:
            os << "setfr " << regName(in.ra);
            break;
        case Op::Bra: br("bra"); break;
        case Op::Beq: bcond("beq"); break;
        case Op::Bne: bcond("bne"); break;
        case Op::Blt: bcond("blt"); break;
        case Op::Bge: bcond("bge"); break;
        case Op::Bltu: bcond("bltu"); break;
        case Op::Bgeu: bcond("bgeu"); break;
        case Op::Call:
            os << "call " << regName(in.ra) << ", "
               << symExpr(in.sym, in.addend);
            break;
        case Op::Jump:
            os << "jump " << symExpr(in.sym, in.addend);
            break;
        case Op::CallR:
            os << "callr " << regName(in.ra) << ", " << regName(in.rb);
            break;
        case Op::JumpR:
            os << "jump " << regName(in.rb);
            break;
        case Op::Nop:
            os << "nop";
            break;
        case Op::Halt:
            os << "break 0";
            break;
        case Op::Li32Sym:
        {
            // Pseudo-instruction : un seul adds avec immediat 32 bits.
            int dst = in.ra;
            std::string e = symExpr(in.sym, in.addend);
            uint32_t value = 0;
            bool known = symValue(in.sym, in.addend, value);
            os << "# " << e << " -> " << regName(dst) << "\n";
            os << "    add.l " << regName(dst) << ", zero, ";
            if (known)
                os << hex32(value);
            else
                os << "(" << e << ")";
            pc += in.bytes();
            os << "\n";
            continue;
        }
        }
        os << "\n";
        pc += in.bytes();
    }

    if (!prog.globals.empty())
    {
        os << "\n# ------------------------------------------------------------------\n";
        os << "# Donnees globales\n";
        os << "# ------------------------------------------------------------------\n";
        for (const Global &g : prog.globals)
        {
            os << g.name << ":    # " << hex32(globalAddr[g.name]) << "\n";
            if (g.bytes.empty())
            {
                os << "    .data.b 0x00\n";
                continue;
            }
            for (size_t i = 0; i < g.bytes.size(); i += 16)
            {
                os << "    .data.b ";
                size_t end = std::min(g.bytes.size(), i + 16);
                for (size_t j = i; j < end; ++j)
                {
                    if (j != i)
                        os << ", ";
                    char buf[8];
                    std::snprintf(buf, sizeof(buf), "0x%02x", g.bytes[j]);
                    os << buf;
                }
                os << "\n";
            }
        }
    }

    return os.str();
}


} // namespace dsc
