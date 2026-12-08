#include "lower/lowerer.h"

#include "dsc/abi.h"
#include "dsc/regalloc.h"

namespace dsc
{

Lowerer::Lowerer(LLVMModuleRef mod, Program &prog)
    : mod_(mod), prog_(prog), ax_(prog)
{
}

void Lowerer::run(uint32_t stackTop, bool includeRuntime)
{
    stackTop_ = stackTop;
    includeRuntime_ = includeRuntime;
#ifdef DSC_NO_RUNTIME
    includeRuntime_ = false;
#endif

    // La runtime par defaut appelle main : elle est requise seulement si on
    // l'emet. Avec --no-runtime, l'utilisateur fournit son propre point
    // d'entree (_start) et peut ne pas definir main.
    if (includeRuntime_)
    {
        bool hasMain = false;
        for (LLVMValueRef f = LLVMGetFirstFunction(mod_); f;
             f = LLVMGetNextFunction(f))
        {
            if (valueName(f) == "main" && LLVMGetFirstBasicBlock(f))
                hasMain = true;
        }
        if (!hasMain)
            fail("aucune fonction 'main' definie");
    }

#ifndef DSC_NO_RUNTIME
    if (includeRuntime_)
        emitRuntime();
#endif

    for (LLVMValueRef f = LLVMGetFirstFunction(mod_); f;
         f = LLVMGetNextFunction(f))
    {
        std::string n = valueName(f);
        if (includeRuntime_ &&
            (n == "_start" || n == "__dsc_write" || n == "__dsc_read"))
            continue;
        if (LLVMGetFirstBasicBlock(f))
            emitFunction(f);
    }
    collectGlobals();
}

} // namespace dsc
