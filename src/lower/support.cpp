#include "lower/lowerer.h"

#include <llvm-c/Core.h>

#include <stdexcept>
#include <string>

namespace dsc
{

[[noreturn]] void fail(const std::string &msg)
{
    throw std::runtime_error("dsc: " + msg);
}

std::string valueName(LLVMValueRef v)
{
    const char *n = LLVMGetValueName(v);
    if (n && *n)
        return n;
    return "<anonyme>";
}

std::string valueDesc(LLVMValueRef v)
{
    std::string s = valueName(v);
    s += " kind=" + std::to_string((int)LLVMGetValueKind(v));
    if (LLVMGetValueKind(v) == LLVMInstructionValueKind)
    {
        s += " op=" + std::to_string((int)LLVMGetInstructionOpcode(v));
        char *t = LLVMPrintValueToString(v);
        if (t)
        {
            s += " [";
            s += t;
            s += "]";
            LLVMDisposeMessage(t);
        }
    }
    return s;
}

bool isInt(LLVMTypeRef t) { return LLVMGetTypeKind(t) == LLVMIntegerTypeKind; }
bool isFloat(LLVMTypeRef t) { return LLVMGetTypeKind(t) == LLVMFloatTypeKind; }
bool isPtr(LLVMTypeRef t) { return LLVMGetTypeKind(t) == LLVMPointerTypeKind; }
bool isVoid(LLVMTypeRef t) { return LLVMGetTypeKind(t) == LLVMVoidTypeKind; }

unsigned intBits(LLVMTypeRef t) { return LLVMGetIntTypeWidth(t); }
bool isWide(LLVMTypeRef t) { return isInt(t) && intBits(t) > 32; }

uint32_t alignUp(uint32_t v, uint32_t a)
{
    if (a <= 1)
        return v;
    return (v + a - 1) & ~(a - 1);
}

uint32_t typeAlign(LLVMTypeRef t);
uint32_t typeSize(LLVMTypeRef t);

uint32_t structFieldOffset(LLVMTypeRef st, unsigned idx)
{
    bool packed = LLVMIsPackedStruct(st) != 0;
    uint32_t off = 0;
    uint32_t maxAlign = 1;
    unsigned n = LLVMCountStructElementTypes(st);
    for (unsigned i = 0; i < n; ++i)
    {
        LLVMTypeRef ft = LLVMStructGetTypeAtIndex(st, i);
        uint32_t a = packed ? 1 : typeAlign(ft);
        maxAlign = std::max(maxAlign, a);
        off = alignUp(off, a);
        if (i == idx)
            return off;
        off += typeSize(ft);
    }
    if (idx >= n)
        fail("indice de champ de structure hors limites");
    return off;
}

uint32_t typeAlign(LLVMTypeRef t)
{
    switch (LLVMGetTypeKind(t))
    {
    case LLVMIntegerTypeKind:
    {
        uint32_t s = (intBits(t) + 7) / 8;
        if (s == 0)
            s = 1;
        return std::min<uint32_t>(s, 8);
    }
    case LLVMPointerTypeKind:
        return 4;
    case LLVMFloatTypeKind:
        return 4;
    case LLVMDoubleTypeKind:
        fail("double non supporte (float 32 bits uniquement)");
    case LLVMArrayTypeKind:
        return typeAlign(LLVMGetElementType(t));
    case LLVMStructTypeKind:
    {
        if (LLVMIsPackedStruct(t))
            return 1;
        uint32_t a = 1;
        unsigned n = LLVMCountStructElementTypes(t);
        for (unsigned i = 0; i < n; ++i)
            a = std::max(a, typeAlign(LLVMStructGetTypeAtIndex(t, i)));
        return a;
    }
    case LLVMVoidTypeKind:
        return 1;
    default:
        fail("type non supporte pour l'alignement");
    }
}

uint32_t typeSize(LLVMTypeRef t)
{
    switch (LLVMGetTypeKind(t))
    {
    case LLVMIntegerTypeKind:
        return (intBits(t) + 7) / 8;
    case LLVMPointerTypeKind:
        return 4;
    case LLVMFloatTypeKind:
        return 4;
    case LLVMDoubleTypeKind:
        fail("double non supporte (float 32 bits uniquement)");
    case LLVMArrayTypeKind:
        return LLVMGetArrayLength(t) * typeSize(LLVMGetElementType(t));
    case LLVMStructTypeKind:
    {
        bool packed = LLVMIsPackedStruct(t) != 0;
        uint32_t off = 0;
        uint32_t maxAlign = 1;
        unsigned n = LLVMCountStructElementTypes(t);
        for (unsigned i = 0; i < n; ++i)
        {
            LLVMTypeRef ft = LLVMStructGetTypeAtIndex(t, i);
            uint32_t a = packed ? 1 : typeAlign(ft);
            maxAlign = std::max(maxAlign, a);
            off = alignUp(off, a);
            off += typeSize(ft);
        }
        return alignUp(off, packed ? 1 : maxAlign);
    }
    case LLVMVoidTypeKind:
        return 0;
    default:
        fail("type non supporte pour la taille");
    }
}

int memSizeCode(LLVMTypeRef t)
{
    if (!isInt(t))
    {
        if (isPtr(t) || isFloat(t))
            return 2; // .l
        fail("acces memoire sur un type non entier");
    }
    unsigned bits = intBits(t);
    if (bits <= 8)
        return 0; // .b
    if (bits <= 16)
        return 1; // .w
    if (bits <= 32)
        return 2; // .l
    if (bits <= 64)
        return 3; // .q
    fail("acces memoire > 64 bits non supporte");
}

std::string globalName(LLVMValueRef v)
{
    std::string n = valueName(v);
    if (n.empty() || n == "<anonyme>")
        fail("valeur globale sans nom");
    return n;
}

} // namespace dsc
