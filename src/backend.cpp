#include "dsc.h"

#include <llvm-c/BitReader.h>
#include <llvm-c/Core.h>

#include <algorithm>
#include <cstdio>
#include <cstring>
#include <functional>
#include <map>
#include <set>
#include <sstream>
#include <stdexcept>
#include <unordered_map>
#include <vector>

namespace dsc
{

namespace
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
        if (isPtr(t))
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

// ---------------------------------------------------------------------------
// Lowerer
// ---------------------------------------------------------------------------

class Lowerer
{
public:
    Lowerer(LLVMModuleRef mod, Program &prog) : mod_(mod), prog_(prog) {}

    void run(uint32_t stackTop);

private:
    struct Slot
    {
        uint32_t off = 0;
        uint32_t size = 4;
    };

    LLVMModuleRef mod_;
    Program &prog_;
    uint32_t stackTop_ = STACK_TOP;

    std::unordered_map<LLVMValueRef, Slot> slots_;
    // Registre physique alloue a une valeur SSA (absent = valeur en pile).
    std::unordered_map<LLVMValueRef, int> regOf_;
    // Registres callee-saved (s0..s10) utilises par la fonction courante.
    std::vector<int> calleeUsed_;
    bool hasCalls_ = false;
    uint32_t frameSize_ = 0;
    uint32_t constTmpOff_ = 0;
    std::unordered_map<LLVMValueRef, Slot> phiTmp_;
    std::unordered_map<LLVMValueRef, uint32_t> allocaOff_;
    std::map<LLVMBasicBlockRef, int> bbLabel_;
    std::vector<LLVMValueRef> params_;
    uint32_t frameEnd_ = 8;
    int epilogue_ = -1;
    LLVMValueRef curFn_ = nullptr;

    // -- utilitaires de frame -------------------------------------------------

    uint32_t allocSlot(uint32_t size = 4, uint32_t align = 4)
    {
        uint32_t a = std::max<uint32_t>(align, 4);
        frameEnd_ = alignUp(frameEnd_, a);
        uint32_t off = frameEnd_;
        frameEnd_ += alignUp(size, 4);
        return off;
    }

    void emitAddrOfFrame(int dst, uint32_t off)
    {
        if (off < 512)
        {
            Insn i;
            i.op = Op::AddI;
            i.size = 2;
            i.ra = dst;
            i.rb = REG_SP;
            i.imm = (int64_t)off;
            prog_.emit(i);
        }
        else
        {
            int tmp = (dst == REG_TMP0) ? REG_TMP0 + 1 : REG_TMP0;
            prog_.emitLi32(tmp, off);
            Insn i;
            i.op = Op::Adds;
            i.size = 2;
            i.ra = dst;
            i.rb = REG_SP;
            i.rc = tmp;
            prog_.emit(i);
        }
    }

    void storeRegToSlot(int reg, uint32_t off, uint32_t size = 4, bool local = false)
    {
        Insn i;
        i.op = Op::St;
        i.size = (size >= 8) ? 3 : 2;
        i.rb = reg;
        i.rc = REG_SP;
        i.imm = (int64_t)off;
        i.frameOff = (int)off;
        i.frameLocal = local;
        prog_.emit(i);
    }

    void loadSlotToReg(int reg, uint32_t off, uint32_t size = 4, bool local = false)
    {
        Insn i;
        i.op = Op::Ldu;
        i.size = (size >= 8) ? 3 : 2;
        i.ra = reg;
        i.rb = REG_ZERO;
        i.rc = REG_SP;
        i.imm = (int64_t)off;
        i.frameOff = (int)off;
        i.frameLocal = local;
        prog_.emit(i);
    }

    void emitMove(int dst, int src, bool wide = false)
    {
        if (dst == src)
            return;
        Insn m;
        m.op = wide ? Op::Add : Op::Adds;
        m.size = wide ? 3 : 2;
        m.ra = dst;
        m.rb = src;
        m.rc = REG_ZERO;
        prog_.emit(m);
    }

    // Allocation de registres par intervalles de vie, sur r7..r15.
    // Les valeurs dont l'intervalle traverse un appel sont laissees en pile
    // (l'appele peut ecraser les registres temporaires).
    void allocateRegisters(LLVMValueRef fn)
    {
        regOf_.clear();
        calleeUsed_.clear();

        params_.clear();
        unsigned np = LLVMCountParams(fn);
        for (unsigned i = 0; i < np; ++i)
            params_.push_back(LLVMGetParam(fn, i));

        std::unordered_map<LLVMBasicBlockRef, int> bbStart;
        std::unordered_map<LLVMBasicBlockRef, int> bbEnd;
        std::unordered_map<LLVMValueRef, int> defPos;
        std::unordered_map<LLVMValueRef, int> lastUse;
        std::vector<int> callPos;

        int pos = 0;
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(fn); bb;
             bb = LLVMGetNextBasicBlock(bb))
        {
            bbStart[bb] = pos;
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst;
                 inst = LLVMGetNextInstruction(inst))
            {
                LLVMOpcode op = LLVMGetInstructionOpcode(inst);
                if (op == LLVMPHI || !isVoid(LLVMTypeOf(inst)))
                    defPos[inst] = pos;

                int n = LLVMGetNumOperands(inst);
                for (int i = 0; i < n; ++i)
                {
                    LLVMValueRef o = LLVMGetOperand(inst, i);
                    auto it = defPos.find(o);
                    if (it != defPos.end())
                    {
                        auto lu = lastUse.find(o);
                        if (lu == lastUse.end() || lu->second < pos)
                            lastUse[o] = pos;
                    }
                    else if (LLVMGetValueKind(o) == LLVMArgumentValueKind)
                    {
                        auto lu = lastUse.find(o);
                        if (lu == lastUse.end() || lu->second < pos)
                            lastUse[o] = pos;
                    }
                }
                if (op == LLVMCall && !isTailCall(inst))
                    callPos.push_back(pos);
                ++pos;
            }
            bbEnd[bb] = pos;
        }

        // Les operandes d'un icmp utilise uniquement comme condition de `br`
        // sont lus par emitCondBr au niveau du branchement, pas au niveau de
        // l'icmp. Etendre leur derniere utilisation jusqu'au terminateur pour
        // que l'allocateur ne reutilise pas leur registre entre-temps.
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(fn); bb;
             bb = LLVMGetNextBasicBlock(bb))
        {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst;
                 inst = LLVMGetNextInstruction(inst))
            {
                if (LLVMGetInstructionOpcode(inst) != LLVMICmp)
                    continue;
                if (!icmpOnlyFeedsBranches(inst))
                    continue;
                int u = bbEnd[bb] - 1;
                int n = LLVMGetNumOperands(inst);
                for (int i = 0; i < n; ++i)
                {
                    LLVMValueRef o = LLVMGetOperand(inst, i);
                    if (!defPos.count(o) &&
                        LLVMGetValueKind(o) != LLVMArgumentValueKind)
                        continue;
                    auto it = lastUse.find(o);
                    if (it == lastUse.end() || it->second < u)
                        lastUse[o] = u;
                }
            }
        }

        // -- liveness SSA sur le CFG --------------------------------------
        // Les intervalles lineaires [def, derniere utilisation] ne suffisent
        // pas pour les valeurs definies hors d'une boucle et utilisees
        // dedans : apres la derniere utilisation textuelle, la valeur doit
        // rester vivante jusqu'a la fin de la boucle (arete arriere). On
        // calcule donc live-in/live-out par bloc et on etend les intervalles.
        std::unordered_map<LLVMBasicBlockRef, std::set<LLVMValueRef>> useSet;
        std::unordered_map<LLVMBasicBlockRef, std::set<LLVMValueRef>> defSet;
        std::unordered_map<LLVMBasicBlockRef, std::set<LLVMValueRef>> edgeUse;
        std::unordered_map<LLVMBasicBlockRef, std::set<LLVMValueRef>> liveIn;
        std::unordered_map<LLVMBasicBlockRef, std::set<LLVMValueRef>> liveOut;

        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(fn); bb;
             bb = LLVMGetNextBasicBlock(bb))
        {
            std::set<LLVMValueRef> defined;
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst;
                 inst = LLVMGetNextInstruction(inst))
            {
                LLVMOpcode op = LLVMGetInstructionOpcode(inst);
                int n = LLVMGetNumOperands(inst);
                if (op == LLVMPHI)
                {
                    // Les valeurs entrantes sont utilisees sur l'arete du
                    // predecesseur, pas dans le bloc du phi.
                    for (int i = 0; i < n; ++i)
                    {
                        LLVMValueRef v = LLVMGetOperand(inst, i);
                        LLVMBasicBlockRef pred =
                            LLVMGetIncomingBlock(inst, (unsigned)i);
                        edgeUse[pred].insert(v);
                    }
                    defSet[bb].insert(inst);
                    defined.insert(inst);
                    continue;
                }
                for (int i = 0; i < n; ++i)
                {
                    LLVMValueRef v = LLVMGetOperand(inst, i);
                    if (LLVMGetValueKind(v) == LLVMArgumentValueKind ||
                        (LLVMGetValueKind(v) == LLVMInstructionValueKind &&
                         !defined.count(v) && !defSet[bb].count(v)))
                        useSet[bb].insert(v);
                }
                if (!isVoid(LLVMTypeOf(inst)))
                {
                    defSet[bb].insert(inst);
                    defined.insert(inst);
                }
            }
        }

        bool livenessChanged = true;
        while (livenessChanged)
        {
            livenessChanged = false;
            for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(fn); bb;
                 bb = LLVMGetNextBasicBlock(bb))
            {
                std::set<LLVMValueRef> out = edgeUse[bb];
                LLVMValueRef term = LLVMGetBasicBlockTerminator(bb);
                unsigned ns = term ? LLVMGetNumSuccessors(term) : 0;
                for (unsigned i = 0; i < ns; ++i)
                {
                    LLVMBasicBlockRef succ = LLVMGetSuccessor(term, i);
                    out.insert(liveIn[succ].begin(), liveIn[succ].end());
                }
                std::set<LLVMValueRef> in = useSet[bb];
                for (LLVMValueRef v : out)
                    if (!defSet[bb].count(v))
                        in.insert(v);

                if (in != liveIn[bb] || out != liveOut[bb])
                {
                    liveIn[bb] = in;
                    liveOut[bb] = out;
                    livenessChanged = true;
                }
            }
        }

        auto extendInterval = [&](LLVMValueRef v, int &start, int &end) {
            for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(fn); bb;
                 bb = LLVMGetNextBasicBlock(bb))
            {
                auto in = liveIn.find(bb);
                if (in != liveIn.end() && in->second.count(v) &&
                    bbStart[bb] < start)
                    start = bbStart[bb];
                auto out = liveOut.find(bb);
                if (out != liveOut.end() && out->second.count(v) &&
                    bbEnd[bb] > end)
                    end = bbEnd[bb];
            }
        };

        // Une valeur entrante de phi est utilisee sur l'arete du predecesseur.
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(fn); bb;
             bb = LLVMGetNextBasicBlock(bb))
        {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst;
                 inst = LLVMGetNextInstruction(inst))
            {
                if (LLVMGetInstructionOpcode(inst) != LLVMPHI)
                    break;
                unsigned n = LLVMCountIncoming(inst);
                for (unsigned i = 0; i < n; ++i)
                {
                    LLVMValueRef v = LLVMGetIncomingValue(inst, i);
                    LLVMBasicBlockRef pred = LLVMGetIncomingBlock(inst, i);
                    int u = bbEnd[pred];
                    auto lu = lastUse.find(v);
                    if (lu == lastUse.end() || lu->second < u)
                        lastUse[v] = u;
                }
            }
        }

        struct Interval
        {
            LLVMValueRef v;
            int start;
            int end;
            int reg;
            bool crosses;
        };
        std::vector<Interval> ivs;

        for (unsigned i = 0; i < params_.size(); ++i)
        {
            LLVMValueRef p = params_[i];
            auto lu = lastUse.find(p);
            if (lu == lastUse.end())
                continue;
            // Un parametre est vivant des l'entree (avant la premiere
            // instruction) : start=-1 pour qu'un appel en position 0 soit
            // bien considere comme traversant.
            int start = -1;
            int end = lu->second;
            extendInterval(p, start, end);
            if (start > -1)
                start = -1;
            ivs.push_back(Interval{p, start, end, -1, false});
        }

        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(fn); bb;
             bb = LLVMGetNextBasicBlock(bb))
        {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst;
                 inst = LLVMGetNextInstruction(inst))
            {
                LLVMOpcode op = LLVMGetInstructionOpcode(inst);
                auto dp = defPos.find(inst);
                if (dp == defPos.end())
                    continue;
                auto lu = lastUse.find(inst);
                if (lu == lastUse.end())
                    continue;

                if (op == LLVMPHI)
                {
                    // Un phi est ecrit sur chacune de ses aretes entrantes.
                    // Son intervalle couvre le bloc et toutes ces aretes, y
                    // compris les aretes arriere des boucles.
                    int start = bbStart[bb];
                    int end = lu->second;
                    unsigned n = LLVMCountIncoming(inst);
                    for (unsigned e = 0; e < n; ++e)
                    {
                        LLVMBasicBlockRef pred = LLVMGetIncomingBlock(inst, e);
                        int u = bbEnd[pred];
                        if (u > end)
                            end = u;
                    }
                    if (end < start)
                        end = start;
                    extendInterval(inst, start, end);
                    ivs.push_back(Interval{inst, start, end, -1, false});
                    continue;
                }

                int start = dp->second;
                int end = lu->second;
                extendInterval(inst, start, end);
                ivs.push_back(Interval{inst, start, end, -1, false});
            }
        }

        hasCalls_ = !callPos.empty();

        for (Interval &iv : ivs)
        {
            for (int p : callPos)
            {
                if (iv.start < p && p < iv.end)
                {
                    iv.crosses = true;
                    break;
                }
            }
        }

        std::sort(ivs.begin(), ivs.end(), [](const Interval &a, const Interval &b) {
            if (a.start != b.start)
                return a.start < b.start;
            if (a.crosses != b.crosses)
                return a.crosses; // priorite aux valeurs inter-appels
            return a.end < b.end;
        });

        std::vector<Interval *> active;
        for (Interval &iv : ivs)
        {
            active.erase(std::remove_if(active.begin(), active.end(),
                                        [&](Interval *a) {
                                            return a->end < iv.start;
                                        }),
                         active.end());
            bool used[64] = {false};
            for (Interval *a : active)
                used[a->reg] = true;
            int chosen = -1;
            auto pick = [&](int first, int last) {
                for (int r = first; r <= last; ++r)
                    if (!used[r])
                        return r;
                return -1;
            };
            if (iv.crosses)
            {
                chosen = pick(REG_CALLEE_FIRST, REG_CALLEE_LAST);
            }
            else
            {
                chosen = pick(REG_CALLER_FIRST, REG_CALLER_LAST);
                if (chosen < 0)
                    chosen = pick(REG_CALLEE_FIRST, REG_CALLEE_LAST);
            }
            if (chosen >= 0)
            {
                iv.reg = chosen;
                regOf_[iv.v] = chosen;
                active.push_back(&iv);
            }
        }

        // -- coalescence avec le registre de retour -----------------------
        // Si la valeur de retour (ou le phi qui l'alimente) n'est utilisee
        // que par des `ret`, on l'affecte directement a a0. Le producteur
        // est alors calcule dans a0 et les copies phi/retour disparaissent.
        // On ne le fait pas si la valeur traverse un appel (a0 serait
        // ecrase).
        std::unordered_map<LLVMValueRef, const Interval *> ivOf;
        for (Interval &iv : ivs)
            ivOf[iv.v] = &iv;

        auto useCount = [](LLVMValueRef v) {
            unsigned n = 0;
            for (LLVMUseRef u = LLVMGetFirstUse(v); u; u = LLVMGetNextUse(u))
                ++n;
            return n;
        };
        auto canForceRet = [&](LLVMValueRef v) {
            if (LLVMGetValueKind(v) != LLVMInstructionValueKind)
                return false;
            auto it = ivOf.find(v);
            return it != ivOf.end() && !it->second->crosses;
        };

        std::unordered_map<LLVMValueRef, bool> forcedRet;
        auto forceRet = [&](LLVMValueRef v) {
            if (!canForceRet(v))
                return false;
            forcedRet[v] = true;
            return true;
        };
        // Force v dans a0, puis eventuellement un seul operande produit par
        // une instruction a usage unique (pour calculer directement dans a0).
        auto forceRetChain = [&](LLVMValueRef v) {
            if (!forceRet(v))
                return;
            LLVMOpcode op = LLVMGetInstructionOpcode(v);
            if (op == LLVMCall || op == LLVMPHI)
                return;
            int n = LLVMGetNumOperands(v);
            for (int i = 0; i < n; ++i)
            {
                LLVMValueRef w = LLVMGetOperand(v, i);
                if (LLVMGetValueKind(w) != LLVMInstructionValueKind)
                    continue;
                if (useCount(w) != 1)
                    continue;
                if (LLVMGetInstructionOpcode(w) == LLVMPHI)
                    continue;
                if (forceRet(w))
                    break;
            }
        };

        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(fn); bb;
             bb = LLVMGetNextBasicBlock(bb))
        {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst;
                 inst = LLVMGetNextInstruction(inst))
            {
                if (LLVMGetInstructionOpcode(inst) != LLVMRet)
                    continue;
                if (LLVMGetNumOperands(inst) == 0)
                    continue;
                LLVMValueRef v = LLVMGetOperand(inst, 0);
                if (LLVMGetValueKind(v) != LLVMInstructionValueKind)
                    continue;

                if (LLVMGetInstructionOpcode(v) == LLVMPHI)
                {
                    // Phi uniquement utilise par des ret : forcer le phi et
                    // ses valeurs entrantes a usage unique.
                    bool onlyRet = true;
                    for (LLVMUseRef u = LLVMGetFirstUse(v); u;
                         u = LLVMGetNextUse(u))
                    {
                        LLVMValueRef user = LLVMGetUser(u);
                        if (LLVMGetValueKind(user) != LLVMInstructionValueKind ||
                            LLVMGetInstructionOpcode(user) != LLVMRet)
                        {
                            onlyRet = false;
                            break;
                        }
                    }
                    if (!onlyRet || !forceRet(v))
                        continue;
                    unsigned ni = LLVMCountIncoming(v);
                    for (unsigned i = 0; i < ni; ++i)
                    {
                        LLVMValueRef w = LLVMGetIncomingValue(v, i);
                        if (LLVMGetValueKind(w) != LLVMInstructionValueKind)
                            continue;
                        if (useCount(w) != 1)
                            continue;
                        forceRetChain(w);
                    }
                }
                else if (useCount(v) == 1)
                {
                    forceRetChain(v);
                }
            }
        }

        // -- coalescence avec les registres d'arguments --------------------
        // Une valeur temporaire utilisee une seule fois comme argument d'un
        // appel peut etre calculee directement dans a0..a7, ce qui supprime
        // la copie de passage d'argument (ex. `add a0, s0, -1`).
        std::unordered_map<LLVMValueRef, int> forcedArg;
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(fn); bb;
             bb = LLVMGetNextBasicBlock(bb))
        {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst;
                 inst = LLVMGetNextInstruction(inst))
            {
                if (LLVMGetInstructionOpcode(inst) != LLVMCall)
                    continue;
                if (isTailCall(inst))
                    continue;
                int nargs = LLVMGetNumOperands(inst) - 1;
                if (nargs > 8)
                    nargs = 8;
                for (int i = 0; i < nargs; ++i)
                {
                    LLVMValueRef w = LLVMGetOperand(inst, i);
                    if (LLVMGetValueKind(w) != LLVMInstructionValueKind)
                        continue;
                    if (LLVMGetInstructionOpcode(w) == LLVMPHI)
                        continue;
                    if (useCount(w) != 1)
                        continue;
                    auto it = ivOf.find(w);
                    if (it == ivOf.end() || it->second->crosses)
                        continue;
                    forcedArg[w] = REG_ARG0 + i;
                }
            }
        }

        for (const auto &kv : forcedRet)
            regOf_[kv.first] = REG_RET;
        for (const auto &kv : forcedArg)
            regOf_[kv.first] = kv.second;

        // Registres callee-saved a sauvegarder/restaurer.
        bool usedCallee[32] = {false};
        for (const auto &kv : regOf_)
            if (kv.second >= REG_CALLEE_FIRST && kv.second <= REG_CALLEE_LAST)
                usedCallee[kv.second] = true;
        for (int r = REG_CALLEE_FIRST; r <= REG_CALLEE_LAST; ++r)
            if (usedCallee[r])
                calleeUsed_.push_back(r);
    }

    void storeResult(LLVMValueRef inst, int reg)
    {
        auto rit = regOf_.find(inst);
        if (rit != regOf_.end())
        {
            emitMove(rit->second, reg, isWide(LLVMTypeOf(inst)));
            return;
        }
        auto it = slots_.find(inst);
        if (it == slots_.end())
            fail("valeur sans emplacement (store): " + valueDesc(inst));
        storeRegToSlot(reg, it->second.off, it->second.size);
    }

    int regFor(LLVMValueRef v) const
    {
        auto it = regOf_.find(v);
        return it == regOf_.end() ? -1 : it->second;
    }

    // Retourne un registre contenant la valeur v : le registre alloue s'il
    // existe, sinon un scratch dans lequel la valeur est materialisee.
    int loadOperand(LLVMValueRef v, int scratch)
    {
        int r = regFor(v);
        if (r >= 0)
            return r;

        LLVMValueKind k = LLVMGetValueKind(v);
        if (k == LLVMConstantIntValueKind)
        {
            LLVMTypeRef t = LLVMTypeOf(v);
            if (isInt(t) && intBits(t) <= 32 &&
                LLVMConstIntGetZExtValue(v) == 0)
                return REG_ZERO;
        }
        if (k == LLVMConstantPointerNullValueKind ||
            k == LLVMUndefValueValueKind || k == LLVMPoisonValueValueKind)
            return REG_ZERO;

        loadValue(v, scratch);
        return scratch;
    }

    // Registre de destination : registre alloue pour le resultat, sinon scratch.
    int resultReg(LLVMValueRef inst, int scratch)
    {
        int r = regFor(inst);
        return r >= 0 ? r : scratch;
    }

    void addConstToReg(int dst, int base, int64_t value)
    {
        if (value == 0)
        {
            if (dst != base)
            {
                Insn i;
                i.op = Op::Adds;
                i.size = 2;
                i.ra = dst;
                i.rb = base;
                i.rc = REG_ZERO;
                prog_.emit(i);
            }
            return;
        }
        if (value >= -(1 << 9) && value < (1 << 9))
        {
            Insn i;
            i.op = Op::AddI;
            i.size = 2;
            i.ra = dst;
            i.rb = base;
            i.imm = value;
            prog_.emit(i);
            return;
        }
        int tmp = REG_TMP0;
        while (tmp == dst || tmp == base)
            ++tmp;
        prog_.emitLi32(tmp, value);
        Insn i;
        i.op = Op::Adds;
        i.size = 2;
        i.ra = dst;
        i.rb = base;
        i.rc = tmp;
        prog_.emit(i);
    }

    // -- chargement de valeurs ------------------------------------------------

    void emitLi64(int dst, uint64_t v)
    {
        if (v <= 0xFFFFFFFFULL)
        {
            prog_.emitLi32(dst, (uint32_t)v);
            return;
        }

        // Utilise uniquement t4/t5 pour ne pas ecraser t0..t3, qui peuvent
        // contenir des operandes vivants au moment du chargement.
        int t = REG_ASM_TMP;
        int s = REG_ASM_TMP + 1;
        auto raw = [&](uint32_t x) {
            int32_t sx = (int32_t)x;
            if (sx >= -(1 << 18) && sx < (1 << 18))
            {
                Insn m;
                m.op = Op::Movei;
                m.ra = t;
                m.imm = sx;
                prog_.emit(m);
                return;
            }
            Insn m;
            m.op = Op::Movei;
            m.ra = t;
            m.imm = (x >> 16) & 0xFFFF;
            prog_.emit(m);
            m.ra = s;
            m.imm = 16;
            prog_.emit(m);
            Insn l;
            l.op = Op::Lsl;
            l.ra = t;
            l.rb = t;
            l.rc = s;
            prog_.emit(l);
            m.ra = s;
            m.imm = x & 0xFFFF;
            prog_.emit(m);
            Insn a;
            a.op = Op::Adds;
            a.size = 2;
            a.ra = t;
            a.rb = t;
            a.rc = s;
            prog_.emit(a);
        };

        raw((uint32_t)v);
        Insn st;
        st.op = Op::St;
        st.size = 2;
        st.rb = t;
        st.rc = REG_SP;
        st.imm = (int64_t)constTmpOff_;
        st.frameOff = (int)constTmpOff_;
        prog_.emit(st);

        raw((uint32_t)(v >> 32));
        Insn st2;
        st2.op = Op::St;
        st2.size = 2;
        st2.rb = t;
        st2.rc = REG_SP;
        st2.imm = (int64_t)constTmpOff_ + 4;
        st2.frameOff = (int)constTmpOff_ + 4;
        prog_.emit(st2);

        Insn ld;
        ld.op = Op::Ldu;
        ld.size = 3;
        ld.ra = dst;
        ld.rb = REG_ZERO;
        ld.rc = REG_SP;
        ld.imm = (int64_t)constTmpOff_;
        ld.frameOff = (int)constTmpOff_;
        prog_.emit(ld);
    }

    void emitConstInt(int dst, LLVMValueRef c)
    {
        LLVMTypeRef t = LLVMTypeOf(c);
        if (!isInt(t))
            fail("constante non entiere non supportee");
        if (intBits(t) > 32)
        {
            emitLi64(dst, LLVMConstIntGetZExtValue(c));
            return;
        }
        prog_.emitLi32(dst, (uint32_t)LLVMConstIntGetZExtValue(c));
    }

    bool tryConstGEP(LLVMValueRef c, std::string &sym, int64_t &off)
    {
        // Bitcast/pointeur d'un global ou d'une fonction : adresse du symbole.
        if (LLVMGetValueKind(c) == LLVMGlobalVariableValueKind)
        {
            sym = globalName(c);
            off = 0;
            return true;
        }
        if (LLVMGetValueKind(c) == LLVMFunctionValueKind)
        {
            sym = valueName(c);
            off = 0;
            return true;
        }
        if (LLVMGetValueKind(c) != LLVMConstantExprValueKind)
            return false;
        LLVMOpcode op = LLVMGetConstOpcode(c);
        if (op == LLVMBitCast || op == LLVMPtrToInt || op == LLVMIntToPtr)
            return tryConstGEP(LLVMGetOperand(c, 0), sym, off);

        if (op != LLVMGetElementPtr)
            return false;

        LLVMValueRef base = LLVMGetOperand(c, 0);
        if (LLVMGetValueKind(base) == LLVMGlobalVariableValueKind)
        {
            sym = globalName(base);
            off = 0;
        }
        else if (!tryConstGEP(base, sym, off))
        {
            return false;
        }

        LLVMTypeRef cur = LLVMGetElementType(LLVMTypeOf(base));
        int n = LLVMGetNumOperands(c);
        for (int i = 1; i < n; ++i)
        {
            LLVMValueRef idxv = LLVMGetOperand(c, i);
            if (LLVMGetValueKind(idxv) != LLVMConstantIntValueKind)
                return false;
            int64_t idx = (int64_t)LLVMConstIntGetSExtValue(idxv);

            if (i == 1)
            {
                off += idx * (int64_t)typeSize(cur);
                continue;
            }

            switch (LLVMGetTypeKind(cur))
            {
            case LLVMArrayTypeKind:
                cur = LLVMGetElementType(cur);
                off += idx * (int64_t)typeSize(cur);
                break;
            case LLVMStructTypeKind:
                off += (int64_t)structFieldOffset(cur, (unsigned)idx);
                cur = LLVMStructGetTypeAtIndex(cur, (unsigned)idx);
                break;
            case LLVMPointerTypeKind:
                cur = LLVMGetElementType(cur);
                off += idx * (int64_t)typeSize(cur);
                break;
            default:
                return false;
            }
        }
        return true;
    }

    void loadValue(LLVMValueRef v, int reg)
    {
        LLVMValueKind k = LLVMGetValueKind(v);
        if (k == LLVMConstantIntValueKind)
        {
            emitConstInt(reg, v);
            return;
        }
        if (k == LLVMGlobalVariableValueKind)
        {
            prog_.emitLi32Sym(reg, globalName(v), 0);
            return;
        }
        if (k == LLVMFunctionValueKind)
        {
            prog_.emitLi32Sym(reg, valueName(v), 0);
            return;
        }
        if (k == LLVMConstantPointerNullValueKind ||
            k == LLVMUndefValueValueKind || k == LLVMPoisonValueValueKind)
        {
            prog_.emitLi32(reg, 0);
            return;
        }
        if (k == LLVMConstantExprValueKind)
        {
            LLVMOpcode cop = LLVMGetConstOpcode(v);
            LLVMValueRef op0 = LLVMGetOperand(v, 0);
            if ((cop == LLVMIntToPtr || cop == LLVMPtrToInt ||
                 cop == LLVMBitCast) &&
                LLVMGetValueKind(op0) == LLVMConstantIntValueKind)
            {
                LLVMTypeRef ot = LLVMTypeOf(op0);
                if (isInt(ot) && intBits(ot) > 32)
                    emitLi64(reg, LLVMConstIntGetZExtValue(op0));
                else
                    prog_.emitLi32(reg, (uint32_t)LLVMConstIntGetZExtValue(op0));
                return;
            }

            std::string sym;
            int64_t off = 0;
            if (tryConstGEP(v, sym, off))
            {
                prog_.emitLi32Sym(reg, sym, off);
                return;
            }
            fail("expression constante non supportee: " + valueName(v));
        }

        auto rit = regOf_.find(v);
        if (rit != regOf_.end())
        {
            emitMove(reg, rit->second, isWide(LLVMTypeOf(v)));
            return;
        }

        auto it = slots_.find(v);
        if (it == slots_.end())
            fail("valeur sans emplacement (load): " + valueDesc(v));
        loadSlotToReg(reg, it->second.off, it->second.size);
    }

    // -- GEP ------------------------------------------------------------------

    void emitGEP(LLVMValueRef gep, int dst)
    {
        LLVMValueRef base = LLVMGetOperand(gep, 0);
        LLVMTypeRef cur = LLVMGetElementType(LLVMTypeOf(base));

        int n = LLVMGetNumOperands(gep);
        // Cas frequent : base globale et indices tous constants.
        bool allConst = true;
        for (int i = 1; i < n; ++i)
            if (LLVMGetValueKind(LLVMGetOperand(gep, i)) !=
                LLVMConstantIntValueKind)
                allConst = false;

        if (allConst && LLVMGetValueKind(base) == LLVMGlobalVariableValueKind)
        {
            int64_t off = 0;
            for (int i = 1; i < n; ++i)
            {
                int64_t idx = (int64_t)LLVMConstIntGetSExtValue(
                    LLVMGetOperand(gep, i));
                if (i == 1)
                {
                    off += idx * (int64_t)typeSize(cur);
                    continue;
                }
                switch (LLVMGetTypeKind(cur))
                {
                case LLVMArrayTypeKind:
                    cur = LLVMGetElementType(cur);
                    off += idx * (int64_t)typeSize(cur);
                    break;
                case LLVMStructTypeKind:
                    off += (int64_t)structFieldOffset(cur, (unsigned)idx);
                    cur = LLVMStructGetTypeAtIndex(cur, (unsigned)idx);
                    break;
                case LLVMPointerTypeKind:
                    cur = LLVMGetElementType(cur);
                    off += idx * (int64_t)typeSize(cur);
                    break;
                default:
                    fail("GEP constant invalide");
                }
            }
            prog_.emitLi32Sym(dst, globalName(base), off);
            return;
        }

        loadValue(base, dst);

        for (int i = 1; i < n; ++i)
        {
            LLVMValueRef idxv = LLVMGetOperand(gep, i);
            LLVMValueKind k = LLVMGetValueKind(idxv);
            bool isConst = (k == LLVMConstantIntValueKind);
            int64_t idx = isConst
                              ? (int64_t)LLVMConstIntGetSExtValue(idxv)
                              : 0;

            uint32_t elemSize = 1;
            if (i == 1)
            {
                elemSize = typeSize(cur);
                if (isConst)
                {
                    addConstToReg(dst, dst, idx * (int64_t)elemSize);
                    continue;
                }
                loadValue(idxv, REG_SCRATCH0 + 1);
                if (elemSize != 1)
                {
                    if ((elemSize & (elemSize - 1)) == 0)
                    {
                        int sh = 0;
                        uint32_t x = elemSize;
                        while (x > 1) { x >>= 1; ++sh; }
                        Insn mi;
                        mi.op = Op::Movei;
                        mi.ra = REG_TMP0;
                        mi.imm = sh;
                        prog_.emit(mi);
                        Insn l;
                        l.op = Op::Lsl;
                        l.size = 2;
                        l.ra = REG_SCRATCH0 + 1;
                        l.rb = REG_SCRATCH0 + 1;
                        l.rc = REG_TMP0;
                        prog_.emit(l);
                        Insn tr;
                        tr.op = Op::Adds;
                        tr.size = 2;
                        tr.ra = REG_SCRATCH0 + 1;
                        tr.rb = REG_SCRATCH0 + 1;
                        tr.rc = REG_ZERO;
                        prog_.emit(tr);
                    }
                    else
                    {
                        prog_.emitLi32(REG_TMP0, elemSize);
                        Insn m;
                        m.op = Op::Mul;
                        m.size = 2;
                        m.rb = REG_SCRATCH0 + 1;
                        m.rc = REG_TMP0;
                        prog_.emit(m);
                        Insn g;
                        g.op = Op::GetmdP;
                        g.ra = REG_SCRATCH0 + 1;
                        prog_.emit(g);
                    }
                }
                Insn a;
                a.op = Op::Adds;
                a.size = 2;
                a.ra = dst;
                a.rb = dst;
                a.rc = REG_SCRATCH0 + 1;
                prog_.emit(a);
                continue;
            }

            switch (LLVMGetTypeKind(cur))
            {
            case LLVMArrayTypeKind:
                cur = LLVMGetElementType(cur);
                elemSize = typeSize(cur);
                break;
            case LLVMStructTypeKind:
            {
                if (!isConst)
                    fail("indice dynamique dans une structure");
                int64_t off = (int64_t)structFieldOffset(cur, (unsigned)idx);
                addConstToReg(dst, dst, off);
                cur = LLVMStructGetTypeAtIndex(cur, (unsigned)idx);
                continue;
            }
            case LLVMPointerTypeKind:
                cur = LLVMGetElementType(cur);
                elemSize = typeSize(cur);
                break;
            default:
                fail("GEP sur un type non agrege");
            }

            if (isConst)
            {
                addConstToReg(dst, dst, idx * (int64_t)elemSize);
            }
            else
            {
                loadValue(idxv, REG_SCRATCH0 + 1);
                if (elemSize != 1)
                {
                    if ((elemSize & (elemSize - 1)) == 0)
                    {
                        int sh = 0;
                        uint32_t x = elemSize;
                        while (x > 1) { x >>= 1; ++sh; }
                        Insn mi;
                        mi.op = Op::Movei;
                        mi.ra = REG_TMP0;
                        mi.imm = sh;
                        prog_.emit(mi);
                        Insn l;
                        l.op = Op::Lsl;
                        l.size = 2;
                        l.ra = REG_SCRATCH0 + 1;
                        l.rb = REG_SCRATCH0 + 1;
                        l.rc = REG_TMP0;
                        prog_.emit(l);
                        Insn tr;
                        tr.op = Op::Adds;
                        tr.size = 2;
                        tr.ra = REG_SCRATCH0 + 1;
                        tr.rb = REG_SCRATCH0 + 1;
                        tr.rc = REG_ZERO;
                        prog_.emit(tr);
                    }
                    else
                    {
                        prog_.emitLi32(REG_TMP0, elemSize);
                        Insn m;
                        m.op = Op::Mul;
                        m.size = 2;
                        m.rb = REG_SCRATCH0 + 1;
                        m.rc = REG_TMP0;
                        prog_.emit(m);
                        Insn g;
                        g.op = Op::GetmdP;
                        g.ra = REG_SCRATCH0 + 1;
                        prog_.emit(g);
                    }
                }
                Insn a;
                a.op = Op::Adds;
                a.size = 2;
                a.ra = dst;
                a.rb = dst;
                a.rc = REG_SCRATCH0 + 1;
                prog_.emit(a);
            }
        }
    }

    // -- operations -----------------------------------------------------------

    // Decalage 64 bits natif : la VM masque le compteur a 63 bits.
    void emitShift64(int dst, int a, int b, bool left)
    {
        Insn i;
        i.op = left ? Op::Lsl : Op::Lsr;
        i.size = 3;
        i.ra = dst;
        i.rb = a;
        i.rc = b;
        prog_.emit(i);
    }

    void emitAShr(int dst, int src, int amount)
    {
        Insn l;
        l.op = Op::Lsr;
        l.size = 2;
        l.ra = dst;
        l.rb = src;
        l.rc = amount;
        prog_.emit(l);

        Insn s;
        s.op = Op::Slts;
        s.size = 2;
        s.ra = REG_SCRATCH0 + 3; // r10
        s.rb = src;
        s.rc = REG_ZERO;
        prog_.emit(s);

        Insn n;
        n.op = Op::Subs;
        n.size = 2;
        n.ra = REG_SCRATCH0 + 3;
        n.rb = REG_ZERO;
        n.rc = REG_SCRATCH0 + 3;
        prog_.emit(n);

        Insn m;
        m.op = Op::Movei;
        m.ra = REG_SCRATCH0 + 4; // r11
        m.imm = 32;
        prog_.emit(m);

        Insn sh;
        sh.op = Op::Subs;
        sh.size = 2;
        sh.ra = REG_SCRATCH0 + 4;
        sh.rb = REG_SCRATCH0 + 4;
        sh.rc = amount;
        prog_.emit(sh);

        Insn lsl;
        lsl.op = Op::Lsl;
        lsl.size = 2;
        lsl.ra = REG_SCRATCH0 + 3;
        lsl.rb = REG_SCRATCH0 + 3;
        lsl.rc = REG_SCRATCH0 + 4;
        prog_.emit(lsl);

        Insn tr;
        tr.op = Op::Adds;
        tr.size = 2;
        tr.ra = REG_SCRATCH0 + 3;
        tr.rb = REG_SCRATCH0 + 3;
        tr.rc = REG_ZERO;
        prog_.emit(tr);

        Insn cm;
        cm.op = Op::Cmove;
        cm.size = 2;
        cm.ra = REG_SCRATCH0 + 3;
        cm.rb = amount;
        cm.rc = REG_ZERO;
        prog_.emit(cm);

        Insn o;
        o.op = Op::Or;
        o.size = 2;
        o.ra = dst;
        o.rb = dst;
        o.rc = REG_SCRATCH0 + 3;
        prog_.emit(o);
    }

    // Sign-extend un i32 (bits 31..0) vers i64. La VM n'a pas de
    // sign-extend 64 bits direct : on construit le masque haut et on
    // l'OR conditionnellement si le bit 31 est set.
    void emitSExt32To64(int d, int src)
    {
        int regs[4] = {REG_TMP2, REG_TMP3, REG_ASM_TMP, REG_ASM_TMP + 1};
        int m = -1, t = -1;
        for (int r : regs)
        {
            if (r == d || r == src)
                continue;
            if (m < 0)
                m = r;
            else if (t < 0)
                t = r;
        }
        if (m < 0 || t < 0)
            fail("plus de registre scratch pour sext i64");

        if (d != src)
            emitMove(d, src, true);

        Insn one;
        one.op = Op::Movei;
        one.ra = m;
        one.imm = 1;
        prog_.emit(one);

        Insn neg;
        neg.op = Op::Sub;
        neg.size = 3;
        neg.ra = m;
        neg.rb = REG_ZERO;
        neg.rc = m;
        prog_.emit(neg);

        Insn s16;
        s16.op = Op::Movei;
        s16.ra = t;
        s16.imm = 16;
        prog_.emit(s16);

        Insn l1;
        l1.op = Op::Lsr;
        l1.size = 3;
        l1.ra = m;
        l1.rb = m;
        l1.rc = t;
        prog_.emit(l1);
        prog_.emit(l1);

        Insn sh1;
        sh1.op = Op::Lsl;
        sh1.size = 3;
        sh1.ra = m;
        sh1.rb = m;
        sh1.rc = t;
        prog_.emit(sh1);
        prog_.emit(sh1);

        Insn sl;
        sl.op = Op::Slts;
        sl.size = 2;
        sl.ra = t;
        sl.rb = src;
        sl.rc = REG_ZERO;
        prog_.emit(sl);

        int skip = prog_.newLabel();
        Insn br;
        br.op = Op::Beq;
        br.size = 2;
        br.rb = t;
        br.rc = REG_ZERO;
        br.label = skip;
        prog_.emit(br);

        Insn o;
        o.op = Op::Or;
        o.size = 3;
        o.ra = d;
        o.rb = d;
        o.rc = m;
        prog_.emit(o);

        prog_.mark(skip);
    }

    void emitMask(int dst, int src, unsigned bits)
    {
        if (bits >= 32)
        {
            if (dst != src)
            {
                Insn m;
                m.op = Op::Adds;
                m.size = 2;
                m.ra = dst;
                m.rb = src;
                m.rc = REG_ZERO;
                prog_.emit(m);
            }
            return;
        }
        uint32_t mask = (bits == 32) ? 0xFFFFFFFFu : ((1u << bits) - 1u);
        int tmp = REG_TMP0;
        while (tmp == dst || tmp == src)
            ++tmp;
        prog_.emitLi32(tmp, mask);
        Insn a;
        a.op = Op::And;
        a.size = 2;
        a.ra = dst;
        a.rb = src;
        a.rc = tmp;
        prog_.emit(a);
    }

    void emitICmp(LLVMIntPredicate pred, int dst, int a, int b, bool wide)
    {
        auto emitNot = [&](int src, int out) {
            Insn n;
            n.op = Op::Se;
            n.size = 2;
            n.ra = out;
            n.rb = src;
            n.rc = REG_ZERO;
            prog_.emit(n);
        };

        if (wide)
        {
            if (pred == LLVMIntEQ || pred == LLVMIntNE)
            {
                Insn i;
                i.size = 3;
                i.ra = dst;
                i.rb = a;
                i.rc = b;
                i.op = (pred == LLVMIntEQ) ? Op::Se : Op::Sen;
                prog_.emit(i);
                return;
            }

            Op bop = Op::Bge;
            int left = a;
            int right = b;
            switch (pred)
            {
            case LLVMIntSLT: bop = Op::Bge;  left = a; right = b; break;
            case LLVMIntSLE: bop = Op::Blt;  left = b; right = a; break;
            case LLVMIntSGT: bop = Op::Bge;  left = b; right = a; break;
            case LLVMIntSGE: bop = Op::Blt;  left = a; right = b; break;
            case LLVMIntULT: bop = Op::Bgeu; left = a; right = b; break;
            case LLVMIntULE: bop = Op::Bltu; left = b; right = a; break;
            case LLVMIntUGT: bop = Op::Bgeu; left = b; right = a; break;
            case LLVMIntUGE: bop = Op::Bltu; left = a; right = b; break;
            default: fail("predicat icmp non supporte"); break;
            }

            int res = dst;
            if (res == a || res == b)
            {
                int cand[4] = {REG_TMP2, REG_TMP3, REG_ASM_TMP,
                               REG_ASM_TMP + 1};
                for (int r : cand)
                    if (r != a && r != b && r != dst)
                    {
                        res = r;
                        break;
                    }
            }

            Insn z;
            z.op = Op::Movei;
            z.ra = res;
            z.imm = 0;
            prog_.emit(z);

            int skip = prog_.newLabel();
            Insn j;
            j.op = bop;
            j.size = 3;
            j.rb = left;
            j.rc = right;
            j.label = skip;
            prog_.emit(j);

            Insn o;
            o.op = Op::Movei;
            o.ra = res;
            o.imm = 1;
            prog_.emit(o);

            prog_.mark(skip);
            if (res != dst)
                emitMove(dst, res, false);
            return;
        }

        Insn i;
        i.size = 2;
        i.ra = dst;
        i.rb = a;
        i.rc = b;
        switch (pred)
        {
        case LLVMIntEQ:
            i.op = Op::Se;
            prog_.emit(i);
            break;
        case LLVMIntNE:
            i.op = Op::Sen;
            prog_.emit(i);
            break;
        case LLVMIntSLT:
            i.op = Op::Slts;
            prog_.emit(i);
            break;
        case LLVMIntSGT:
            i.op = Op::Slts;
            i.rb = b;
            i.rc = a;
            prog_.emit(i);
            break;
        case LLVMIntSLE:
            i.op = Op::Slts;
            i.rb = b;
            i.rc = a;
            prog_.emit(i);
            emitNot(dst, dst);
            break;
        case LLVMIntSGE:
            i.op = Op::Slts;
            prog_.emit(i);
            emitNot(dst, dst);
            break;
        case LLVMIntULT:
            i.op = Op::Sltu;
            prog_.emit(i);
            break;
        case LLVMIntUGT:
            i.op = Op::Sltu;
            i.rb = b;
            i.rc = a;
            prog_.emit(i);
            break;
        case LLVMIntULE:
            i.op = Op::Sltu;
            i.rb = b;
            i.rc = a;
            prog_.emit(i);
            emitNot(dst, dst);
            break;
        case LLVMIntUGE:
            i.op = Op::Sltu;
            prog_.emit(i);
            emitNot(dst, dst);
            break;
        default:
            fail("predicat icmp non supporte");
        }
    }

    // -- copies de phi --------------------------------------------------------

    void emitPhiCopies(LLVMBasicBlockRef from, LLVMBasicBlockRef to)
    {
        std::vector<LLVMValueRef> phis;
        for (LLVMValueRef inst = LLVMGetFirstInstruction(to); inst;
             inst = LLVMGetNextInstruction(inst))
        {
            if (LLVMGetInstructionOpcode(inst) == LLVMPHI)
                phis.push_back(inst);
            else
                break;
        }
        if (phis.empty())
            return;

        std::vector<LLVMValueRef> incoming(phis.size(), nullptr);
        for (size_t k = 0; k < phis.size(); ++k)
        {
            unsigned n = LLVMCountIncoming(phis[k]);
            for (unsigned i = 0; i < n; ++i)
            {
                if (LLVMGetIncomingBlock(phis[k], i) == from)
                {
                    incoming[k] = LLVMGetIncomingValue(phis[k], i);
                    break;
                }
            }
            if (!incoming[k])
                fail("phi sans valeur entrante depuis le bloc precedent");
        }

        // Un hazard existe si une destination ecrase un registre qui est
        // source d'un autre phi. Dans ce cas seulement, on passe par la
        // memoire pour realiser les copies paralleles.
        // Copie parallele de phi : une destination (registre ou slot) qui
        // est aussi la source d'un autre phi doit passer par le staging
        // memoire, sinon la copie sequentielle ecrase la source.
        struct Loc
        {
            bool valid = false;
            bool isReg = false;
            int val = 0;
        };
        auto locOf = [&](LLVMValueRef v) -> Loc {
            int r = regFor(v);
            if (r >= 0)
                return Loc{true, true, r};
            auto it = slots_.find(v);
            if (it != slots_.end())
                return Loc{true, false, (int)it->second.off};
            return Loc{};
        };
        bool hazard = false;
        for (size_t i = 0; i < phis.size(); ++i)
        {
            Loc d = locOf(phis[i]);
            if (!d.valid)
                continue;
            for (size_t j = 0; j < phis.size(); ++j)
            {
                if (i == j)
                    continue;
                Loc src = locOf(incoming[j]);
                if (src.valid && src.isReg == d.isReg && src.val == d.val)
                {
                    hazard = true;
                    break;
                }
            }
            if (hazard)
                break;
        }

        if (!hazard)
        {
            for (size_t k = 0; k < phis.size(); ++k)
            {
                int d = regFor(phis[k]);
                if (d >= 0)
                {
                    loadValue(incoming[k], d);
                }
                else
                {
                    loadValue(incoming[k], REG_TMP0);
                    storeResult(phis[k], REG_TMP0);
                }
            }
            return;
        }

        // Copies cycliques : staging en memoire.
        for (size_t k = 0; k < phis.size(); ++k)
        {
            loadValue(incoming[k], REG_SCRATCH0);
            storeRegToSlot(REG_SCRATCH0, phiTmp_[phis[k]].off, true);
        }
        for (LLVMValueRef phi : phis)
        {
            loadSlotToReg(REG_SCRATCH0, phiTmp_[phi].off, true);
            storeResult(phi, REG_SCRATCH0);
        }
    }

    // -- branches -------------------------------------------------------------

    void emitCondToLabel(Op op, int condReg, int targetLabel, bool forward)
    {
        if (forward)
        {
            Insn i;
            i.op = op;
            i.label = targetLabel;
            prog_.emit(i);
            return;
        }

        // Branchement arriere : on inverse la condition pour sauter par-dessus
        // un bra absolu/relatif forward, puis on saute a la cible.
        int skip = prog_.newLabel();
        Op inv = op;
        switch (op)
        {
        case Op::Beq: inv = Op::Bne; break;
        case Op::Bne: inv = Op::Beq; break;
        case Op::Blt: inv = Op::Bge; break;
        case Op::Bge: inv = Op::Blt; break;
        case Op::Bltu: inv = Op::Bgeu; break;
        case Op::Bgeu: inv = Op::Bltu; break;
        default: break;
        }
        Insn i;
        i.op = inv;
        i.label = skip;
        prog_.emit(i);
        Insn b;
        b.op = Op::Bra;
        b.label = targetLabel;
        prog_.emit(b);
        prog_.mark(skip);
        (void)condReg;
    }

    // Vrai si toutes les utilisations de `v` sont la condition d'un `br`.
    // Dans ce cas le booleen n'a pas besoin d'etre stocke : emitCondBr
    // compare directement les operandes de l'icmp.
    bool icmpOnlyFeedsBranches(LLVMValueRef v)
    {
        bool any = false;
        for (LLVMUseRef u = LLVMGetFirstUse(v); u; u = LLVMGetNextUse(u))
        {
            any = true;
            LLVMValueRef user = LLVMGetUser(u);
            if (LLVMGetValueKind(user) != LLVMInstructionValueKind)
                return false;
            if (LLVMGetInstructionOpcode(user) != LLVMBr)
                return false;
            if (LLVMGetNumOperands(user) < 1 ||
                LLVMGetOperand(user, 0) != v)
                return false;
        }
        return any;
    }

    void emitCondBr(LLVMValueRef br, LLVMBasicBlockRef bb,
                    LLVMBasicBlockRef t, LLVMBasicBlockRef f)
    {
        LLVMValueRef cond = LLVMGetOperand(br, 0);

        // Branche situee en tete du bloc d'entree : les parametres sont
        // encore dans a0..a7 (la copie vers sX ne les ecrase pas). On teste
        // directement le registre d'argument, ce qui evite de dependre de
        // la copie smove sX, aX.
        bool entryBr = false;
        if (curFn_ && bb == LLVMGetEntryBasicBlock(curFn_))
        {
            entryBr = true;
            for (LLVMValueRef in = LLVMGetFirstInstruction(bb); in && in != br;
                 in = LLVMGetNextInstruction(in))
            {
                LLVMOpcode op = LLVMGetInstructionOpcode(in);
                // Seuls phi/icmp peuvent preceder : ils n'ecrivent pas a0..a7
                // (l'icmp qui alimente la branche n'est pas emis).
                if (op != LLVMPHI && op != LLVMICmp)
                {
                    entryBr = false;
                    break;
                }
            }
        }
        auto branchOperand = [&](LLVMValueRef v, int scratch) {
            if (entryBr && LLVMGetValueKind(v) == LLVMArgumentValueKind)
            {
                for (size_t i = 0; i < params_.size() && i < 8; ++i)
                    if (params_[i] == v)
                        return REG_ARG0 + (int)i;
            }
            return loadOperand(v, scratch);
        };

        // Branchement direct sur un icmp : la branche compare elle-meme ses
        // deux registres (rC = gauche, rB = droite), sans se/setfr.
        // On saute vers l'arete false quand le predicat est faux.
        Op branchOp = Op::Bne;
        int a = -1;
        int b = -1;

        bool isCmp = LLVMGetValueKind(cond) == LLVMInstructionValueKind &&
                     LLVMGetInstructionOpcode(cond) == LLVMICmp;
        bool wideCmp = false;
        if (isCmp)
        {
            LLVMIntPredicate pred = LLVMGetICmpPredicate(cond);
            LLVMValueRef o0 = LLVMGetOperand(cond, 0);
            LLVMValueRef o1 = LLVMGetOperand(cond, 1);
            bool swap = false;
            switch (pred)
            {
            case LLVMIntEQ:  branchOp = Op::Bne;  break;
            case LLVMIntNE:  branchOp = Op::Beq;  break;
            case LLVMIntSLT: branchOp = Op::Bge;  break;
            case LLVMIntSGE: branchOp = Op::Blt;  break;
            case LLVMIntULT: branchOp = Op::Bgeu; break;
            case LLVMIntUGE: branchOp = Op::Bltu; break;
            case LLVMIntSGT: branchOp = Op::Bge;
                             swap = true; break;
            case LLVMIntSLE: branchOp = Op::Blt;
                             swap = true; break;
            case LLVMIntUGT: branchOp = Op::Bgeu;
                             swap = true; break;
            case LLVMIntULE: branchOp = Op::Bltu;
                             swap = true; break;
            default:
                isCmp = false;
                break;
            }
            if (isCmp)
            {
                wideCmp = isWide(LLVMTypeOf(LLVMGetOperand(cond, 0)));
                a = branchOperand(swap ? o1 : o0, REG_SCRATCH0);
                b = branchOperand(swap ? o0 : o1, REG_SCRATCH0 + 1);
            }
        }

        if (!isCmp)
        {
            // Condition booleenne quelconque : comparer a zero (branche
            // directe, sans passer par setfr).
            a = branchOperand(cond, REG_SCRATCH0);
            b = REG_ZERO;
            branchOp = Op::Beq;
        }

        // Une seule branche conditionnelle : si la condition est fausse,
        // sauter vers l'arete false (label local, donc forward) ; sinon on
        // tombe directement sur l'arete true. Le branchement compare
        // directement ses deux registres (pas de se/setfr).
        int lf = prog_.newLabel();
        Insn jf;
        jf.op = branchOp;
        jf.size = wideCmp ? 3 : 2;
        jf.rb = a;
        jf.rc = b;
        jf.label = lf;
        prog_.emit(jf);

        emitPhiCopies(bb, t);
        Insn bt;
        bt.op = Op::Bra;
        bt.label = bbLabel_[t];
        prog_.emit(bt);

        prog_.mark(lf);
        emitPhiCopies(bb, f);
        Insn bf;
        bf.op = Op::Bra;
        bf.label = bbLabel_[f];
        prog_.emit(bf);
    }

    void emitSwitch(LLVMValueRef sw, LLVMBasicBlockRef bb)
    {
        int swval = loadOperand(LLVMGetOperand(sw, 0), REG_SCRATCH0);
        int n = LLVMGetNumOperands(sw);
        // Layout C API : 0 = valeur, 1 = bloc par defaut, puis des couples
        // (constante, bloc) a partir de l'index 2.
        LLVMBasicBlockRef defr =
            (LLVMBasicBlockRef)LLVMGetOperand(sw, 1);
        for (int i = 2; i + 1 < n; i += 2)
        {
            LLVMValueRef cv = LLVMGetOperand(sw, i);
            LLVMBasicBlockRef dest = (LLVMBasicBlockRef)LLVMGetOperand(sw, i + 1);

            int next = prog_.newLabel();
            int edge = prog_.newLabel();
            int cvr = loadOperand(cv, REG_SCRATCH0 + 1);
            Insn j;
            j.op = Op::Beq;
            j.size = 2;
            j.rb = swval;
            j.rc = cvr;
            j.label = edge;
            prog_.emit(j);
            Insn nj;
            nj.op = Op::Bra;
            nj.label = next;
            prog_.emit(nj);

            prog_.mark(edge);
            emitPhiCopies(bb, dest);
            Insn b;
            b.op = Op::Bra;
            b.label = bbLabel_[dest];
            prog_.emit(b);

            prog_.mark(next);
        }

        LLVMBasicBlockRef def = defr;
        emitPhiCopies(bb, def);
        Insn b;
        b.op = Op::Bra;
        b.label = bbLabel_[def];
        prog_.emit(b);
    }

    // -- appels / intrinsics --------------------------------------------------

    void emitMemCpy(LLVMValueRef call, bool memsetLike)
    {
        loadValue(LLVMGetOperand(call, 0), REG_SCRATCH0);     // dst
        if (memsetLike)
            loadValue(LLVMGetOperand(call, 1), REG_SCRATCH0 + 1); // val
        else
            loadValue(LLVMGetOperand(call, 1), REG_SCRATCH0 + 1); // src
        loadValue(LLVMGetOperand(call, 2), REG_SCRATCH0 + 2);     // len

        int loop = prog_.newLabel();
        int done = prog_.newLabel();

        prog_.mark(loop);
        // if len == 0 -> done
        Insn jd;
        jd.op = Op::Beq;
        jd.size = 2;
        jd.rb = REG_SCRATCH0 + 2;
        jd.rc = REG_ZERO;
        jd.label = done;
        prog_.emit(jd);

        if (memsetLike)
        {
            Insn st;
            st.op = Op::St;
            st.size = 0;
            st.rb = REG_SCRATCH0 + 1;
            st.rc = REG_SCRATCH0;
            prog_.emit(st);
        }
        else
        {
            Insn ld;
            ld.op = Op::Ldu;
            ld.size = 0;
            ld.ra = REG_SCRATCH0 + 3;
            ld.rb = REG_ZERO;
            ld.rc = REG_SCRATCH0 + 1;
            prog_.emit(ld);
            Insn st;
            st.op = Op::St;
            st.size = 0;
            st.rb = REG_SCRATCH0 + 3;
            st.rc = REG_SCRATCH0;
            prog_.emit(st);
            Insn incs;
            incs.op = Op::AddI;
            incs.size = 2;
            incs.ra = REG_SCRATCH0 + 1;
            incs.rb = REG_SCRATCH0 + 1;
            incs.imm = 1;
            prog_.emit(incs);
        }

        Insn incd;
        incd.op = Op::AddI;
        incd.size = 2;
        incd.ra = REG_SCRATCH0;
        incd.rb = REG_SCRATCH0;
        incd.imm = 1;
        prog_.emit(incd);

        Insn one;
        one.op = Op::Movei;
        one.ra = REG_SCRATCH0 + 4;
        one.imm = 1;
        prog_.emit(one);
        Insn dec;
        dec.op = Op::Subs;
        dec.size = 2;
        dec.ra = REG_SCRATCH0 + 2;
        dec.rb = REG_SCRATCH0 + 2;
        dec.rc = REG_SCRATCH0 + 4;
        prog_.emit(dec);

        Insn back;
        back.op = Op::Bra;
        back.label = loop;
        prog_.emit(back);

        prog_.mark(done);
        (void)call;
    }

    bool isIntrinsicName(const std::string &n, const char *prefix)
    {
        return n.compare(0, std::strlen(prefix), prefix) == 0;
    }

    // Verifie qu'apres l'appel, le chemin ne contient que des phi/branches
    // inconditionnelles menant directement au `ret` (de la valeur d'appel ou
    // d'un void). C'est la condition pour transformer l'appel en saut.
    bool tailPathIsRet(LLVMValueRef call, LLVMValueRef v,
                       LLVMBasicBlockRef bb, int depth)
    {
        if (!bb || depth > 8)
            return false;
        LLVMValueRef in = LLVMGetFirstInstruction(bb);
        while (in && in != call)
            in = LLVMGetNextInstruction(in);
        if (in)
            in = LLVMGetNextInstruction(in);
        else
            in = LLVMGetFirstInstruction(bb);
        for (; in; in = LLVMGetNextInstruction(in))
        {
            LLVMOpcode op = LLVMGetInstructionOpcode(in);
            if (op == LLVMPHI)
                continue;
            if (op == LLVMRet)
            {
                unsigned n = LLVMGetNumOperands(in);
                if (n == 0)
                    return true;
                LLVMValueRef rv = LLVMGetOperand(in, 0);
                if (rv == v)
                    return true;
                // `ret phi` ou le phi ne fait que propager la valeur d'appel
                // sur l'arete courante : le saut est equivalent.
                if (LLVMGetValueKind(rv) == LLVMInstructionValueKind &&
                    LLVMGetInstructionOpcode(rv) == LLVMPHI)
                {
                    LLVMBasicBlockRef callBB = LLVMGetInstructionParent(call);
                    unsigned m = LLVMCountIncoming(rv);
                    for (unsigned i = 0; i < m; ++i)
                        if (LLVMGetIncomingBlock(rv, i) == callBB)
                            return LLVMGetIncomingValue(rv, i) == v;
                }
                return false;
            }
            if (op == LLVMBr && LLVMGetNumOperands(in) == 1)
                return tailPathIsRet(call, v,
                                     (LLVMBasicBlockRef)LLVMGetOperand(in, 0),
                                     depth + 1);
            return false;
        }
        return false;
    }

    // Vrai si un emplacement alloca ne peut contenir que des pointeurs surs
    // (arguments, globales, null...), donc jamais un pointeur vers notre
    // propre frame. Sert a reconnaitre `return g(p)` a -O0, ou clang passe
    // par un spill/reload de l'alloca avant l'appel.
    bool allocaHoldsSafePointers(LLVMValueRef slot, int depth)
    {
        if (depth > 8)
            return false;
        for (LLVMUseRef u = LLVMGetFirstUse(slot); u; u = LLVMGetNextUse(u))
        {
            LLVMValueRef user = LLVMGetUser(u);
            if (LLVMGetValueKind(user) != LLVMInstructionValueKind)
                return false;
            LLVMOpcode op = LLVMGetInstructionOpcode(user);
            if (op == LLVMLoad)
                continue;
            if (op == LLVMStore && LLVMGetOperand(user, 1) == slot)
            {
                if (mayPointToStack(LLVMGetOperand(user, 0), depth + 1))
                    return false;
                continue;
            }
            // Adresse de l'alloca utilisee ailleurs (memcpy, appel...) :
            // le contenu peut changer de facon inconnue.
            return false;
        }
        return true;
    }

    // Vrai si la valeur pointee peut designer la pile courante (alloca).
    // Sert a refuser un tail call markerless qui passerait un pointeur vers
    // notre frame : la restauration de SP le rendrait invalide.
    bool mayPointToStack(LLVMValueRef v, int depth = 0)
    {
        if (!v || depth > 8)
            return true;
        switch (LLVMGetValueKind(v))
        {
        case LLVMConstantPointerNullValueKind:
        case LLVMGlobalVariableValueKind:
        case LLVMFunctionValueKind:
            return false;
        case LLVMBasicBlockValueKind:
            return true;
        case LLVMArgumentValueKind:
            // Un argument vient de l'appelant : il ne peut pas pointer vers
            // notre propre frame (qui n'existait pas encore).
            return false;
        case LLVMConstantExprValueKind:
        {
            LLVMOpcode op = LLVMGetConstOpcode(v);
            if (op == LLVMBitCast || op == LLVMGetElementPtr)
                return mayPointToStack(LLVMGetOperand(v, 0), depth + 1);
            return true;
        }
        case LLVMInstructionValueKind:
        {
            LLVMOpcode op = LLVMGetInstructionOpcode(v);
            if (op == LLVMAlloca)
                return true;
            if (op == LLVMLoad)
            {
                LLVMValueRef p = LLVMGetOperand(v, 0);
                if (LLVMGetValueKind(p) == LLVMInstructionValueKind &&
                    LLVMGetInstructionOpcode(p) == LLVMAlloca)
                    return !allocaHoldsSafePointers(p, depth + 1);
                return true;
            }
            if (op == LLVMBitCast || op == LLVMGetElementPtr ||
                op == LLVMIntToPtr || op == LLVMPtrToInt)
                return mayPointToStack(LLVMGetOperand(v, 0), depth + 1);
            return true;
        }
        default:
            return true;
        }
    }

    static unsigned valueUseCount(LLVMValueRef v)
    {
        unsigned n = 0;
        for (LLVMUseRef u = LLVMGetFirstUse(v); u; u = LLVMGetNextUse(u))
            ++n;
        return n;
    }

    // A -O0, clang stocke le resultat de l'appel dans l'alloca `retval`,
    // passe par un bloc de retour qui recharge l'alloca puis `ret`. Verifie
    // que le chemin depuis le store de l'appel jusqu'au `ret` ne fait que
    // recharger cette alloca (aucun autre store sur le chemin).
    bool callStoredThenReturned(LLVMValueRef call)
    {
        if (valueUseCount(call) != 1)
            return false;
        LLVMUseRef u = LLVMGetFirstUse(call);
        LLVMValueRef store = LLVMGetUser(u);
        if (LLVMGetValueKind(store) != LLVMInstructionValueKind ||
            LLVMGetInstructionOpcode(store) != LLVMStore ||
            LLVMGetOperand(store, 0) != call)
            return false;
        LLVMValueRef slot = LLVMGetOperand(store, 1);
        if (LLVMGetValueKind(slot) != LLVMInstructionValueKind ||
            LLVMGetInstructionOpcode(slot) != LLVMAlloca)
            return false;

        std::function<bool(LLVMBasicBlockRef, LLVMValueRef, int)> walk;
        walk = [&](LLVMBasicBlockRef bb, LLVMValueRef start, int depth) {
            if (!bb || depth > 8)
                return false;
            LLVMValueRef in = start ? LLVMGetNextInstruction(start)
                                    : LLVMGetFirstInstruction(bb);
            for (; in; in = LLVMGetNextInstruction(in))
            {
                LLVMOpcode op = LLVMGetInstructionOpcode(in);
                if (op == LLVMPHI)
                    continue;
                if (op == LLVMLoad && LLVMGetOperand(in, 0) == slot)
                {
                    if (valueUseCount(in) != 1)
                        return false;
                    LLVMValueRef user = LLVMGetUser(LLVMGetFirstUse(in));
                    return LLVMGetValueKind(user) == LLVMInstructionValueKind &&
                           LLVMGetInstructionOpcode(user) == LLVMRet &&
                           LLVMGetOperand(user, 0) == in;
                }
                if (op == LLVMBr && LLVMGetNumOperands(in) == 1)
                    return walk((LLVMBasicBlockRef)LLVMGetOperand(in, 0),
                                nullptr, depth + 1);
                return false;
            }
            return false;
        };

        return walk(LLVMGetInstructionParent(store), store, 0);
    }

    // Un appel peut etre transforme en saut si le seul code qui suit mene
    // directement au `ret` (retour de la valeur d'appel ou void). LLVM ne
    // marque `tail` qu'avec optimisations ; on reconnait aussi le motif
    // `ret call` et le retour via l'alloca `retval` a -O0, sauf si un
    // argument pointe vers notre pile.
    bool isTailCall(LLVMValueRef call)
    {
        LLVMBasicBlockRef bb = LLVMGetInstructionParent(call);
        bool direct = tailPathIsRet(call, call, bb, 0);
        bool viaSlot = !direct && !isVoid(LLVMTypeOf(call)) &&
                       callStoredThenReturned(call);
        if (!direct && !viaSlot)
            return false;
        if (LLVMIsTailCall(call))
            return true;
        int nargs = LLVMGetNumOperands(call) - 1;
        for (int i = 0; i < nargs; ++i)
        {
            LLVMValueRef a = LLVMGetOperand(call, i);
            if (isPtr(LLVMTypeOf(a)) && mayPointToStack(a))
                return false;
        }
        return true;
    }

    // Restauration commune a l'epilogue et aux tail calls.
    void emitRestoreFrame()
    {
        uint32_t saveOff = 0;
        if (hasCalls_)
        {
            Insn ld;
            ld.op = Op::Ldu;
            ld.size = 2;
            ld.ra = REG_LR;
            ld.rb = REG_ZERO;
            ld.rc = REG_SP;
            ld.imm = 0;
            prog_.emit(ld);
            saveOff = 4;
        }
        saveOff = alignUp(saveOff, 8);

        for (size_t i = 0; i < calleeUsed_.size(); ++i)
        {
            Insn lc;
            lc.op = Op::Ldu;
            lc.size = 3;
            lc.ra = calleeUsed_[i];
            lc.rb = REG_ZERO;
            lc.rc = REG_SP;
            lc.imm = (int64_t)(saveOff + 8 * i);
            prog_.emit(lc);
        }

        if (frameSize_ != 0)
        {
            if (frameSize_ <= 511)
            {
                Insn a;
                a.op = Op::AddI;
                a.size = 2;
                a.ra = REG_SP;
                a.rb = REG_SP;
                a.imm = (int64_t)frameSize_;
                prog_.emit(a);
            }
            else
            {
                prog_.emitLi32(REG_TMP0, frameSize_);
                Insn a;
                a.op = Op::Adds;
                a.size = 2;
                a.ra = REG_SP;
                a.rb = REG_SP;
                a.rc = REG_TMP0;
                prog_.emit(a);
            }
        }
    }

    void emitCall(LLVMValueRef call, LLVMValueRef inst)
    {
        LLVMValueRef callee = LLVMGetCalledValue(call);
        std::string name = valueName(callee);

        if (isIntrinsicName(name, "llvm.memcpy") ||
            isIntrinsicName(name, "llvm.memmove"))
        {
            emitMemCpy(call, false);
            return;
        }
        if (isIntrinsicName(name, "llvm.memset"))
        {
            emitMemCpy(call, true);
            return;
        }
        if (isIntrinsicName(name, "llvm.trap") ||
            isIntrinsicName(name, "llvm.debugtrap") ||
            isIntrinsicName(name, "llvm.ubsantrap"))
        {
            Insn h;
            h.op = Op::Halt;
            prog_.emit(h);
            return;
        }
        if (isIntrinsicName(name, "llvm.assume") ||
            isIntrinsicName(name, "llvm.lifetime") ||
            isIntrinsicName(name, "llvm.dbg."))
        {
            return;
        }
        if (isIntrinsicName(name, "llvm.smax") ||
            isIntrinsicName(name, "llvm.smin") ||
            isIntrinsicName(name, "llvm.umax") ||
            isIntrinsicName(name, "llvm.umin"))
        {
            loadValue(LLVMGetOperand(call, 0), REG_SCRATCH0);
            loadValue(LLVMGetOperand(call, 1), REG_SCRATCH0 + 1);
            if (name.compare(0, 9, "llvm.smax") == 0 ||
                name.compare(0, 9, "llvm.smin") == 0)
            {
                // min/max signes : comparaison puis cmove
                Insn c;
                c.op = Op::Slts;
                c.size = 2;
                c.ra = REG_SCRATCH0 + 2;
                c.rb = REG_SCRATCH0;
                c.rc = REG_SCRATCH0 + 1;
                prog_.emit(c);
                Insn mv;
                mv.op = Op::Adds;
                mv.size = 2;
                mv.ra = REG_SCRATCH0 + 3;
                mv.rb = REG_SCRATCH0;
                mv.rc = REG_ZERO;
                prog_.emit(mv);
                Insn cm;
                cm.op = Op::CmoveNe;
                cm.size = 2;
                cm.ra = REG_SCRATCH0 + 3;
                cm.rb = REG_SCRATCH0 + 2;
                cm.rc = (name.compare(0, 9, "llvm.smax") == 0)
                            ? REG_SCRATCH0 + 1
                            : REG_SCRATCH0;
                prog_.emit(cm);
                Insn alt;
                alt.op = Op::Cmove;
                alt.size = 2;
                alt.ra = REG_SCRATCH0 + 3;
                alt.rb = REG_SCRATCH0 + 2;
                alt.rc = (name.compare(0, 9, "llvm.smax") == 0)
                             ? REG_SCRATCH0
                             : REG_SCRATCH0 + 1;
                prog_.emit(alt);
                storeResult(inst, REG_SCRATCH0 + 3);
            }
            else
            {
                Insn c;
                c.op = Op::Sltu;
                c.size = 2;
                c.ra = REG_SCRATCH0 + 2;
                c.rb = REG_SCRATCH0;
                c.rc = REG_SCRATCH0 + 1;
                prog_.emit(c);
                Insn mv;
                mv.op = Op::Adds;
                mv.size = 2;
                mv.ra = REG_SCRATCH0 + 3;
                mv.rb = REG_SCRATCH0;
                mv.rc = REG_ZERO;
                prog_.emit(mv);
                Insn cm;
                cm.op = Op::CmoveNe;
                cm.size = 2;
                cm.ra = REG_SCRATCH0 + 3;
                cm.rb = REG_SCRATCH0 + 2;
                cm.rc = (name.compare(0, 9, "llvm.umax") == 0)
                            ? REG_SCRATCH0 + 1
                            : REG_SCRATCH0;
                prog_.emit(cm);
                Insn alt;
                alt.op = Op::Cmove;
                alt.size = 2;
                alt.ra = REG_SCRATCH0 + 3;
                alt.rb = REG_SCRATCH0 + 2;
                alt.rc = (name.compare(0, 9, "llvm.umax") == 0)
                             ? REG_SCRATCH0
                             : REG_SCRATCH0 + 1;
                prog_.emit(alt);
                storeResult(inst, REG_SCRATCH0 + 3);
            }
            return;
        }
        if (isIntrinsicName(name, "llvm.bswap"))
        {
            // rev inverse les bits, pas les octets : sequence manuelle.
            loadValue(LLVMGetOperand(call, 0), REG_SCRATCH0);
            prog_.emitLi32(REG_TMP0, 0xFF);
            Insn a;
            a.op = Op::And;
            a.size = 2;
            a.ra = REG_SCRATCH0 + 1;
            a.rb = REG_SCRATCH0;
            a.rc = REG_TMP0;
            prog_.emit(a);
            Insn mi;
            mi.op = Op::Movei;
            mi.ra = REG_TMP0;
            mi.imm = 8;
            prog_.emit(mi);
            Insn l;
            l.op = Op::Lsl;
            l.size = 2;
            l.ra = REG_SCRATCH0 + 1;
            l.rb = REG_SCRATCH0 + 1;
            l.rc = REG_TMP0;
            prog_.emit(l);
            // (simplification : bswap non prioritaire pour la v1)
            storeResult(inst, REG_SCRATCH0 + 1);
            return;
        }

        if (isIntrinsicName(name, "llvm."))
            fail("intrinsic non supporte: " + name);

        int nargs = LLVMGetNumOperands(call) - 1;
        if (nargs > 8)
            fail("plus de 8 arguments pour l'appel a " + name);

        // LLVM stocke les arguments avant la fonction appelee : les operandes
        // 0..n-2 sont les arguments, l'operande n-1 est le callee.
        for (int i = 0; i < nargs; ++i)
            loadValue(LLVMGetOperand(call, i), REG_ARG0 + i);

        bool direct = (LLVMGetValueKind(callee) == LLVMFunctionValueKind);

        if (isTailCall(call))
        {
            // Tail call : restaurer notre frame puis sauter vers la cible.
            // Pour un appel indirect, charger la cible avant la restauration
            // (au cas ou la valeur est dans un callee-saved).
            if (!direct)
                loadValue(callee, REG_TMP1);
            emitRestoreFrame();
            if (direct)
            {
                prog_.emitJumpSym(name);
            }
            else
            {
                Insn j;
                j.op = Op::JumpR;
                j.rb = REG_TMP1;
                prog_.emit(j);
            }
            return;
        }

        if (direct)
        {
            prog_.emitCallSym(name, REG_LR);
        }
        else
        {
            loadValue(callee, REG_TMP0);
            Insn c;
            c.op = Op::CallR;
            c.ra = REG_LR;
            c.rb = REG_TMP0;
            prog_.emit(c);
        }

        if (!isVoid(LLVMTypeOf(inst)))
            storeResult(inst, REG_RET);
    }

    // -- instructions ---------------------------------------------------------

    void emitInstruction(LLVMValueRef inst, LLVMBasicBlockRef bb)
    {
        LLVMOpcode op = LLVMGetInstructionOpcode(inst);

        switch (op)
        {
        case LLVMPHI:
            return;
        case LLVMAlloca:
        {
            auto it = allocaOff_.find(inst);
            if (it == allocaOff_.end())
                fail("alloca sans emplacement");
            int d = resultReg(inst, REG_SCRATCH0);
            emitAddrOfFrame(d, it->second);
            storeResult(inst, d);
            return;
        }
        case LLVMLoad:
        {
            LLVMTypeRef rt = LLVMTypeOf(inst);
            int p = loadOperand(LLVMGetOperand(inst, 0), REG_SCRATCH0);
            int d = resultReg(inst, REG_SCRATCH0 + 1);
            Insn l;
            l.op = Op::Ldu;
            l.size = memSizeCode(rt);
            l.ra = d;
            l.rb = REG_ZERO;
            l.rc = p;
            prog_.emit(l);
            if (isInt(rt) && intBits(rt) < 32)
                emitMask(d, d, intBits(rt));
            storeResult(inst, d);
            return;
        }
        case LLVMStore:
        {
            LLVMValueRef val = LLVMGetOperand(inst, 0);
            LLVMValueRef ptr = LLVMGetOperand(inst, 1);
            int v = loadOperand(val, REG_SCRATCH0);
            int p = loadOperand(ptr, REG_SCRATCH0 + 1);
            Insn s;
            s.op = Op::St;
            s.size = memSizeCode(LLVMTypeOf(val));
            s.rb = v;
            s.rc = p;
            prog_.emit(s);
            return;
        }
        case LLVMGetElementPtr:
        {
            int d = resultReg(inst, REG_SCRATCH0 + 2);
            emitGEP(inst, d);
            storeResult(inst, d);
            return;
        }
        case LLVMBr:
        {
            unsigned ns = LLVMGetNumSuccessors(inst);
            if (ns == 1)
            {
                LLVMBasicBlockRef s = LLVMGetSuccessor(inst, 0);
                emitPhiCopies(bb, s);
                Insn b;
                b.op = Op::Bra;
                b.label = bbLabel_[s];
                prog_.emit(b);
            }
            else
            {
                emitCondBr(inst, bb, LLVMGetSuccessor(inst, 0),
                           LLVMGetSuccessor(inst, 1));
            }
            return;
        }
        case LLVMSwitch:
            emitSwitch(inst, bb);
            return;
        case LLVMRet:
        {
            if (LLVMGetNumOperands(inst) > 0)
                loadValue(LLVMGetOperand(inst, 0), REG_RET);
            Insn b;
            b.op = Op::Bra;
            b.label = epilogue_;
            prog_.emit(b);
            return;
        }
        case LLVMUnreachable:
        {
            Insn h;
            h.op = Op::Halt;
            prog_.emit(h);
            return;
        }
        case LLVMCall:
            emitCall(inst, inst);
            return;
        case LLVMSelect:
        {
            int c = loadOperand(LLVMGetOperand(inst, 0), REG_SCRATCH0);
            int a = loadOperand(LLVMGetOperand(inst, 1), REG_SCRATCH0 + 1);
            int b = loadOperand(LLVMGetOperand(inst, 2), REG_SCRATCH0 + 2);
            int d = resultReg(inst, REG_SCRATCH0 + 3);
            emitMove(d, b, isWide(LLVMTypeOf(inst)));
            Insn cm;
            cm.op = Op::CmoveNe;
            cm.size = isWide(LLVMTypeOf(inst)) ? 3 : 2;
            cm.ra = d;
            cm.rb = c;
            cm.rc = a;
            prog_.emit(cm);
            storeResult(inst, d);
            return;
        }
        case LLVMICmp:
        {
            // Si l'icmp n'est utilise que comme condition de branchement,
            // la branche compare deja directement ses operandes : inutile de
            // materialiser le booleen (se/slts/sltu) dans un registre mort.
            if (icmpOnlyFeedsBranches(inst))
                return;
            int a = loadOperand(LLVMGetOperand(inst, 0), REG_SCRATCH0);
            int b = loadOperand(LLVMGetOperand(inst, 1), REG_SCRATCH0 + 1);
            int d = resultReg(inst, REG_SCRATCH0 + 2);
            emitICmp(LLVMGetICmpPredicate(inst), d, a, b,
                     isWide(LLVMTypeOf(LLVMGetOperand(inst, 0))));
            storeResult(inst, d);
            return;
        }
        case LLVMAdd:
        case LLVMSub:
        case LLVMAnd:
        case LLVMOr:
        case LLVMXor:
        case LLVMShl:
        case LLVMLShr:
        case LLVMAShr:
        case LLVMMul:
        case LLVMUDiv:
        case LLVMSDiv:
        case LLVMURem:
        case LLVMSRem:
        {
            LLVMTypeRef rt = LLVMTypeOf(inst);
            bool wide = isWide(rt);

            // add/sub avec un petit immediat : add.l d, src, imm
            if ((op == LLVMAdd || op == LLVMSub) && isInt(rt) &&
                intBits(rt) == 32)
            {
                auto getConst = [](LLVMValueRef v, int64_t &out) {
                    if (LLVMGetValueKind(v) != LLVMConstantIntValueKind)
                        return false;
                    LLVMTypeRef t = LLVMTypeOf(v);
                    if (!isInt(t) || intBits(t) > 32)
                        return false;
                    out = (int64_t)LLVMConstIntGetSExtValue(v);
                    return true;
                };
                LLVMValueRef o0 = LLVMGetOperand(inst, 0);
                LLVMValueRef o1 = LLVMGetOperand(inst, 1);
                LLVMValueRef other = nullptr;
                int64_t c = 0, imm = 0;
                bool have = false;
                if (op == LLVMAdd)
                {
                    if (getConst(o1, c)) { other = o0; imm = c; have = true; }
                    else if (getConst(o0, c)) { other = o1; imm = c; have = true; }
                }
                else if (getConst(o1, c))
                {
                    other = o0; imm = -c; have = true;
                }
                if (have && imm >= -512 && imm <= 511)
                {
                    int src = loadOperand(other, REG_SCRATCH0);
                    int d = resultReg(inst, REG_SCRATCH0 + 2);
                    Insn ii;
                    ii.op = Op::AddI;
                    ii.size = 2;
                    ii.ra = d;
                    ii.rb = src;
                    ii.imm = imm;
                    prog_.emit(ii);
                    storeResult(inst, d);
                    return;
                }
            }

            // and/or/xor avec un petit immediat : l'ISA accepte un eimm
            // 10 bits signe pour les operations a trois registres.
            if ((op == LLVMAnd || op == LLVMOr || op == LLVMXor) &&
                isInt(rt) && intBits(rt) == 32)
            {
                auto getConst = [](LLVMValueRef v, int64_t &out) {
                    if (LLVMGetValueKind(v) != LLVMConstantIntValueKind)
                        return false;
                    LLVMTypeRef t = LLVMTypeOf(v);
                    if (!isInt(t) || intBits(t) > 32)
                        return false;
                    out = (int64_t)LLVMConstIntGetSExtValue(v);
                    return true;
                };
                LLVMValueRef o0 = LLVMGetOperand(inst, 0);
                LLVMValueRef o1 = LLVMGetOperand(inst, 1);
                LLVMValueRef other = nullptr;
                int64_t c = 0;
                bool have = false;
                if (getConst(o1, c))
                {
                    other = o0;
                    have = true;
                }
                else if (getConst(o0, c))
                {
                    other = o1;
                    have = true;
                }
                // and : imm signe 10 bits ; or/xor : imm positif pour ne pas
                // polluer les bits hauts d'une valeur 32 bits.
                bool inRange = (op == LLVMAnd) ? (c >= -512 && c <= 511)
                                               : (c >= 0 && c <= 511);
                if (have && inRange)
                {
                    int src = loadOperand(other, REG_SCRATCH0);
                    int d = resultReg(inst, REG_SCRATCH0 + 2);
                    Insn ii;
                    ii.op = (op == LLVMAnd) ? Op::And
                                            : (op == LLVMOr ? Op::Or : Op::Xor);
                    ii.size = 2;
                    ii.ra = d;
                    ii.rb = src;
                    ii.rc = -1; // immediat eimm
                    ii.imm = c;
                    prog_.emit(ii);
                    storeResult(inst, d);
                    return;
                }
            }

            int a = loadOperand(LLVMGetOperand(inst, 0), REG_SCRATCH0);
            int b = loadOperand(LLVMGetOperand(inst, 1), REG_SCRATCH0 + 1);
            int d = resultReg(inst, REG_SCRATCH0 + 2);

            switch (op)
            {
            case LLVMAdd:
            {
                Insn i;
                i.op = wide ? Op::Add : Op::Adds;
                i.size = wide ? 3 : 2;
                i.ra = d;
                i.rb = a;
                i.rc = b;
                prog_.emit(i);
                break;
            }
            case LLVMSub:
            {
                Insn i;
                i.op = wide ? Op::Sub : Op::Subs;
                i.size = wide ? 3 : 2;
                i.ra = d;
                i.rb = a;
                i.rc = b;
                prog_.emit(i);
                break;
            }
            case LLVMAnd:
            case LLVMOr:
            case LLVMXor:
            {
                Insn i;
                i.op = (op == LLVMAnd) ? Op::And
                                       : (op == LLVMOr ? Op::Or : Op::Xor);
                i.size = wide ? 3 : 2;
                i.ra = d;
                i.rb = a;
                i.rc = b;
                prog_.emit(i);
                break;
            }
            case LLVMShl:
            {
                if (wide)
                {
                    emitShift64(d, a, b, true);
                    break;
                }
                Insn i;
                i.op = Op::Lsl;
                i.size = 2;
                i.ra = d;
                i.rb = a;
                i.rc = b;
                prog_.emit(i);
                Insn tr;
                tr.op = Op::Adds;
                tr.size = 2;
                tr.ra = d;
                tr.rb = d;
                tr.rc = REG_ZERO;
                prog_.emit(tr);
                break;
            }
            case LLVMLShr:
            {
                if (wide)
                {
                    emitShift64(d, a, b, false);
                    break;
                }
                Insn i;
                i.op = Op::Lsr;
                i.size = 2;
                i.ra = d;
                i.rb = a;
                i.rc = b;
                prog_.emit(i);
                break;
            }
            case LLVMAShr:
                if (wide)
                {
                    Insn i;
                    i.op = Op::Asr;
                    i.size = 3;
                    i.ra = d;
                    i.rb = a;
                    i.rc = b;
                    prog_.emit(i);
                    break;
                }
                emitAShr(d, a, b);
                break;
            case LLVMMul:
            {
                Insn i;
                i.op = Op::Mul;
                i.size = wide ? 3 : 2;
                i.rb = a;
                i.rc = b;
                prog_.emit(i);
                Insn g;
                g.op = Op::GetmdP;
                g.ra = d;
                prog_.emit(g);
                break;
            }
            case LLVMUDiv:
            {
                Insn i;
                i.op = Op::Divu;
                i.size = wide ? 3 : 2;
                i.rb = a;
                i.rc = b;
                prog_.emit(i);
                Insn g;
                g.op = Op::GetmdQ;
                g.ra = d;
                prog_.emit(g);
                break;
            }
            case LLVMSDiv:
            {
                Insn i;
                i.op = Op::Div;
                i.size = wide ? 3 : 2;
                i.rb = a;
                i.rc = b;
                prog_.emit(i);
                Insn g;
                g.op = Op::GetmdQ;
                g.ra = d;
                prog_.emit(g);
                break;
            }
            case LLVMURem:
            case LLVMSRem:
            {
                Insn i;
                i.op = (op == LLVMURem) ? Op::Divu : Op::Div;
                i.size = wide ? 3 : 2;
                i.rb = a;
                i.rc = b;
                prog_.emit(i);
                int q = REG_SCRATCH0 + 3;
                while (q == a || q == b || q == d)
                    ++q;
                Insn g;
                g.op = Op::GetmdQ;
                g.ra = q;
                prog_.emit(g);

                Insn m;
                m.op = Op::Mul;
                m.size = wide ? 3 : 2;
                m.rb = q;
                m.rc = b;
                prog_.emit(m);
                Insn gp;
                gp.op = Op::GetmdP;
                gp.ra = q;
                prog_.emit(gp);
                Insn s;
                s.op = wide ? Op::Sub : Op::Subs;
                s.size = wide ? 3 : 2;
                s.ra = d;
                s.rb = a;
                s.rc = q;
                prog_.emit(s);
                break;
            }
            default:
                break;
            }

            if (isInt(rt) && intBits(rt) < 32)
                emitMask(d, d, intBits(rt));
            storeResult(inst, d);
            return;
        }
        case LLVMTrunc:
        {
            LLVMTypeRef rt = LLVMTypeOf(inst);
            int a = loadOperand(LLVMGetOperand(inst, 0), REG_SCRATCH0);
            int d = resultReg(inst, REG_SCRATCH0 + 2);
            emitMask(d, a, isInt(rt) ? intBits(rt) : 32);
            storeResult(inst, d);
            return;
        }
        case LLVMZExt:
        {
            LLVMTypeRef st = LLVMTypeOf(LLVMGetOperand(inst, 0));
            LLVMTypeRef rt = LLVMTypeOf(inst);
            int a = loadOperand(LLVMGetOperand(inst, 0), REG_SCRATCH0);
            int d = resultReg(inst, REG_SCRATCH0 + 2);
            if (d != a)
                emitMove(d, a, isWide(rt));
            if (isInt(st) && intBits(st) < 32)
                emitMask(d, d, intBits(st));
            if (isInt(rt) && intBits(rt) < 32)
                emitMask(d, d, intBits(rt));
            storeResult(inst, d);
            return;
        }
        case LLVMSExt:
        {
            LLVMTypeRef st = LLVMTypeOf(LLVMGetOperand(inst, 0));
            int a = loadOperand(LLVMGetOperand(inst, 0), REG_SCRATCH0);
            int d = resultReg(inst, REG_SCRATCH0 + 2);
            if (d != a)
                emitMove(d, a);
            if (isInt(st))
            {
                unsigned w = intBits(st);
                if (w == 1)
                {
                    Insn s;
                    s.op = Op::Subs;
                    s.size = 2;
                    s.ra = d;
                    s.rb = REG_ZERO;
                    s.rc = d;
                    prog_.emit(s);
                }
                else if (w == 8 || w == 16 || w == 32)
                {
                    Insn s;
                    s.op = Op::Adds;
                    s.size = (w == 8) ? 0 : (w == 16 ? 1 : 2);
                    s.ra = d;
                    s.rb = d;
                    s.rc = REG_ZERO;
                    prog_.emit(s);
                }
                else
                {
                    fail("sext depuis une largeur non supportee");
                }
            }
            if (isWide(LLVMTypeOf(inst)))
                emitSExt32To64(d, d);
            storeResult(inst, d);
            return;
        }
        case LLVMBitCast:
        case LLVMPtrToInt:
        case LLVMIntToPtr:
        case LLVMAddrSpaceCast:
        case LLVMFreeze:
        {
            int a = loadOperand(LLVMGetOperand(inst, 0), REG_SCRATCH0);
            int d = resultReg(inst, REG_SCRATCH0 + 2);
            if (d != a)
                emitMove(d, a, isWide(LLVMTypeOf(inst)));
            storeResult(inst, d);
            return;
        }
        case LLVMExtractValue:
        case LLVMInsertValue:
            fail("extractvalue/insertvalue non supporte (structs par valeur)");
        default:
            fail("instruction LLVM non supportee (opcode " +
                 std::to_string((int)op) + ") dans " + valueName(inst));
        }
    }

    // -- fonction -------------------------------------------------------------

    // Alloue les emplacements memoire restants : uniquement les valeurs qui
    // n'ont pas obtenu de registre, plus le stockage des alloca et les
    // temporaires de copie parallele des phi.
    void assignSlots(LLVMValueRef fn)
    {
        (void)fn;
        slots_.clear();
        phiTmp_.clear();
        allocaOff_.clear();
        // [0]=lr (si la fonction appelle), puis les callee-saved sauvegardes
        // (8 octets par registre pour supporter les valeurs i64).
        uint32_t saveOff = hasCalls_ ? 4u : 0u;
        saveOff = alignUp(saveOff, 8);
        frameEnd_ = saveOff + 8u * (uint32_t)calleeUsed_.size();
        constTmpOff_ = allocSlot(8, 8);

        auto makeSlot = [&](LLVMTypeRef t) {
            uint32_t sz = typeSize(t);
            uint32_t al = typeAlign(t);
            return Slot{allocSlot(sz, al), sz};
        };

        for (LLVMValueRef p : params_)
        {
            if (!regOf_.count(p))
                slots_[p] = makeSlot(LLVMTypeOf(p));
        }

        // Le staging memoire des phi n'est necessaire que si un bloc a plus de
        // 4 phi (au-dela des registres de staging r20..r23).
        // Le staging des copies phi se fait en memoire (t6..t8 sont
        // desormais allouables aux valeurs temporaires).
        bool needPhiTmp = true;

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
                    if (needPhiTmp)
                        phiTmp_[inst] = makeSlot(LLVMTypeOf(inst));
                    if (!regOf_.count(inst))
                        slots_[inst] = makeSlot(LLVMTypeOf(inst));
                }
                else if (!isVoid(LLVMTypeOf(inst)) && !regOf_.count(inst))
                {
                    slots_[inst] = makeSlot(LLVMTypeOf(inst));
                }
            }
        }
    }

    void emitFunction(LLVMValueRef fn)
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

        uint32_t frameSize = alignUp(frameEnd_, 8);
        frameSize_ = frameSize;

        // Prologue : SP -= frameSize ; sauvegarde LR (si appels) et sX.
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
                prog_.emit(s);
            }
            else
            {
                prog_.emitLi32(REG_TMP0, frameSize);
                Insn s;
                s.op = Op::Subs;
                s.size = 2;
                s.ra = REG_SP;
                s.rb = REG_SP;
                s.rc = REG_TMP0;
                prog_.emit(s);
            }
        }

        uint32_t saveOff = 0;
        if (hasCalls_)
        {
            Insn st;
            st.op = Op::St;
            st.size = 2;
            st.rb = REG_LR;
            st.rc = REG_SP;
            st.imm = 0;
            prog_.emit(st);
            saveOff = 4;
        }
        saveOff = alignUp(saveOff, 8);

        for (size_t i = 0; i < calleeUsed_.size(); ++i)
        {
            Insn sc;
            sc.op = Op::St;
            sc.size = 3;
            sc.rb = calleeUsed_[i];
            sc.rc = REG_SP;
            sc.imm = (int64_t)(saveOff + 8 * i);
            prog_.emit(sc);
        }

        // Arguments -> emplacements.
        for (unsigned i = 0; i < params_.size(); ++i)
        {
            if (i > 7)
                fail("plus de 8 parametres non supportes dans " + name);
            storeResult(params_[i], REG_ARG0 + (int)i);
        }

        // Corps.
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(fn); bb;
             bb = LLVMGetNextBasicBlock(bb))
        {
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
        ret.rb = REG_LR;
        prog_.emit(ret);
    }

    // -- donnees globales -----------------------------------------------------

    void emitConstBytes(LLVMValueRef c, LLVMTypeRef t, std::vector<uint8_t> &out)
    {
        LLVMValueKind k = LLVMGetValueKind(c);
        uint32_t sz = typeSize(t);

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

    void collectGlobals()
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

    // -- runtime --------------------------------------------------------------

    void emitRuntime()
    {
        // _start : initialise r0/SP/FP/a0..a7, appelle main, depose a0 en 0.
        prog_.markNamed("_start");
        {
            Insn mi;
            mi.op = Op::Movei;
            mi.ra = REG_ZERO;
            mi.imm = 0;
            prog_.emit(mi);

            prog_.emitLi32(REG_SP, stackTop_);
            Insn mv;
            mv.op = Op::Adds;
            mv.size = 2;
            mv.ra = REG_FP;
            mv.rb = REG_SP;
            mv.rc = REG_ZERO;
            prog_.emit(mv);

            for (int i = 0; i <= 7; ++i)
            {
                Insn a;
                a.op = Op::Movei;
                a.ra = REG_ARG0 + i;
                a.imm = 0;
                prog_.emit(a);
            }

            prog_.emitCallSym("main", REG_LR);

            // Adresse 0 : valeur de retour de main (a0).
            Insn st;
            st.op = Op::St;
            st.size = 2;
            st.rb = REG_RET;
            st.rc = REG_ZERO;
            prog_.emit(st);

            Insn h;
            h.op = Op::Halt;
            prog_.emit(h);
        }

        // void __dsc_write(int slot, int value) :
        //   CONSOLE[slot*4] = value   (IO 0x400F0000, sortie printf de la VM)
        prog_.markNamed("__dsc_write");
        {
            Insn mi;
            mi.op = Op::Movei;
            mi.ra = REG_TMP0;
            mi.imm = 2;
            prog_.emit(mi);
            Insn l;
            l.op = Op::Lsl;
            l.size = 2;
            l.ra = REG_TMP1;      // TMP1 = slot * 4
            l.rb = REG_ARG0;
            l.rc = REG_TMP0;
            prog_.emit(l);

            // TMP2 = CONSOLE_BASE, puis TMP1 = CONSOLE_BASE + slot*4.
            prog_.emitLi32(REG_TMP2, CONSOLE_BASE);
            Insn add;
            add.op = Op::Add;
            add.size = 2;
            add.ra = REG_TMP1;
            add.rb = REG_TMP2;
            add.rc = REG_TMP1;
            add.imm = 0;
            prog_.emit(add);

            Insn stc;
            stc.op = Op::St;
            stc.size = 2;
            stc.rb = REG_ARG0 + 1;
            stc.rc = REG_TMP1;
            prog_.emit(stc);

            Insn r;
            r.op = Op::JumpR;
            r.rb = REG_LR;
            prog_.emit(r);
        }

        // int __dsc_read(int slot) : return MEM[slot*4] dans a0
        prog_.markNamed("__dsc_read");
        {
            Insn mi;
            mi.op = Op::Movei;
            mi.ra = REG_TMP0;
            mi.imm = 2;
            prog_.emit(mi);
            Insn l;
            l.op = Op::Lsl;
            l.size = 2;
            l.ra = REG_TMP1;
            l.rb = REG_ARG0;
            l.rc = REG_TMP0;
            prog_.emit(l);
            Insn ld;
            ld.op = Op::Ldu;
            ld.size = 2;
            ld.ra = REG_RET;
            ld.rb = REG_ZERO;
            ld.rc = REG_TMP1;
            prog_.emit(ld);
            Insn r;
            r.op = Op::JumpR;
            r.rb = REG_LR;
            prog_.emit(r);
        }
    }
};

void Lowerer::run(uint32_t stackTop)
{
    stackTop_ = stackTop;

    // Verifie la presence de main.
    bool hasMain = false;
    for (LLVMValueRef f = LLVMGetFirstFunction(mod_); f;
         f = LLVMGetNextFunction(f))
    {
        if (valueName(f) == "main" && LLVMGetFirstBasicBlock(f))
            hasMain = true;
    }
    if (!hasMain)
        fail("aucune fonction 'main' definie");

    emitRuntime();
    for (LLVMValueRef f = LLVMGetFirstFunction(mod_); f;
         f = LLVMGetNextFunction(f))
    {
        std::string n = valueName(f);
        if (n == "_start" || n == "__dsc_write" || n == "__dsc_read")
            continue;
        if (LLVMGetFirstBasicBlock(f))
            emitFunction(f);
    }
    collectGlobals();
}

} // namespace

void lowerModule(LLVMModuleRef mod, Program &prog, uint32_t stackTop)
{
    Lowerer l(mod, prog);
    l.run(stackTop);
}

} // namespace dsc
