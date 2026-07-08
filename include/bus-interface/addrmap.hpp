#ifndef MASTER_SLAVE_BUS_ADDRESS_MAPPING_HPP
#define MASTER_SLAVE_BUS_ADDRESS_MAPPING_HPP

#include <systemc.h>
#include <cstdint>
#include <type_traits>
#include <string>
#include "libs/cc-vrapi/cc_vrapi.hpp"
#include <map>
#include <string>
#include <vector>
#include <iostream>

using namespace ccvr::cast;
using namespace sc_dt;

// Structure to hold allocation information
struct AllocationInfo {
    uint64_t startAddr;
    uint64_t size;
    uint64_t endAddr;
    uint16_t moduleID;
    std::string moduleName;

    AllocationInfo(uint64_t start, uint64_t sz, uint16_t id, const std::string& name)
        : startAddr(start), size(sz), moduleID(id), moduleName(name) {
        endAddr = startAddr + size - 1; // Inclusive end address
    }
};

class sc_address_space {
private:
    uint16_t nextModuleID = 1;
    std::map<uint64_t, AllocationInfo> allocations; // Key: start address, Value: allocation info

    // Check if a range overlaps with existing allocations
    bool hasOverlap(uint64_t startAddr, uint64_t size, AllocationInfo*& conflictInfo) {
        uint64_t endAddr = startAddr + size - 1;

        for (auto& pair : allocations) {
            const AllocationInfo& existing = pair.second;

            // Check for overlap: Two ranges overlap if one starts before the other ends
            if (!(endAddr < existing.startAddr || startAddr > existing.endAddr)) {
                conflictInfo = const_cast<AllocationInfo*>(&existing);
                return true;
            }
        }
        return false;
    }

public:
    sc_address_space() = default;

    // New allocation method with range specification
    bool allocate(uint64_t startAddr, uint64_t size, const std::string& moduleName = "") {

        if (size == 0) {
            std::cerr << "Error: Size must be greater than 0" << std::endl;
            return false;
        }

        AllocationInfo* conflictInfo = nullptr;
        if (hasOverlap(startAddr, size, conflictInfo)) {
            std::cout << "Allocation Failed!" << std::endl;
            std::cout << "Range [0x" << std::hex << startAddr << " - 0x" << (startAddr + size - 1) << "] ";
            std::cout << "overlaps with existing allocation:" << std::endl;
            std::cout << "  Module ID: " << std::dec << conflictInfo->moduleID << std::endl;
            std::cout << "  Module Name: " << conflictInfo->moduleName << std::endl;
            std::cout << "  Occupied Range: [0x" << std::hex << conflictInfo->startAddr
                << " - 0x" << conflictInfo->endAddr << "]" << std::dec << std::endl;
            return false;
        }

        // Allocation successful
        std::string finalModuleName = moduleName.empty() ? ("Module_" + std::to_string(nextModuleID)) : moduleName;
        allocations[startAddr] = AllocationInfo(startAddr, size, nextModuleID, finalModuleName);

        // std::cout << "Allocation Successful!" << std::endl;
        // std::cout << "  Module ID: " << nextModuleID << std::endl;
        // std::cout << "  Module Name: " << finalModuleName << std::endl;
        // std::cout << "  Address Range: [0x" << std::hex << startAddr
        //     << " - 0x" << (startAddr + size - 1) << "]" << std::dec << std::endl;

        nextModuleID++;
        return true;
    }

    // Check if an address is allocated and return module info
    bool isAllocated(uint64_t address, AllocationInfo*& allocInfo) const {
        for (const auto& pair : allocations) {
            const AllocationInfo& alloc = pair.second;
            if (address >= alloc.startAddr && address <= alloc.endAddr) {
                allocInfo = const_cast<AllocationInfo*>(&alloc);
                return true;
            }
        }
        return false;
    }

    // Check if an address is free
    bool isFree(uint64_t address) const {
        AllocationInfo* allocInfo;
        return !isAllocated(address, allocInfo);
    }

    // Free an allocation by start address
    bool deallocate(uint64_t startAddr) {
        auto it = allocations.find(startAddr);
        if (it != allocations.end()) {
            std::cout << "Deallocated: " << it->second.moduleName
                << " [0x" << std::hex << it->second.startAddr
                << " - 0x" << it->second.endAddr << "]" << std::dec << std::endl;
            allocations.erase(it);
            return true;
        }

        std::cout << "Error: No allocation found starting at 0x" << std::hex << startAddr << std::dec << std::endl;
        return false;
    }

    // Free an allocation by module ID
    bool deallocateByModule(uint16_t moduleID) {
        for (auto it = allocations.begin(); it != allocations.end(); ++it) {
            if (it->second.moduleID == moduleID) {
                std::cout << "Deallocated: " << it->second.moduleName
                    << " [0x" << std::hex << it->second.startAddr
                    << " - 0x" << it->second.endAddr << "]" << std::dec << std::endl;
                allocations.erase(it);
                return true;
            }
        }

        std::cout << "Error: No allocation found for module ID " << moduleID << std::endl;
        return false;
    }

    // Print all allocations
    void printAllocations() const {
        if (allocations.empty()) {
            std::cout << "No allocations found." << std::endl;
            return;
        }

        std::cout << "\n=== Address Space Allocations ===" << std::endl;
        for (const auto& pair : allocations) {
            const AllocationInfo& alloc = pair.second;
            std::cout << "Module ID: " << alloc.moduleID
                << ", Name: " << alloc.moduleName
                << ", Range: [0x" << std::hex << alloc.startAddr
                << " - 0x" << alloc.endAddr << "]"
                << ", Size: 0x" << alloc.size << std::dec << std::endl;
        }
        std::cout << "=================================" << std::endl;
    }

    // Find free ranges in a given span
    std::vector<std::pair<uint64_t, uint64_t>> findFreeRanges(uint64_t searchStart, uint64_t searchEnd) const {
        std::vector<std::pair<uint64_t, uint64_t>> freeRanges;

        if (allocations.empty()) {
            freeRanges.push_back({ searchStart, searchEnd - searchStart + 1 });
            return freeRanges;
        }

        uint64_t currentPos = searchStart;

        for (const auto& pair : allocations) {
            const AllocationInfo& alloc = pair.second;

            // Skip allocations that are completely before our search range
            if (alloc.endAddr < searchStart) continue;

            // Stop if allocation is completely after our search range
            if (alloc.startAddr > searchEnd) break;

            // If there's a gap before this allocation
            if (currentPos < alloc.startAddr && alloc.startAddr <= searchEnd) {
                uint64_t gapEnd = std::min(alloc.startAddr - 1, searchEnd);
                freeRanges.push_back({ currentPos, gapEnd - currentPos + 1 });
            }

            // Move current position past this allocation
            currentPos = std::max(currentPos, alloc.endAddr + 1);

            // If we've moved past our search range, we're done
            if (currentPos > searchEnd) break;
        }

        // Check for remaining free space at the end
        if (currentPos <= searchEnd) {
            freeRanges.push_back({ currentPos, searchEnd - currentPos + 1 });
        }

        return freeRanges;
    }

    uint16_t getNextModuleID() const { return nextModuleID; }
    size_t getAllocationCount() const { return allocations.size(); }
};

// Enhanced AddressMap class that works with the new address space

class AddressMap {
private:
    uint64_t startAddr = 0;
    uint64_t _size = 0;
    uint64_t endAddr = 0;
    uint16_t moduleID = 0;
    std::string moduleName;

public:
    // Constructor for specific range allocation
    AddressMap(uint64_t startAddress, uint64_t memorySize, sc_address_space* space, const std::string& name = "") {
        if (memorySize <= 0) {
            std::string errMsg = "You should give a positive memory size.";
            std::string ctx = "AddressMap Constructor";
            SC_REPORT_FATAL(ctx.c_str(), errMsg.c_str());
            // throw std::invalid_argument(errMsg);
        }

        if (!space->allocate(startAddress, memorySize, name)) {
            std::string errMsg = "Failed to allocate address range [0x" +
                std::to_string(startAddress) + " - 0x" +
                std::to_string(startAddress + memorySize - 1) + "]";
            std::string ctx = "AddressMap Constructor";
            SC_REPORT_FATAL(ctx.c_str(), errMsg.c_str());
            // throw std::runtime_error(errMsg);
        }

        startAddr = startAddress;
        _size = memorySize;
        endAddr = startAddr + _size - 1;
        moduleName = name.empty() ? ("Module_" + std::to_string(space->getNextModuleID() - 1)) : name;
    }

    // -------------------------
    // Address Coverage Check
    // -------------------------

    // Case 1: Integral types
    template<typename T>
    typename std::enable_if<
        std::is_integral<T>::value &&
        !std::is_floating_point<T>::value &&
        !std::is_same<T, bool>::value,
        bool >::type
        is_cover(T address) const {
        return (address >= startAddr && address < endAddr);
    }

    // Case 2: sc_lv<W>
    template<typename T>
    typename std::enable_if<is_sc_lv<T>::value, bool>::type
        is_cover(T& _address) const {
        uint64_t address = _address.to_uint64();
        return (address >= startAddr && address < endAddr);
    }

    // Case 3: sc_in<T> or sc_signal<T>
    template<typename T>
    typename std::enable_if<
        is_sc_in<T>::value || is_sc_signal<T>::value,
        bool >::type
        is_cover(T& _address) const {
        uint64_t address = _address.read().to_uint64();
        return (address >= startAddr && address < endAddr);
    }

    // -------------------------
    // Local Address Translation
    // -------------------------

    // Case 1: Integral types
    template<typename T>
    typename std::enable_if<
        std::is_integral<T>::value &&
        !std::is_floating_point<T>::value &&
        !std::is_same<T, bool>::value,
        uint64_t>::type
        local(T address) const {
        return address - startAddr;
    }

    // Case 2: sc_lv<W>
    template<typename T>
    typename std::enable_if<is_sc_lv<T>::value, uint64_t>::type
        local(T& _address) const {
        uint64_t address = _address.to_uint64();
        return address - startAddr;
    }

    // Case 3: sc_in<T> or sc_signal<T>
    template<typename T>
    typename std::enable_if<
        is_sc_in<T>::value || is_sc_signal<T>::value,
        uint64_t>::type
        local(T& _address) const {
        uint64_t address = _address.read().to_uint64();
        return address - startAddr;
    }

    uint64_t size() const { return _size; }
    uint64_t start() const { return startAddr; }
    uint64_t end() const { return endAddr; }
    std::string name() const { return moduleName; }
};

// Example usage and test function
void testAddressSpace() {
    std::cout << "=== Address Space Management Test ===" << std::endl;

    sc_address_space addrSpace;

    // Test various allocations
    std::cout << "\n--- Testing Allocations ---" << std::endl;
    addrSpace.allocate(0x1000, 0x500, "Memory_Controller");
    addrSpace.allocate(0x2000, 0x300, "UART_Controller");
    addrSpace.allocate(0x1200, 0x100, "GPIO_Controller");  // This should fail (overlap)
    addrSpace.allocate(0x3000, 0x400, "SPI_Controller");

    addrSpace.printAllocations();

    // Test address queries
    std::cout << "\n--- Testing Address Queries ---" << std::endl;
    AllocationInfo* allocInfo;
    uint64_t testAddr = 0x1100;
    if (addrSpace.isAllocated(testAddr, allocInfo)) {
        std::cout << "Address 0x" << std::hex << testAddr << " is allocated to: "
            << allocInfo->moduleName << std::dec << std::endl;
    }
    else {
        std::cout << "Address 0x" << std::hex << testAddr << " is free" << std::dec << std::endl;
    }

    // Test finding free ranges
    std::cout << "\n--- Finding Free Ranges in [0x0 - 0x4000] ---" << std::endl;
    auto freeRanges = addrSpace.findFreeRanges(0x0, 0x4000);
    for (const auto& range : freeRanges) {
        std::cout << "Free range: [0x" << std::hex << range.first
            << " - 0x" << (range.first + range.second - 1)
            << "], Size: 0x" << range.second << std::dec << std::endl;
    }

    // Test deallocation
    std::cout << "\n--- Testing Deallocation ---" << std::endl;
    addrSpace.deallocate(0x2000);  // Remove UART_Controller
    addrSpace.printAllocations();
}

#endif