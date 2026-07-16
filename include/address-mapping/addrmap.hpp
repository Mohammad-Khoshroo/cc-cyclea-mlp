#ifndef ADDR_MAPPING_HPP
#define ADDR_MAPPING_HPP

#include <systemc.h>
#include <cstdint>
#include <string>
#include <map>
#include <vector>
#include <concepts>

#include "libs/cc-vrapi/cc_vrapi.hpp"

using namespace ccvr::cast;
using namespace ccvr::report;

struct AllocationInfo {

    uint64_t startAddr;
    uint64_t size;
    uint64_t endAddr;
    uint16_t moduleID;
    std::string moduleName;

    AllocationInfo() = default;
    AllocationInfo(uint64_t start, uint64_t sz, uint16_t id, const std::string& name)
        : startAddr(start),
        size(sz),
        moduleID(id),
        moduleName(name)
    {
        endAddr = start + sz - 1;
    }
};

class sc_address_space {
private:

    uint16_t nextModuleID = 1;

    std::map<uint64_t, AllocationInfo> allocations; // <startAddress, Info>

    bool has_conflict(uint64_t startAddr, uint64_t size) const;

public:

    sc_address_space() = default;

    bool allocate(uint64_t startAddr, uint64_t size, const std::string& moduleName = "");

    // It's for finding out, is this address allocated to one module or not? then which one?
    bool isAllocated(uint64_t address, const AllocationInfo*& allocInfo) const;
    bool isAllocated(uint64_t address) const;
    
    bool isFree(uint64_t address) const;
    bool deallocate(uint64_t startAddr);
    bool deallocateByModule(uint16_t moduleID);
    void printAllocations() const;

    // find all free ranges from start to end and return a vector
    std::vector<std::pair<uint64_t, uint64_t>> findFreeRanges(uint64_t searchStart, uint64_t searchEnd) const;

    uint16_t getNextModuleID() const;
    size_t getAllocationCount() const;
};


class AddressMap {
private:
    uint64_t startAddr = 0;
    uint64_t _size = 0;
    uint64_t endAddr = 0;
    uint16_t moduleID = 0;
    std::string moduleName;

public:
    AddressMap(uint64_t startAddress, uint64_t memorySize,
        sc_address_space* space,
        const std::string& name = "");

    // Address Coverage Check

    // Integral types (excluding bool)
    template<AddressIntegral T>
    bool is_cover(T address) const;

    // sc_lv<W>
    template<ScLv T>
    bool is_cover(T& _address) const;

    // sc_in<T> or sc_signal<T>
    template<ScPortOrSignal T>
    bool is_cover(T& _address) const;

    // Local Address Translation
    template<AddressIntegral T>
    uint64_t local(T address) const;

    template<ScLv T>
    uint64_t local(T& _address) const;

    template<ScPortOrSignal T>
    uint64_t local(T& _address) const;

    uint64_t size() const;
    uint64_t start() const;
    uint64_t end() const;
    std::string name() const;
};

#include "addrmap.inl"
#include "addrspace.inl"

#endif // ADDR_MAPPING_HPP
