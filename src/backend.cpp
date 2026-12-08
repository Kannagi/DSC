#include "dsc.h"

#include "lower/lowerer.h"

namespace dsc
{

void lowerModule(LLVMModuleRef mod, Program &prog, uint32_t stackTop,
                 bool includeRuntime)
{
    Lowerer l(mod, prog);
    l.run(stackTop, includeRuntime);
}

} // namespace dsc
