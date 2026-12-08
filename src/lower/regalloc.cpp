#include "dsc/regalloc.h"

#include <llvm-c/Core.h>

#include <algorithm>
#include <cstdint>
#include <map>
#include <set>
#include <unordered_map>
#include <vector>

#include "dsc/abi.h"

namespace dsc
{

namespace
{

bool isVoidType(LLVMTypeRef t)
{
    return LLVMGetTypeKind(t) == LLVMVoidTypeKind;
}

bool isFloatType(LLVMTypeRef t)
{
    return LLVMGetTypeKind(t) == LLVMFloatTypeKind;
}

} // namespace

RegAllocResult allocateRegisters(LLVMValueRef fn,
                                 const std::vector<LLVMValueRef> &params,
                                 const RegAllocHooks &hooks)
{
    RegAllocResult result;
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
            if (op == LLVMPHI || !isVoidType(LLVMTypeOf(inst)))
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
            if (op == LLVMCall && !hooks.isTailCall(inst))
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
            if (!hooks.icmpOnlyFeedsBranches(inst))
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
            if (!isVoidType(LLVMTypeOf(inst)))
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
        // Registre ABI prefere : registre d'argument entrant pour un
        // parametre, a0/v0 pour le resultat d'un appel. -1 sinon.
        int pref;
    };
    std::vector<Interval> ivs;
    // Intervalles du banc FPU (float 32 bits).
    std::vector<Interval> fivs;

    int intArgIdx = 0;
    int floatArgIdx = 0;
    for (unsigned i = 0; i < params.size(); ++i)
    {
        LLVMValueRef p = params[i];
        bool isFloat = isFloatType(LLVMTypeOf(p));
        // Les parametres entiers et float ont des compteurs d'arguments
        // separes (a0..a7 / v0..v7), comme storeResult a l'entree.
        // Le banc float n'est pas coalesce : v0..v2 servent de scratch
        // fixes aux operations float, un parametre y serait ecrase.
        int pref = -1;
        if (isFloat)
            ++floatArgIdx;
        else
            pref = abi::argReg(intArgIdx++);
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
        (isFloat ? fivs : ivs)
            .push_back(Interval{p, start, end, -1, false, pref});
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
            bool isFloat = isFloatType(LLVMTypeOf(inst));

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
                (isFloat ? fivs : ivs)
                    .push_back(Interval{inst, start, end, -1, false, -1});
                continue;
            }

            int start = dp->second;
            int end = lu->second;
            extendInterval(inst, start, end);
            (isFloat ? fivs : ivs)
                .push_back(Interval{inst, start, end, -1, false, -1});
        }
    }

    result.hasCalls = !callPos.empty();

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
        // Un resultat d'appel nait deja dans a0 : le garder dans a0 tant
        // qu'il ne traverse pas un autre appel supprime la copie
        // `smove tX, a0` juste apres l'appel.
        if (!iv.crosses && iv.pref < 0 &&
            LLVMGetValueKind(iv.v) == LLVMInstructionValueKind &&
            LLVMGetInstructionOpcode(iv.v) == LLVMCall)
            iv.pref = abi::kReturnReg;
    }

    // -- coalescence avec le registre de retour -----------------------
    // Si la valeur de retour (ou le phi qui l'alimente) n'est utilisee
    // que par des `ret`, on l'affecte directement a a0. Le producteur
    // est alors calcule dans a0 et les copies phi/retour disparaissent.
    // On ne le fait pas si la valeur traverse un appel (a0 serait
    // ecrase). Ce calcul precede l'allocation pour que les preferences de
    // registres (parametres, resultats d'appel) evitent les conflits.
    std::unordered_map<LLVMValueRef, const Interval *> ivOf;
    for (Interval &iv : ivs)
        ivOf[iv.v] = &iv;
    // Meme algorithme, mais les registres v sont un banc separe : les
    // valeurs qui traversent un appel vont dans vs (callee-saved), les
    // autres dans vt. A defaut de vt libre, on peut utiliser vs.
    for (Interval &iv : fivs)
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
    std::sort(fivs.begin(), fivs.end(),
              [](const Interval &a, const Interval &b) {
                  if (a.start != b.start)
                      return a.start < b.start;
                  if (a.crosses != b.crosses)
                      return a.crosses;
                  return a.end < b.end;
              });
    std::vector<Interval *> factive;
    for (Interval &iv : fivs)
    {
        factive.erase(std::remove_if(factive.begin(), factive.end(),
                                     [&](Interval *a) {
                                         // Intervalles demi-ouverts : une
                                         // valeur dont la derniere lecture
                                         // est l'instruction qui definit la
                                         // suivante peut partager le registre.
                                         return a->end < iv.start;
                                     }),
                      factive.end());
        bool used[64] = {false};
        for (Interval *a : factive)
            used[a->reg] = true;
        auto pick = [&](int first, int last) {
            for (int r = first; r <= last; ++r)
                if (!used[r])
                    return r;
            return -1;
        };
        int chosen = -1;
        if (iv.crosses)
        {
            chosen = pick(abi::kFloatCalleeFirst, abi::kFloatCalleeLast);
        }
        else
        {
            chosen = pick(abi::kFloatCallerFirst, abi::kFloatCallerLast);
            if (chosen < 0)
                chosen = pick(abi::kFloatCalleeFirst, abi::kFloatCalleeLast);
        }
        if (chosen >= 0)
        {
            iv.reg = chosen;
            result.floatRegOf[iv.v] = chosen;
            factive.push_back(&iv);
        }
    }

    auto useCount = [](LLVMValueRef v) {
        unsigned n = 0;
        for (LLVMUseRef u = LLVMGetFirstUse(v); u; u = LLVMGetNextUse(u))
            ++n;
        return n;
    };
    auto canForceRet = [&](LLVMValueRef v) {
        if (LLVMGetValueKind(v) != LLVMInstructionValueKind)
            return false;
        if (isFloatType(LLVMTypeOf(v)))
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
            if (hooks.isTailCall(inst))
                continue;
            int nargs = LLVMGetNumOperands(inst) - 1;
            if (nargs > 8)
                nargs = 8;
            bool hasFloatArg = false;
            for (int i = 0; i < nargs; ++i)
                if (isFloatType(LLVMTypeOf(LLVMGetOperand(inst, i))))
                    hasFloatArg = true;
            if (hasFloatArg)
                continue;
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
                forcedArg[w] = abi::kArgFirst + i;
            }
        }
    }

    // -- preferences de registres compatibles avec le coalescing --------
    // Une preference (parametre -> aX, resultat d'appel -> a0) n'est
    // conservee que si elle n'entre pas en conflit avec une valeur forcee
    // dans le meme registre. Les intervalles qui se touchent (fin de l'un
    // = debut de l'autre) restent compatibles : l'instruction commune lit
    // l'ancienne valeur puis ecrit la nouvelle.
    auto overlaps = [](const Interval &a, const Interval &b) {
        return a.start < b.end && b.start < a.end;
    };
    std::vector<std::pair<const Interval *, int>> forcedIv;
    for (const auto &kv : forcedRet)
    {
        auto it = ivOf.find(kv.first);
        if (it != ivOf.end())
            forcedIv.push_back({it->second, abi::kReturnReg});
    }
    for (const auto &kv : forcedArg)
    {
        auto it = ivOf.find(kv.first);
        if (it != ivOf.end())
            forcedIv.push_back({it->second, kv.second});
    }
    for (Interval &iv : ivs)
    {
        if (iv.pref < 0)
            continue;
        for (const auto &fi : forcedIv)
        {
            if (fi.second == iv.pref && overlaps(iv, *fi.first))
            {
                iv.pref = -1;
                break;
            }
        }
    }

    // -- allocation des intervalles entiers ---------------------------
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

        // Coalescence des copies de phi : si une valeur entrante a deja
        // un registre (entrante du preheader, traitee plus tot), donner ce
        // registre au phi supprime la copie sur l'arete. Une entrante dont
        // l'intervalle se termine exactement sur l'etiquette du phi est
        // encore "active" (intervalles fermes) mais ne vit plus dans le
        // bloc : le partage est sur, la copie se fait sur l'arete.
        bool shareTouch = false;
        if (iv.pref < 0 &&
            LLVMGetValueKind(iv.v) == LLVMInstructionValueKind &&
            LLVMGetInstructionOpcode(iv.v) == LLVMPHI)
        {
            unsigned ni = LLVMCountIncoming(iv.v);
            for (unsigned e = 0; e < ni; ++e)
            {
                LLVMValueRef w = LLVMGetIncomingValue(iv.v, e);
                auto it = result.regOf.find(w);
                if (it == result.regOf.end())
                    continue;
                int r = it->second;
                bool touch = false;
                if (used[r])
                {
                    // Le registre n'est occupé que par l'entrante elle-meme,
                    // et son intervalle se termine a l'entree du phi.
                    for (Interval *a : active)
                        if (a->reg == r && a->v == w && a->end == iv.start)
                        {
                            touch = true;
                            break;
                        }
                    if (!touch)
                        continue;
                }
                bool conflict = false;
                for (const auto &fi : forcedIv)
                    if (fi.second == r && overlaps(iv, *fi.first))
                    {
                        conflict = true;
                        break;
                    }
                if (!conflict)
                {
                    iv.pref = r;
                    shareTouch = touch;
                    break;
                }
            }
        }

        int chosen = -1;
        auto pick = [&](int first, int last) {
            for (int r = first; r <= last; ++r)
                if (!used[r])
                    return r;
            return -1;
        };
        // Parametre entrant, resultat d'appel ou phi coalesce : garder le
        // registre prefere supprime la copie correspondante.
        if (iv.pref >= 0 && (!used[iv.pref] || shareTouch))
            chosen = iv.pref;
        else if (iv.crosses)
        {
            chosen = pick(abi::kCalleeFirst, abi::kCalleeLast);
        }
        else
        {
            // Pool caller-saved elargi : t6..t8 + r0/fp, qui ne sont pas
            // utilises par le code genere.
            for (int r : abi::kCallerRegs)
                if (!used[r])
                {
                    chosen = r;
                    break;
                }
            if (chosen < 0)
                chosen = pick(abi::kCalleeFirst, abi::kCalleeLast);
        }
        if (chosen >= 0)
        {
            iv.reg = chosen;
            result.regOf[iv.v] = chosen;
            active.push_back(&iv);
        }
    }

    for (const auto &kv : forcedRet)
        result.regOf[kv.first] = abi::kReturnReg;
    for (const auto &kv : forcedArg)
        result.regOf[kv.first] = kv.second;

    // Registres callee-saved a sauvegarder/restaurer.
    bool usedCallee[32] = {false};
    for (const auto &kv : result.regOf)
        if (kv.second >= abi::kCalleeFirst && kv.second <= abi::kCalleeLast)
            usedCallee[kv.second] = true;
    for (int r = abi::kCalleeFirst; r <= abi::kCalleeLast; ++r)
        if (usedCallee[r])
            result.calleeUsed.push_back(r);

    // Callee-saved du banc FPU (vs0..vs19 = v28..v47).
    bool usedFloatCallee[64] = {false};
    for (const auto &kv : result.floatRegOf)
        if (kv.second >= abi::kFloatCalleeFirst &&
            kv.second <= abi::kFloatCalleeLast)
            usedFloatCallee[kv.second] = true;
    for (int r = abi::kFloatCalleeFirst; r <= abi::kFloatCalleeLast; ++r)
        if (usedFloatCallee[r])
            result.floatCalleeUsed.push_back(r);
    return result;
}

} // namespace dsc
