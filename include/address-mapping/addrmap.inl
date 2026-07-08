#ifndef ADDR_MAPPING_IMP_INL
#define ADDR_MAPPING_IMP_INL

#include "addrmap.hpp"
#include "utils.hpp"
#include <iostream>
#include <algorithm>
#include <format>

inline uint64_t AddressMap::size() const { return _size; }
inline uint64_t AddressMap::start() const { return startAddr; }
inline uint64_t AddressMap::end() const { return endAddr; }
inline std::string AddressMap::name() const { return moduleName; }


inline AddressMap::AddressMap(uint64_t startAddress, uint64_t memorySize, sc_address_space* space, const std::string& name) {
    if (memorySize == 0) {
        SC_REPORT_FATAL("ADDR_MAP", "You should give a positive memory size.");
        return;
    }

    if (space == nullptr) {
        SC_REPORT_FATAL("ADDR_MAP", "space pointer is null.");
        return;
    }

    // allocation failed
    if (!space->allocate(startAddress, memorySize, name)) {
        const auto msg = std::format(
            "Constructor failed: could not allocate range [{}] (size={})",
            hex_range(startAddress, startAddress + memorySize - 1),
            memorySize
        );
        SC_REPORT_FATAL("ADDR_MAP", msg.c_str());
        return;
    }

    startAddr = startAddress;
    _size = memorySize;
    endAddr = startAddr + _size - 1;
    moduleName = name.empty()
        ? std::format("Module_{}", space->getNextModuleID() - 1)
        : name;
}

// ------------------------------------
// is this address-mapping cover the address or not
// ------------------------------------
// Integral types
template<AddressIntegral T>
inline bool AddressMap::is_cover(T address) const { return address >= startAddr && address <= endAddr; }

// sc_lv<W>
template<ScLv T>
inline bool AddressMap::is_cover(T& _address) const {
    const uint64_t address = _address.to_uint64();
    return address >= startAddr && address <= endAddr;
}

// sc_in<T> or sc_signal<T>
template<ScPortOrSignal T>
inline bool AddressMap::is_cover(T& _address) const {
    const uint64_t address = _address.read().to_uint64();
    return address >= startAddr && address <= endAddr;
}
// -----------------------------------
// calculate the local address from address-mapping
// -----------------------------------
// Integral types
template<AddressIntegral T>
inline uint64_t AddressMap::local(T address) const { return address - startAddr; }

// sc_lv<W>
template<ScLv T>
inline uint64_t AddressMap::local(T& _address) const {
    const uint64_t address = _address.to_uint64();
    return address - startAddr;
}

// sc_in<T> or sc_signal<T>
template<ScPortOrSignal T>
inline uint64_t AddressMap::local(T& _address) const {
    const uint64_t address = _address.read().to_uint64();
    return address - startAddr;
}

#endif // ADDR_MAPPING_IMP_INL
