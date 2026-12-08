#pragma once

// =============================================================================
// Lowerer - LLVM IR vers AX IR
//
// Header interne (src/lower). Les definitions sont reparties par categorie
// dans les .cpp du meme dossier.
// =============================================================================

#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <functional>
#include <map>
#include <set>
#include <sstream>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>

#include <llvm-c/Core.h>

#include "dsc/ax_builder.h"
#include "dsc/ax_ir.h"

namespace dsc
{

[[noreturn]] void fail(const std::string &msg);
std::string valueName(LLVMValueRef v);
std::string valueDesc(LLVMValueRef v);
bool isInt(LLVMTypeRef t);
bool isFloat(LLVMTypeRef t);
bool isPtr(LLVMTypeRef t);
bool isVoid(LLVMTypeRef t);
unsigned intBits(LLVMTypeRef t);
bool isWide(LLVMTypeRef t);
uint32_t alignUp(uint32_t v, uint32_t a);
uint32_t structFieldOffset(LLVMTypeRef st, unsigned idx);
uint32_t typeAlign(LLVMTypeRef t);
uint32_t typeSize(LLVMTypeRef t);
int memSizeCode(LLVMTypeRef t);
std::string globalName(LLVMValueRef v);

class Lowerer
{
public:
    Lowerer(LLVMModuleRef mod, Program &prog);

    void run(uint32_t stackTop, bool includeRuntime);

private:
    struct Slot
    {
        uint32_t off = 0;
        uint32_t size = 4;
    };

    // Adresse indexee : base + (index << shift) + disp.
    struct IndexedGep
    {
        LLVMValueRef base = nullptr;
        LLVMValueRef index = nullptr;
        int shift = 0;
        int64_t disp = 0;
    };

    LLVMModuleRef mod_;
    Program &prog_;
    AxBuilder ax_;
    uint32_t stackTop_ = STACK_TOP;
    bool includeRuntime_ = true;

    std::unordered_map<LLVMValueRef, Slot> slots_;
    // Registre physique alloue a une valeur SSA (absent = valeur en pile).
    std::unordered_map<LLVMValueRef, int> regOf_;

    // Cache de la derniere adresse indexee calculee (base + index<<shift)
    // pour reutiliser le meme registre entre les champs d'un meme acces.
    LLVMValueRef idxCacheBase_ = nullptr;
    LLVMValueRef idxCacheIndex_ = nullptr;
    int idxCacheShift_ = 0;
    int idxCacheReg_ = -1;
    size_t idxCacheMark_ = 0;
    bool idxCacheValid_ = false;
    // Registre du banc FPU (v8..v47) alloue a une valeur float.
    std::unordered_map<LLVMValueRef, int> floatRegOf_;
    // Registres callee-saved (s0..s10) utilises par la fonction courante.
    std::vector<int> calleeUsed_;
    // Registres FPU callee-saved (vs0..vs19 = v28..v47).
    std::vector<int> floatCalleeUsed_;
    bool hasCalls_ = false;
    uint32_t frameSize_ = 0;
    uint32_t constTmpOff_ = 0;
    std::unordered_map<LLVMValueRef, uint32_t> allocaOff_;
    std::map<LLVMBasicBlockRef, int> bbLabel_;
    std::vector<LLVMValueRef> params_;
    uint32_t frameEnd_ = 8;
    int epilogue_ = -1;
    LLVMValueRef curFn_ = nullptr;

    // -- utilitaires de frame -------------------------------------------------

    uint32_t allocSlot(uint32_t size = 4, uint32_t align = 4);

    void emitAddrOfFrame(int dst, uint32_t off);

    void storeRegToSlot(int reg, uint32_t off, uint32_t size = 4, bool local = false);

    void loadSlotToReg(int reg, uint32_t off, uint32_t size = 4, bool local = false);

    // Allocation de registres par intervalles de vie, sur r7..r15.
    // Les valeurs dont l'intervalle traverse un appel sont laissees en pile
    // (l'appele peut ecraser les registres temporaires).
    void allocateRegisters(LLVMValueRef fn);

    void storeResult(LLVMValueRef inst, int reg);

    int regFor(LLVMValueRef v) const;

    // Registre FPU alloue a une valeur float (absent = valeur en pile).
    int floatRegFor(LLVMValueRef v) const;

    // Deplacement float vA = vB (fadd vA, vB, v63).
    void moveFloat(int dst, int src);

    // Retourne un registre contenant la valeur v : le registre alloue s'il
    // existe, sinon un scratch dans lequel la valeur est materialisee.
    int loadOperand(LLVMValueRef v, int scratch);

    // Registre de destination : registre alloue pour le resultat, sinon scratch.
    int resultReg(LLVMValueRef inst, int scratch);

    void addConstToReg(int dst, int base, int64_t value);

    // -- chargement de valeurs ------------------------------------------------

    void emitLi64(int dst, uint64_t v);

    void emitConstInt(int dst, LLVMValueRef c);

    bool tryConstGEP(LLVMValueRef c, std::string &sym, int64_t &off);

    void loadValue(LLVMValueRef v, int reg);

    // -- float ----------------------------------------------------------------

    void loadFloatOperand(LLVMValueRef v, int vreg);
    void storeFloatResult(LLVMValueRef inst, int vreg);
    void emitFloatCmp(LLVMValueRef inst);

    // -- GEP ------------------------------------------------------------------

    void emitGEP(LLVMValueRef gep, int dst);

    // Reconnait un GEP avec un seul index dynamique i32 et des offsets
    // constants avant/apres : base + (index << shift) + disp.
    bool analyzeIndexedGep(LLVMValueRef v, IndexedGep &out);

    // Vrai si tous les usages du GEP sont des loads qui peuvent consommer
    // directement la forme indexee (le GEP n'est alors pas materialise).
    bool allUsesAreIndexedLoads(LLVMValueRef gep);

    // Emet un Ldu/Fld indexe pour le load inst a partir du GEP analyse.
    void emitIndexedLoad(LLVMValueRef inst, const IndexedGep &ig, bool isFloat);

    // Verifie que le registre d'adresse indexee en cache n'a pas ete
    // ecrase et qu'aucun transfert de controle n'a eu lieu depuis.
    bool indexedCacheStillValid() const;

    // -- operations -----------------------------------------------------------

    // Decalage 64 bits natif : la VM masque le compteur a 63 bits.
    void emitShift64(int dst, int a, int b, bool left);

    void emitAShr(int dst, int src, int amount);

    // Sign-extend un i32 (bits 31..0) vers i64. La VM n'a pas de
    // sign-extend 64 bits direct : on construit le masque haut et on
    // l'OR conditionnellement si le bit 31 est set.
    void emitSExt32To64(int d, int src);

    void emitMask(int dst, int src, unsigned bits);

    void emitICmp(LLVMIntPredicate pred, int dst, int a, int b, bool wide);

    // -- copies de phi --------------------------------------------------------

    void emitPhiCopies(LLVMBasicBlockRef from, LLVMBasicBlockRef to);

    // -- branches -------------------------------------------------------------

    void emitCondToLabel(Op op, int condReg, int targetLabel, bool forward);

    // Vrai si toutes les utilisations de `v` sont la condition d'un `br`.
    // Dans ce cas le booleen n'a pas besoin d'etre stocke : emitCondBr
    // compare directement les operandes de l'icmp.
    bool icmpOnlyFeedsBranches(LLVMValueRef v);

    void emitCondBr(LLVMValueRef br, LLVMBasicBlockRef bb,
                    LLVMBasicBlockRef t, LLVMBasicBlockRef f);

    void emitSwitch(LLVMValueRef sw, LLVMBasicBlockRef bb);

    // -- appels / intrinsics --------------------------------------------------

    void emitMemCpy(LLVMValueRef call, bool memsetLike);

    bool isIntrinsicName(const std::string &n, const char *prefix);

    // Verifie qu'apres l'appel, le chemin ne contient que des phi/branches
    // inconditionnelles menant directement au `ret` (de la valeur d'appel ou
    // d'un void). C'est la condition pour transformer l'appel en saut.
    bool tailPathIsRet(LLVMValueRef call, LLVMValueRef v,
                       LLVMBasicBlockRef bb, int depth);

    // Vrai si un emplacement alloca ne peut contenir que des pointeurs surs
    // (arguments, globales, null...), donc jamais un pointeur vers notre
    // propre frame. Sert a reconnaitre `return g(p)` a -O0, ou clang passe
    // par un spill/reload de l'alloca avant l'appel.
    bool allocaHoldsSafePointers(LLVMValueRef slot, int depth);

    // Vrai si la valeur pointee peut designer la pile courante (alloca).
    // Sert a refuser un tail call markerless qui passerait un pointeur vers
    // notre frame : la restauration de SP le rendrait invalide.
    bool mayPointToStack(LLVMValueRef v, int depth = 0);

    static unsigned valueUseCount(LLVMValueRef v);

    // A -O0, clang stocke le resultat de l'appel dans l'alloca `retval`,
    // passe par un bloc de retour qui recharge l'alloca puis `ret`. Verifie
    // que le chemin depuis le store de l'appel jusqu'au `ret` ne fait que
    // recharger cette alloca (aucun autre store sur le chemin).
    bool callStoredThenReturned(LLVMValueRef call);

    // Un appel peut etre transforme en saut si le seul code qui suit mene
    // directement au `ret` (retour de la valeur d'appel ou void). LLVM ne
    // marque `tail` qu'avec optimisations ; on reconnait aussi le motif
    // `ret call` et le retour via l'alloca `retval` a -O0, sauf si un
    // argument pointe vers notre pile.
    bool isTailCall(LLVMValueRef call);

    // Restauration commune a l'epilogue et aux tail calls.
    void emitRestoreFrame();

    void emitCall(LLVMValueRef call, LLVMValueRef inst);

    // -- instructions ---------------------------------------------------------

    void emitInstruction(LLVMValueRef inst, LLVMBasicBlockRef bb);

    // -- fonction -------------------------------------------------------------

    // Alloue les emplacements memoire restants : uniquement les valeurs qui
    // n'ont pas obtenu de registre, plus le stockage des alloca et les
    // temporaires de copie parallele des phi.
    void assignSlots(LLVMValueRef fn);

    void emitFunction(LLVMValueRef fn);

    // -- donnees globales -----------------------------------------------------

    void emitConstBytes(LLVMValueRef c, LLVMTypeRef t, std::vector<uint8_t> &out);

    void collectGlobals();

    // -- runtime --------------------------------------------------------------

#ifndef DSC_NO_RUNTIME
    void emitRuntime();
#endif
};

} // namespace dsc
