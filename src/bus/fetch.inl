#ifndef MASTER_SLAVE_SHARED_BUS_FETCH
#define MASTER_SLAVE_SHARED_BUS_FETCH

#include "bus.hpp"

template <int mastersNum, int slavesNum, int A_WIDTH, int D_WIDTH>
    requires (mastersNum > 0 && slavesNum > 0 && A_WIDTH > 0 && D_WIDTH > 0)
void sc_bus<mastersNum, slavesNum, A_WIDTH, D_WIDTH>::fetchMaster()
{
    sc_mutex_lock lock(bus_mutex);

    bool successful = false;

    for (int i = 0; i < mastersNum; i++) {

        // In this implementation, masters that are connected earlier to the bus
        // (i.e., with lower indices in the priorities array) are given higher priority.
        // The priority list is initialized in the constructor and updated dynamically
        // after each successful arbitration.
        const int priorMaster = priorities[i];

        if ((priorMaster < 0) || (priorMaster >= mastersNum)) {
            const auto msg = std::format(
                "Invalid masterId ({}) in priority slot {}", priorMaster, i
            );
            SC_REPORT_FATAL(log_ctx().c_str(), msg.c_str());
            return;
        }

        if (requests[priorMaster].read() == SC_LOGIC_1) {
            // Round-robin: move the granted master to the back of the queue
            // Move priorities[i] to the end of the array by shifting all elements
            // after it one position to the left. This effectively rotates the priority
            // list so that the granted master gets the lowest priority in the next round.
            std::rotate(priorities + i, priorities + i + 1, priorities + mastersNum);
            selectedMaster = priorMaster;
            successful = true;
            break;
        }
    }

    if (!successful) {
        SC_REPORT_FATAL(log_ctx().c_str(),
            "Arbiter invoked but no master has a pending request");
        return;
    }
    else {
        const auto msg = std::format(
            "Master {} successfully fetched and granted (next priority queue rotated)", selectedMaster
        );
        SC_REPORT_INFO(log_ctx().c_str(), msg.c_str());
    }

}

template <int mastersNum, int slavesNum, int A_WIDTH, int D_WIDTH>
    requires (mastersNum > 0 && slavesNum > 0 && A_WIDTH > 0 && D_WIDTH > 0)
void sc_bus<mastersNum, slavesNum, A_WIDTH, D_WIDTH>::fetchSlave()
{
    bool successful = false;

    // fetch address
    const uint64_t _targetAddr = masterPortBundles[selectedMaster].address.read().to_uint64();
    const auto addrMsg = std::format(
        "Decoding master {} target address: 0x{:x}", selectedMaster, _targetAddr
    );
    SC_REPORT_INFO(log_ctx().c_str(), addrMsg.c_str());


    for (int i = 0; i < slavesNum; i++) 
    {        
        // Skip slots that have no slave attached yet
        if (!addressMaps[i]) continue;

        if (addressMaps[i]->is_cover(_targetAddr)) 
        {
            targetAddr = _targetAddr;

            const uint64_t _mappedAddr = addressMaps[i]->local(_targetAddr);
            mappedAddr = _mappedAddr;

            selectedSlave = i;
            successful = true;

            const auto msg = std::format(
                "Slave {} selected and successfully fetched — local offset: 0x{:x} (global: 0x{:x})",
                i, _mappedAddr, _targetAddr
            );
            SC_REPORT_INFO(log_ctx().c_str(), msg.c_str());
            break;
        }
    }

    if (!successful) {
        const auto msg = std::format(
            "Address 0x{:x} from master {} does not map to any slave",
            _targetAddr, selectedMaster
        );
        SC_REPORT_FATAL(log_ctx().c_str(), msg.c_str());
        return;
    }
 
    // Let mappedAddr/targetAddr stably set before arbiter reads them
    wait(SC_ZERO_TIME);
}

#endif // MASTER_SLAVE_SHARED_BUS_FETCH