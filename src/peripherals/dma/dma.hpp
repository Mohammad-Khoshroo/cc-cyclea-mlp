#ifndef DMA_HPP
#define DMA_HPP

#include <systemc.h>
#include <memory>
#include <map>
#include <string>
#include <tuple>
#include <cstdint>

#include "include/bus-interface/slave/slave_module.hpp"
#include "distributor.hpp"
#include "config.hpp"
#include "sync.hpp"
#include "libs/cc-vrapi/cc_vrapi.hpp"

using namespace sc_dt;
using namespace ccvr::cast;
using namespace ccvr::report;

// ============================================================================
// DMA — Direct Memory Access controller
//
// Modes:
//   1: config_done  (configuration complete, ready to transfer)
//   2: Ld           (load: read from global memory → write to exclusive bus)
//   3: St           (store: read from exclusive bus → write to global memory)
//
// Sync flow (event-based):
//   1. Master writes mode=1 → config_done_ev fires
//   2. evalTransfer wakes, calls initialize(), waits for start_transfer_ev
//   3. Master writes mode=2 or 3 → start_transfer_ev fires
//   4. evalTransfer performs the transfer
//   5. On completion: transfer_done=true, transfer_done_ev fires
//   6. Master polls transfer_done via read at config address 4
// ============================================================================

template<int A_WIDTH, int D_WIDTH>
class DMA : public sc_module {

    using addr_t = sc_lv<A_WIDTH>;
    using data_t = sc_lv<D_WIDTH>;

private:
    void initialize();
    void transfer_from_memory_to_other(int offset);
    void transfer_from_other_to_memory(int offset);
    void evalTransfer();

    DMA_sync sync_;

    // Register-style signals (config → transfer logic).
    // sc_buffer: causality-safe + traceable, no event propagation.
    sc_buffer<data_t> wordsNum;
    sc_buffer<addr_t> fromAddress;
    sc_buffer<addr_t> toAddress;
    sc_buffer<data_t> mode;

public:
    std::unique_ptr<DMA_configUnit<A_WIDTH, D_WIDTH>>          config;
    std::unique_ptr<sc_distributor_module<A_WIDTH, D_WIDTH>>   global;
    std::unique_ptr<sc_distributor_module<A_WIDTH, D_WIDTH>>   exclusive;

    sc_in<bool>       clk;
    sc_out<sc_logic>  interrupt;

    SC_HAS_PROCESS(DMA);

    DMA(sc_module_name name, TraceManager* tf,
        const std::map<std::string,
        std::tuple<sc_address_space*, uint64_t, uint64_t>>&addrMaps)
        : sc_module(name)
    {
        const std::string prefix = std::string(name);

        // ---- Config unit (slave submodule) ----
        if (auto it = addrMaps.find("config"); it != addrMaps.end())
        {
            config = std::make_unique<DMA_configUnit<A_WIDTH, D_WIDTH>>(
                (prefix + "_config").c_str(),
                tf,
                std::get<0>(it->second),
                std::get<1>(it->second),
                std::get<2>(it->second),
                sync_
            );

            config->clk(this->clk);
            config->wordsNum(this->wordsNum);
            config->fromAddress(this->fromAddress);
            config->toAddress(this->toAddress);
            config->mode(this->mode);
        }
        else {
            SC_REPORT_FATAL("DMA", "Missing address map for 'config'");
        }

        // ---- Global distributor (master submodule on main bus) ----
        global = std::make_unique<sc_distributor_module<A_WIDTH, D_WIDTH>>(
            (prefix + "_global").c_str(), tf);
        global->clk(this->clk);

        // ---- Exclusive distributor (master submodule on DMA bus) ----
        exclusive = std::make_unique<sc_distributor_module<A_WIDTH, D_WIDTH>>(
            (prefix + "_exclusive").c_str(), tf);
        exclusive->clk(this->clk);

        initialize();

        SC_THREAD(evalTransfer);
        sensitive << clk.pos();
    }

};

#include "dma.inl"

#endif // DMA_HPP