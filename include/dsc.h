#pragma once

// =============================================================================
// DSC - compilateur C vers AX (AltairX)
//
// API publique. Le backend consomme de l'IR LLVM deja optimise et produit un
// Program AX ; l'encodeur/linker integre le transforme en ROM brute chargee
// par la VM AX.
// =============================================================================

#include <llvm-c/Types.h>

#include "dsc/ax_builder.h"
#include "dsc/ax_ir.h"
#include "dsc/dump.h"
#include "dsc/encode.h"
#include "dsc/link.h"
#include "dsc/passes.h"

namespace dsc
{

// Abaisse un module LLVM (deja optimise) en programme AX.
// includeRuntime=false permet de fournir son propre point d'entree / runtime
// (le module doit alors definir _start).
void lowerModule(LLVMModuleRef mod, Program &prog, uint32_t stackTop = STACK_TOP,
                 bool includeRuntime = true);

} // namespace dsc
