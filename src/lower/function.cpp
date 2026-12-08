#include "lower/lowerer.h"
#include "dsc/abi.h"
#include "dsc/regalloc.h"

namespace dsc
{

uint32_t Lowerer::allocSlot(uint32_t size, uint32_t align)
{
    uint32_t a = std::max<uint32_t>(align, 4);
    frameEnd_ = alignUp(frameEnd_, a);
    uint32_t off = frameEnd_;
    frameEnd_ += alignUp(size, 4);
    return off;
}

void Lowerer::allocateRegisters(LLVMValueRef fn)
{
    params_.clear();
    unsigned np = LLVMCountParams(fn);
    for (unsigned i = 0; i < np; ++i)
        params_.push_back(LLVMGetParam(fn, i));

    RegAllocHooks hooks;
    hooks.isTailCall = [this](LLVMValueRef v) { return isTailCall(v); };
    hooks.icmpOnlyFeedsBranches = [this](LLVMValueRef v) {
        return icmpOnlyFeedsBranches(v);
    };
    RegAllocResult r = dsc::allocateRegisters(fn, params_, hooks);
    regOf_ = std::move(r.regOf);
    calleeUsed_ = std::move(r.calleeUsed);
    floatRegOf_ = std::move(r.floatRegOf);
    floatCalleeUsed_ = std::move(r.floatCalleeUsed);
    hasCalls_ = r.hasCalls;
}

void Lowerer::emitRestoreFrame()
{
    abi::emitEpilogue(ax_, frameSize_, hasCalls_, calleeUsed_,
                      floatCalleeUsed_);
}

// Le slot temporaire de constantes (float/i64) n'est necessaire que si la
// fonction manipule un type float ou un entier > 32 bits. Sans ce test,
// chaque fonction reserve 8 octets de frame, meme une feuille entiere comme
// `int f(int i) { return a[i]; }`.
static bool typeNeedsConstTmp(LLVMTypeRef t)
{
    return isFloat(t) || (isInt(t) && intBits(t) > 32);
}

static bool functionNeedsConstTmp(LLVMValueRef fn)
{
    LLVMTypeRef ft = LLVMGetElementType(LLVMTypeOf(fn));
    if (typeNeedsConstTmp(LLVMGetReturnType(ft)))
        return true;

    unsigned np = LLVMCountParamTypes(ft);
    std::vector<LLVMTypeRef> pts(np);
    if (np)
        LLVMGetParamTypes(ft, pts.data());
    for (LLVMTypeRef t : pts)
        if (typeNeedsConstTmp(t))
            return true;

    for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(fn); bb;
         bb = LLVMGetNextBasicBlock(bb))
    {
        for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst;
             inst = LLVMGetNextInstruction(inst))
        {
            if (typeNeedsConstTmp(LLVMTypeOf(inst)))
                return true;
            unsigned n = LLVMGetNumOperands(inst);
            for (unsigned i = 0; i < n; ++i)
            {
                LLVMValueRef op = LLVMGetOperand(inst, i);
                if (typeNeedsConstTmp(LLVMTypeOf(op)))
                    return true;
            }
        }
    }
    return false;
}

void Lowerer::assignSlots(LLVMValueRef fn)
{
    slots_.clear();
    allocaOff_.clear();
    // [0]=lr (si la fonction appelle), puis les callee-saved sauvegardes
    // (8 octets par registre pour supporter les valeurs i64).
    frameEnd_ = abi::saveAreaEnd(hasCalls_, calleeUsed_.size(),
                                 floatCalleeUsed_.size());
    constTmpOff_ = 0;
    if (functionNeedsConstTmp(fn))
        constTmpOff_ = allocSlot(8, 8);

    auto makeSlot = [&](LLVMTypeRef t) {
        uint32_t sz = typeSize(t);
        uint32_t al = typeAlign(t);
        return Slot{allocSlot(sz, al), sz};
    };

    for (LLVMValueRef p : params_)
    {
        bool isF = isFloat(LLVMTypeOf(p));
        bool hasReg = isF ? floatRegOf_.count(p) != 0 : regOf_.count(p) != 0;
        if (!hasReg)
            slots_[p] = makeSlot(LLVMTypeOf(p));
    }

    // Les copies phi sont realisees par une copie parallele en registres
    // (avec un temporaire reserve pour casser les cycles) : aucun slot de
    // staging memoire n'est necessaire.
    for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(fn); bb;
         bb = LLVMGetNextBasicBlock(bb))
    {
        for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst;
             inst = LLVMGetNextInstruction(inst))
        {
            LLVMOpcode op = LLVMGetInstructionOpcode(inst);
            if (op == LLVMAlloca)
            {
                LLVMTypeRef at = LLVMGetAllocatedType(inst);
                uint64_t count = 1;
                if (LLVMGetNumOperands(inst) >= 1)
                {
                    LLVMValueRef cnt = LLVMGetOperand(inst, 0);
                    if (LLVMGetValueKind(cnt) == LLVMConstantIntValueKind)
                        count = LLVMConstIntGetZExtValue(cnt);
                    else
                        fail("alloca dynamique non supporte");
                }
                uint32_t sz = typeSize(at) * (uint32_t)count;
                uint32_t a = std::max<uint32_t>(4, typeAlign(at));
                frameEnd_ = alignUp(frameEnd_, a);
                uint32_t obj = frameEnd_;
                frameEnd_ += std::max<uint32_t>(sz, 1);
                allocaOff_[inst] = obj;
                if (!regOf_.count(inst))
                    slots_[inst] = makeSlot(LLVMTypeOf(inst));
            }
            else if (op == LLVMPHI)
            {
                bool isF = isFloat(LLVMTypeOf(inst));
                bool hasReg = isF ? floatRegOf_.count(inst) != 0
                                  : regOf_.count(inst) != 0;
                if (!hasReg)
                    slots_[inst] = makeSlot(LLVMTypeOf(inst));
            }
            else if (!isVoid(LLVMTypeOf(inst)))
            {
                bool isF = isFloat(LLVMTypeOf(inst));
                bool hasReg = isF ? floatRegOf_.count(inst) != 0
                                  : regOf_.count(inst) != 0;
                if (!hasReg)
                    slots_[inst] = makeSlot(LLVMTypeOf(inst));
            }
        }
    }
}

void Lowerer::emitFunction(LLVMValueRef fn)
{
    curFn_ = fn;
    std::string name = valueName(fn);
    if (name.empty())
        fail("fonction sans nom");
    if (!LLVMGetFirstBasicBlock(fn))
        return; // declaration

    allocateRegisters(fn);
    assignSlots(fn);
    prog_.markNamed(name);
    epilogue_ = prog_.newLabel();

    for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(fn); bb;
         bb = LLVMGetNextBasicBlock(bb))
        bbLabel_[bb] = prog_.newLabel();

    uint32_t frameSize = abi::frameSize(frameEnd_, hasCalls_,
                                        calleeUsed_.size(),
                                        floatCalleeUsed_.size());
    frameSize_ = frameSize;

    // Prologue ABI : SP -= frameSize ; sauvegarde LR et callee-saved.
    abi::emitPrologue(ax_, frameSize, hasCalls_, calleeUsed_,
                      floatCalleeUsed_);

    // Arguments -> emplacements. Les entiers et les floats ont des
    // compteurs de registres separes (a0..a7 / v0..v7).
    int intArg = 0;
    int floatArg = 0;
    for (LLVMValueRef p : params_)
    {
        if (isFloat(LLVMTypeOf(p)))
        {
            if (floatArg >= abi::kArgCount)
                fail("plus de 8 parametres float dans " + name);
            storeFloatResult(p, floatArg++);
        }
        else
        {
            if (intArg >= abi::kArgCount)
                fail("plus de 8 parametres entiers dans " + name);
            storeResult(p, abi::argReg(intArg++));
        }
    }

    // Corps.
    for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(fn); bb;
         bb = LLVMGetNextBasicBlock(bb))
    {
        if (bb == LLVMGetFirstBasicBlock(fn))
            prog_.markEntry(bbLabel_[bb]);
        else
            prog_.mark(bbLabel_[bb]);
        for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst;
             inst = LLVMGetNextInstruction(inst))
            emitInstruction(inst, bb);
    }

    // Epilogue.
    prog_.mark(epilogue_);
    emitRestoreFrame();

    Insn ret;
    ret.op = Op::JumpR;
    ret.rb = abi::kLinkReg;
    prog_.emit(ret);
}

void Lowerer::emitConstBytes(LLVMValueRef c, LLVMTypeRef t, std::vector<uint8_t> &out)
{
    LLVMValueKind k = LLVMGetValueKind(c);
    uint32_t sz = typeSize(t);

    if (k == LLVMConstantFPValueKind)
    {
        if (!isFloat(t))
            fail("constante globale double non supportee");
        int loses = 0;
        double d = LLVMConstRealGetDouble(c, &loses);
        float f = (float)d;
        uint32_t bits = 0;
        std::memcpy(&bits, &f, sizeof(bits));
        for (uint32_t i = 0; i < sz; ++i)
            out.push_back((uint8_t)((bits >> (8 * i)) & 0xFF));
        return;
    }
    if (k == LLVMConstantIntValueKind)
    {
        uint64_t v = LLVMConstIntGetZExtValue(c);
        for (uint32_t i = 0; i < sz; ++i)
            out.push_back((uint8_t)((v >> (8 * i)) & 0xFF));
        return;
    }
    if (k == LLVMConstantAggregateZeroValueKind ||
        k == LLVMUndefValueValueKind || k == LLVMPoisonValueValueKind ||
        k == LLVMConstantPointerNullValueKind)
    {
        out.insert(out.end(), sz, 0);
        return;
    }
    if (k == LLVMConstantDataArrayValueKind)
    {
        size_t len = 0;
        const char *data = LLVMGetAsString(c, &len);
        if (data)
        {
            out.insert(out.end(), data, data + len);
            return;
        }
    }
    if (k == LLVMConstantArrayValueKind ||
        k == LLVMConstantStructValueKind)
    {
        unsigned n = (unsigned)LLVMGetNumOperands(c);
        if (k == LLVMConstantStructValueKind)
        {
            for (unsigned i = 0; i < n; ++i)
            {
                uint32_t off = structFieldOffset(t, i);
                LLVMTypeRef ft = LLVMStructGetTypeAtIndex(t, i);
                while (out.size() < off)
                    out.push_back(0);
                emitConstBytes(LLVMGetOperand(c, i), ft, out);
            }
            while (out.size() < sz)
                out.push_back(0);
        }
        else
        {
            LLVMTypeRef et = LLVMGetElementType(t);
            for (unsigned i = 0; i < n; ++i)
                emitConstBytes(LLVMGetOperand(c, i), et, out);
            while (out.size() < sz)
                out.push_back(0);
        }
        return;
    }

    fail("initialiseur global non supporte (" + valueName(c) + ")");
}

void Lowerer::collectGlobals()
{
    for (LLVMValueRef g = LLVMGetFirstGlobal(mod_); g;
         g = LLVMGetNextGlobal(g))
    {
        std::string n = valueName(g);
        if (n.compare(0, 5, "llvm.") == 0)
            continue;
        LLVMValueRef init = LLVMGetInitializer(g);
        if (!init)
            continue; // declaration externe

        LLVMTypeRef vt = LLVMGlobalGetValueType(g);
        Global gl;
        gl.name = n;
        gl.align = std::max<uint32_t>(1, typeAlign(vt));
        emitConstBytes(init, vt, gl.bytes);
        uint32_t sz = typeSize(vt);
        if (gl.bytes.size() < sz)
            gl.bytes.resize(sz, 0);
        else if (gl.bytes.size() > sz)
            gl.bytes.resize(sz);
        prog_.globals.push_back(std::move(gl));
    }
}

} // namespace dsc
