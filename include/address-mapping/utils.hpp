#ifndef ADDRMAP_UTILS
#define  ADDRMAP_UTILS
#include <format>
#include <cstdint>
#include <string>

inline std::string hex_range(uint64_t start, uint64_t end) { return std::format("0x{:x} - 0x{:x}", start, end); }
inline std::string hex_val(uint64_t v) { return std::format("0x{:x}", v); }

#endif //  ADDRMAP_UTILS