#pragma once

// =============================================================================
// Allocation de registres AX
//
// L'algorithme travaille sur l'IR LLVM mais reste independant de Lowerer :
// les quelques predicats qui dependent du lowering sont injectes via des
// hooks.
// =============================================================================

#include <functional>
#include <unordered_map>
#include <vector>

#include <llvm-c/Types.h>

#include "dsc/ax_ir.h"

namespace dsc
{

struct RegAllocHooks
{
    std::function<bool(LLVMValueRef)> isTailCall;
    std::function<bool(LLVMValueRef)> icmpOnlyFeedsBranches;
};

struct RegAllocResult
{
    std::unordered_map<LLVMValueRef, int> regOf;
    std::vector<int> calleeUsed;
    // Banc FPU : valeurs float allouees dans v8..v27 (caller) ou
    // v28..v47 (callee). Absent = valeur gardee en pile.
    std::unordered_map<LLVMValueRef, int> floatRegOf;
    std::vector<int> floatCalleeUsed;
    bool hasCalls = false;
};

RegAllocResult allocateRegisters(LLVMValueRef fn,
                                 const std::vector<LLVMValueRef> &params,
                                 const RegAllocHooks &hooks);

} // namespace dsc
