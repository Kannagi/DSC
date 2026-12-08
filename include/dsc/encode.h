#pragma once

#include <cstdint>
#include <map>
#include <string>

#include "dsc/ax_ir.h"

namespace dsc
{

// Encode une instruction AX de 64 bits. Expose pour les tests / le dump.
uint64_t encodeInsn(const Insn &insn, uint32_t addr,
                    const std::map<int, uint32_t> &labels,
                    const std::map<std::string, uint32_t> &symbols);

} // namespace dsc
