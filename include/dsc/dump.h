#pragma once

#include <string>

#include "dsc/ax_ir.h"

namespace dsc
{

// Produit un listing assembleur AX lisible a partir du programme.
std::string emitAsm(const Program &prog, uint32_t codeBase = CODE_BASE);

} // namespace dsc
