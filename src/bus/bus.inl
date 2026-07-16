#ifndef MASTER_SLAVE_SHARED_BUS_INL
#define MASTER_SLAVE_SHARED_BUS_INL

#include "bus.hpp"

template <int mastersNum, int slavesNum, int A_WIDTH, int D_WIDTH>
    requires (mastersNum > 0 && slavesNum > 0 && A_WIDTH > 0 && D_WIDTH > 0)
void sc_bus<mastersNum, slavesNum, A_WIDTH, D_WIDTH>::initialize(TraceManager* tf, std::string module_name)
{
    for (int i = 0; i < slavesNum; i++) { addressMaps[i] = nullptr; }

    // Priority: masters connected early get higher initial priority
    for (int i = 0; i < mastersNum; i++)
    {
        priorities[i] = i;
        requests[i] = SC_LOGIC_0;

        if (tf) {
            const auto nm = std::format("{}.requests({})", module_name, i);
            tf->trace(requests[i], nm);
        }
    }

    is_there_request = SC_LOGIC_0;
    targetAddr = make_max_addr();
    mappedAddr = make_max_addr();

    if (tf) {
        tf->trace_with_group(is_there_request,"is_there_request", module_name);
        tf->trace_with_group(targetAddr,"targetAddr", module_name);
        tf->trace_with_group(mappedAddr,"mappedAddr", module_name);
    }
}

template <int mastersNum, int slavesNum, int A_WIDTH, int D_WIDTH>
    requires (mastersNum > 0 && slavesNum > 0 && A_WIDTH > 0 && D_WIDTH > 0)
void sc_bus<mastersNum, slavesNum, A_WIDTH, D_WIDTH>::checkRequest()
{
    while (true)
    {
        is_there_request = SC_LOGIC_0;
        bool OR_requests = false;

        for (int i = 0; i < mastersNum; i++) {
            const bool readBool = (masterPortBundles[i].read.read() == SC_LOGIC_1);
            const bool writeBool = (masterPortBundles[i].write.read() == SC_LOGIC_1);
            const bool orBool = (readBool || writeBool);

            requests[i] = orBool ? SC_LOGIC_1 : SC_LOGIC_0;
            OR_requests = (OR_requests || orBool);

            if (orBool) {
                const auto msg = std::format(
                    "Master {} requesting (read={}, write={})",
                    i, readBool, writeBool
                );
                SC_REPORT_INFO(log_ctx().c_str(), msg.c_str());
            }
        }

        is_there_request = OR_requests ? SC_LOGIC_1 : SC_LOGIC_0;
        // signal update propagate
        wait(SC_ZERO_TIME);

        if (is_there_request.read() == SC_LOGIC_1) {
            SC_REPORT_INFO(log_ctx().c_str(), "Request received");
        }

        wait();

    }
}


template <int mastersNum, int slavesNum, int A_WIDTH, int D_WIDTH>
    requires (mastersNum > 0 && slavesNum > 0 && A_WIDTH > 0 && D_WIDTH > 0)
void sc_bus<mastersNum, slavesNum, A_WIDTH, D_WIDTH>::arbiter()
{
    while (true)
    {
        // Wait until any master issues a request
        do { wait(); } while (is_there_request.read() != SC_LOGIC_1);

        // Select master + slave for this transaction
        fetchMaster();
        sc_master_portBundle<A_WIDTH, D_WIDTH>* master = &masterPortBundles[selectedMaster];
        
        fetchSlave();
        sc_slave_portBundle<A_WIDTH, D_WIDTH>* slave = &slavePortBundles[selectedSlave];


        // ============================================================
        // Master / Slave handshaking
        // ============================================================
        {
            // --- Phase 1: Master → Slave (request setup) ---
            slave->chipSelect = SC_LOGIC_1;
            master->ready = SC_LOGIC_0;

            slave->read = master->read;
            slave->write = master->write;
            slave->address = mappedAddr;
            slave->input = master->out;

            const auto phase1Msg = std::format(
                "Phase 1 (M to S): master {} → slave {} | addr=0x{:x} | data=0x{}",
                selectedMaster, selectedSlave,
                mappedAddr.read().to_uint64(),
                master->out.read().to_string()
            );
            SC_REPORT_INFO(log_ctx().c_str(), phase1Msg.c_str());

            // --- Wait for slave to assert ready ---
            do { wait(); } while (slave->ready.read() != SC_LOGIC_1);

            
            // --- Phase 2: Slave → Master (response) ---
            master->ready = SC_LOGIC_1;

            slave->chipSelect = SC_LOGIC_0;
            slave->read = SC_LOGIC_0;
            slave->write = SC_LOGIC_0;

            master->input = slave->out;

            const auto phase2Msg = std::format(
                "Phase 2 (S to M): slave {} → master {} | data=0x{}",
                selectedSlave, selectedMaster,
                slave->out.read().to_string()
            );
            SC_REPORT_INFO(log_ctx().c_str(), phase2Msg.c_str());
            // Wait one more clock before next arbitration cycle
            wait();
            master->ready = SC_LOGIC_0;

            SC_REPORT_INFO(log_ctx().c_str(), "Transaction completed");
        }
    }
}


#endif // MASTER_SLAVE_SHARED_BUS_INL