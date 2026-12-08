#pragma once

#include <cstdint>
#include <map>
#include <string>
#include <vector>

#include "dsc/ax_ir.h"

namespace dsc
{

struct LinkResult
{
    std::vector<uint8_t> rom;
    std::map<std::string, uint32_t> symbols;
    uint32_t codeEnd = CODE_BASE;
    uint32_t dataEnd = CODE_BASE;
};

LinkResult link(Program &prog, uint32_t codeBase = CODE_BASE,
                uint32_t stackTop = STACK_TOP);

} // namespace dsc
