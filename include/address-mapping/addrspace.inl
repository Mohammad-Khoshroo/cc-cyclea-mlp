#ifndef ADDR_SPACE_IMP_INL
#define ADDR_SPACE_IMP_INL

#include "addrmap.hpp"
#include "utils.hpp"
#include <iostream>
#include <algorithm>
#include <format>

inline uint16_t sc_address_space::getNextModuleID() const { return nextModuleID; }
inline size_t sc_address_space::getAllocationCount() const { return allocations.size(); }


inline bool sc_address_space::has_conflict(uint64_t startAddr, uint64_t size) const {

    uint64_t endAddr = startAddr + size - 1;

    for (const auto& pair : allocations) {
        const AllocationInfo& existing = pair.second;

        if (!(endAddr < existing.startAddr || startAddr > existing.endAddr)) {

            const uint64_t overlapStart = std::max(startAddr, existing.startAddr);
            const uint64_t overlapEnd = std::min(endAddr, existing.endAddr);
            const uint64_t overlapSize = overlapEnd - overlapStart + 1;

            const auto msg = std::format(
                "conflict detected!\n"
                "  New allocation    : range=[0x{:x} - 0x{:x}], size={}\n"
                "  Existing module   : '{}' (ID={}), range=[0x{:x} - 0x{:x}], size={}\n"
                "  conflict region    : range=[0x{:x} - 0x{:x}], size={} bytes ({} bits)",
                startAddr, endAddr, size,
                existing.moduleName, existing.moduleID,
                existing.startAddr, existing.endAddr, existing.size,
                overlapStart, overlapEnd, overlapSize, overlapSize * 8
            );

            SC_REPORT_FATAL("ADDR_SPACE", msg.c_str());
            return true;
        }
    }
    return false;
}


inline bool sc_address_space::allocate(uint64_t startAddr, uint64_t size, const std::string& moduleName) {

    if (size == 0) {
        SC_REPORT_ERROR("ADDR_SPACE",
            "Allocation failed: size must be greater than 0");
        return false;
    }
    if (has_conflict(startAddr, size)) { return false; }

    // set name if it doesn't pass to function
    std::string finalModuleName = moduleName.empty()
        ? ("Module_" + std::to_string(nextModuleID))
        : moduleName;

    allocations[startAddr] = AllocationInfo(startAddr, size, nextModuleID, finalModuleName);
    ++nextModuleID;
    return true;
}

// It's for finding out, is this address allocated to one module or not? then which one?
inline bool sc_address_space::isAllocated(uint64_t address, const AllocationInfo*& allocInfo) const {
    for (const auto& pair : allocations) {
        const AllocationInfo& alloc = pair.second;
        if (address >= alloc.startAddr && address <= alloc.endAddr) {
            allocInfo = &alloc;
            return true;
        }
    }
    return false;
}

inline bool sc_address_space::isAllocated(uint64_t address) const {

    for (const auto& pair : allocations) {
        const AllocationInfo& alloc = pair.second;
        if (address >= alloc.startAddr && address <= alloc.endAddr) { return true; }
    }

    return false;
}
inline bool sc_address_space::isFree(uint64_t address) const {
    return !isAllocated(address);
}


inline bool sc_address_space::deallocate(uint64_t startAddr) {
    auto it = allocations.find(startAddr);
    if (it != allocations.end()) {
        const auto msg = std::format(
            "Deallocated module '{}' (range=[{}])",
            it->second.moduleName,
            hex_range(it->second.startAddr, it->second.endAddr)
        );
        SC_REPORT_INFO("ADDR_SPACE", msg.c_str());
        allocations.erase(it);
        return true;
    }

    const auto msg = std::format(
        "Deallocate failed: no allocation found at {}",
        hex_val(startAddr)
    );
    SC_REPORT_ERROR("ADDR_SPACE", msg.c_str());
    return false;
}


inline bool sc_address_space::deallocateByModule(uint16_t moduleID) {
    for (auto it = allocations.begin(); it != allocations.end(); ++it) {
        if (it->second.moduleID == moduleID) {
            const auto msg = std::format(
                "Deallocated module '{}' (range=[{}])",
                it->second.moduleName,
                hex_range(it->second.startAddr, it->second.endAddr)
            );
            SC_REPORT_INFO("ADDR_SPACE", msg.c_str());
            allocations.erase(it);
            return true;
        }
    }

    const auto msg = std::format(
        "Deallocate failed: no allocation found for module ID {}", moduleID
    );
    SC_REPORT_ERROR("ADDR_SPACE", msg.c_str());
    return false;
}

inline void sc_address_space::printAllocations() const {
    if (allocations.empty()) {
        std::cout << "No allocations found.\n";
        return;
    }

    std::cout << "\n=== Address Space Allocations ===\n";
    for (const auto& pair : allocations) {
        const AllocationInfo& alloc = pair.second;
        std::cout << std::format(
            "Module ID: {}, Name: {}, Range: [0x{:x} - 0x{:x}], Size: 0x{:x}\n",
            alloc.moduleID, alloc.moduleName,
            alloc.startAddr, alloc.endAddr, alloc.size
        );
    }
    std::cout << "=================================\n";
}


inline std::vector<std::pair<uint64_t, uint64_t>>
sc_address_space::findFreeRanges(uint64_t searchStart, uint64_t searchEnd) const {
    std::vector<std::pair<uint64_t, uint64_t>> freeRanges;

    // ERROR Handling
    if (searchEnd < searchStart) {
        SC_REPORT_ERROR("ADDR_SPACE",
            std::format("findFreeRanges: invalid range - searchEnd (0x{:x}) < searchStart (0x{:x}). Returning empty.",
                searchEnd, searchStart).c_str());
        return freeRanges;
    }

    if (allocations.empty()) {
        freeRanges.emplace_back(searchStart, searchEnd - searchStart + 1);
        const auto msg = std::format(
            "findFreeRanges: address space is empty — entire range is free: "
            "[0x{:x} - 0x{:x}], size={}",
            searchStart, searchEnd, searchEnd - searchStart + 1
        );
        SC_REPORT_INFO("ADDR_SPACE", msg.c_str());
        return freeRanges;
    }

    uint64_t currentPos = searchStart;

    for (const auto& pair : allocations) {
        const AllocationInfo& alloc = pair.second;

        // Skip allocations entirely before the search window
        if (alloc.endAddr < searchStart) { continue; }
        // Stop search for modules out of range
        if (alloc.startAddr > searchEnd) { break; }


        if (currentPos < alloc.startAddr && alloc.startAddr <= searchEnd) {
            const uint64_t gapEnd = std::min(alloc.startAddr - 1, searchEnd);
            freeRanges.emplace_back(currentPos, gapEnd - currentPos + 1);
        }

        currentPos = std::max(currentPos, alloc.endAddr + 1);

        if (currentPos > searchEnd) {
            const auto msg = std::format(
                "findFreeRanges: search window exhausted at 0x{:x}",
                currentPos
            );
            SC_REPORT_INFO("ADDR_SPACE", msg.c_str());
            break;
        }
    }

    if (currentPos <= searchEnd) {
        freeRanges.emplace_back(currentPos, searchEnd - currentPos + 1);
    }
    
    return freeRanges;
}

#endif // ADDR_SPACE_IMP_INL