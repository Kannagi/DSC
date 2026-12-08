#include "dsc/abi.h"

#include <algorithm>

#include "dsc/ax_builder.h"

namespace dsc
{
namespace abi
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

int argReg(int index) { return kArgFirst + index; }

bool isCalleeSaved(int reg) { return reg >= kCalleeFirst && reg <= kCalleeLast; }

bool isCallerSaved(int reg)
{
    if (reg == 0 || reg == REG_FP)
        return true;
    return reg >= kCallerFirst && reg <= kCallerLast;
}

uint32_t calleeSaveBase(bool hasCalls)
{
    return alignUp(hasCalls ? kLinkSaveSize : 0u, kFrameAlign);
}

uint32_t calleeSaveOffset(bool hasCalls, std::size_t index)
{
    return calleeSaveBase(hasCalls) + (uint32_t)(kGprSaveSize * index);
}

uint32_t saveAreaEnd(bool hasCalls, std::size_t calleeCount)
{
    return calleeSaveBase(hasCalls) +
           (uint32_t)(kGprSaveSize * calleeCount);
}

uint32_t floatSaveBase(bool hasCalls, std::size_t calleeCount)
{
    return alignUp(saveAreaEnd(hasCalls, calleeCount), kFloatSaveSize);
}

uint32_t floatSaveOffset(bool hasCalls, std::size_t calleeCount,
                         std::size_t index)
{
    return floatSaveBase(hasCalls, calleeCount) +
           (uint32_t)(kFloatSaveSize * index);
}

uint32_t saveAreaEnd(bool hasCalls, std::size_t calleeCount,
                     std::size_t floatCalleeCount)
{
    return floatSaveBase(hasCalls, calleeCount) +
           (uint32_t)(kFloatSaveSize * floatCalleeCount);
}

uint32_t frameSize(uint32_t frameEnd, bool hasCalls, std::size_t calleeCount,
                   std::size_t floatCalleeCount)
{
    return alignUp(std::max(frameEnd,
                            saveAreaEnd(hasCalls, calleeCount,
                                        floatCalleeCount)),
                   kFrameAlign);
}

void emitPrologue(AxBuilder &builder, uint32_t frameSize, bool hasCalls,
                  const std::vector<int> &calleeUsed,
                  const std::vector<int> &floatCalleeUsed)
{
    if (frameSize != 0)
    {
        if (frameSize <= 512)
        {
            Insn s;
            s.op = Op::AddI;
            s.size = 2;
            s.ra = REG_SP;
            s.rb = REG_SP;
            s.imm = -(int64_t)frameSize;
            builder.emit(s);
        }
        else
        {
            builder.emitLi32(REG_TMP0, frameSize);
            Insn s;
            s.op = Op::Subs;
            s.size = 2;
            s.ra = REG_SP;
            s.rb = REG_SP;
            s.rc = REG_TMP0;
            builder.emit(s);
        }
    }

    if (hasCalls)
    {
        Insn st;
        st.op = Op::St;
        st.size = 2;
        st.rb = kLinkReg;
        st.rc = REG_SP;
        st.imm = 0;
        builder.emit(st);
    }

    for (std::size_t i = 0; i < calleeUsed.size(); ++i)
    {
        Insn sc;
        sc.op = Op::St;
        sc.size = 3;
        sc.rb = calleeUsed[i];
        sc.rc = REG_SP;
        sc.imm = (int64_t)calleeSaveOffset(hasCalls, i);
        builder.emit(sc);
    }

    for (std::size_t i = 0; i < floatCalleeUsed.size(); ++i)
    {
        Insn sc;
        sc.op = Op::Fst;
        sc.size = 2;
        sc.rb = floatCalleeUsed[i];
        sc.rc = REG_SP;
        sc.imm = (int64_t)floatSaveOffset(hasCalls, calleeUsed.size(), i);
        builder.emit(sc);
    }
}

void emitEpilogue(AxBuilder &builder, uint32_t frameSize, bool hasCalls,
                  const std::vector<int> &calleeUsed,
                  const std::vector<int> &floatCalleeUsed)
{
    if (hasCalls)
    {
        Insn ld;
        ld.op = Op::Ldu;
        ld.size = 2;
        ld.ra = kLinkReg;
        ld.rb = REG_ZERO;
        ld.rc = REG_SP;
        ld.imm = 0;
        builder.emit(ld);
    }

    for (std::size_t i = 0; i < calleeUsed.size(); ++i)
    {
        Insn lc;
        lc.op = Op::Ldu;
        lc.size = 3;
        lc.ra = calleeUsed[i];
        lc.rb = REG_ZERO;
        lc.rc = REG_SP;
        lc.imm = (int64_t)calleeSaveOffset(hasCalls, i);
        builder.emit(lc);
    }

    for (std::size_t i = 0; i < floatCalleeUsed.size(); ++i)
    {
        Insn lc;
        lc.op = Op::Fld;
        lc.size = 2;
        lc.ra = floatCalleeUsed[i];
        lc.rb = REG_ZERO;
        lc.rc = REG_SP;
        lc.imm = (int64_t)floatSaveOffset(hasCalls, calleeUsed.size(), i);
        builder.emit(lc);
    }

    if (frameSize != 0)
    {
        if (frameSize <= 511)
        {
            Insn a;
            a.op = Op::AddI;
            a.size = 2;
            a.ra = REG_SP;
            a.rb = REG_SP;
            a.imm = (int64_t)frameSize;
            builder.emit(a);
        }
        else
        {
            builder.emitLi32(REG_TMP0, frameSize);
            Insn a;
            a.op = Op::Adds;
            a.size = 2;
            a.ra = REG_SP;
            a.rb = REG_SP;
            a.rc = REG_TMP0;
            builder.emit(a);
        }
    }
}

} // namespace abi
} // namespace dsc
