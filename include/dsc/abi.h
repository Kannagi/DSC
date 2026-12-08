#pragma once

// =============================================================================
// ABI AX - registres d'appel, sauvegardes et disposition de frame
// =============================================================================

#include <cstddef>
#include <cstdint>
#include <vector>

#include "dsc/ax_ir.h"

namespace dsc
{

class AxBuilder;

namespace abi
{

constexpr int kArgCount = 8;
constexpr int kArgFirst = REG_ARG0;
constexpr int kArgLast = REG_ARG7;
constexpr int kReturnReg = REG_RET;
constexpr int kLinkReg = REG_LR;

// Banc FPU (registres v) : v0..v7 arguments/retour, v8..v27 caller-saved,
// v28..v47 callee-saved, v61/v62 reserves VM (accumulateur FMA),
// v63 = 0.0.
constexpr int kFloatArgCount = 8;
constexpr int kFloatArgFirst = 0;
constexpr int kFloatArgLast = 7;
constexpr int kFloatReturnReg = 0;
constexpr int kFloatCallerFirst = 8;
constexpr int kFloatCallerLast = 27;
constexpr int kFloatCalleeFirst = 28;
constexpr int kFloatCalleeLast = 47;
constexpr int kFloatScratch0 = 0;
constexpr int kFloatScratch1 = 1;
constexpr int kFloatScratch2 = 2;
constexpr int kFloatZero = 63;

constexpr int kCalleeFirst = REG_CALLEE_FIRST;
constexpr int kCalleeLast = REG_CALLEE_LAST;
constexpr int kCallerFirst = REG_CALLER_FIRST;
constexpr int kCallerLast = REG_CALLER_LAST;

// Pool caller-saved reellement allouable. En plus de t6..t8, on utilise
// r0 et fp (r30), que le code genere n'utilise pas : cela evite de
// sauvegarder des callee-saved pour les fonctions sans appel.
constexpr int kCallerRegs[] = {26, 27, 28, 0, REG_FP};
constexpr int kCallerRegCount =
    (int)(sizeof(kCallerRegs) / sizeof(kCallerRegs[0]));

constexpr uint32_t kFrameAlign = 8;
constexpr uint32_t kLinkSaveSize = 4;
constexpr uint32_t kGprSaveSize = 8;
constexpr uint32_t kFloatSaveSize = 4;

int argReg(int index);
bool isCalleeSaved(int reg);
bool isCallerSaved(int reg);

// LR est stocke a l'offset 0 ; les callee-saved commencent au prochain
// multiple de 8.
uint32_t calleeSaveBase(bool hasCalls);
uint32_t calleeSaveOffset(bool hasCalls, std::size_t index);
uint32_t saveAreaEnd(bool hasCalls, std::size_t calleeCount);

// Zone de sauvegarde des registres FPU callee-saved (vs), placee apres
// les sauvegardes entieres. Chaque registre occupe 4 octets.
uint32_t floatSaveBase(bool hasCalls, std::size_t calleeCount);
uint32_t floatSaveOffset(bool hasCalls, std::size_t calleeCount,
                         std::size_t index);
uint32_t saveAreaEnd(bool hasCalls, std::size_t calleeCount,
                     std::size_t floatCalleeCount);
uint32_t frameSize(uint32_t frameEnd, bool hasCalls, std::size_t calleeCount,
                   std::size_t floatCalleeCount = 0);

void emitPrologue(AxBuilder &builder, uint32_t frameSize, bool hasCalls,
                  const std::vector<int> &calleeUsed,
                  const std::vector<int> &floatCalleeUsed = {});
void emitEpilogue(AxBuilder &builder, uint32_t frameSize, bool hasCalls,
                  const std::vector<int> &calleeUsed,
                  const std::vector<int> &floatCalleeUsed = {});

} // namespace abi
} // namespace dsc
