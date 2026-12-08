#pragma once

#include "dsc/ax_ir.h"

namespace dsc
{

// Passe peephole sur les instructions AX (copies, store->load, adresses).
void peephole(Program &prog);

} // namespace dsc
