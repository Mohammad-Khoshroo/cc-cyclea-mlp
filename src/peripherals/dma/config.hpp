#ifndef DMA_CONFIG_HPP
#define DMA_CONFIG_HPP

#include <systemc.h>
#include <string>
#include <cstdint>
#include <format>

#include "include/bus-interface/slave/slave_module.hpp"
#include "sync.hpp"
#include "libs/cc-vrapi/cc_vrapi.hpp"

using namespace sc_dt;
using namespace ccvr::cast;
using namespace ccvr::report;

template<int, int> class DMA;

template<int A_WIDTH, int D_WIDTH>
class DMA_configUnit : public sc_slave_module<A_WIDTH, D_WIDTH> {

    using addr_t = sc_lv<A_WIDTH>;
    using data_t = sc_lv<D_WIDTH>;

private:
    void evalConfig();

protected:
    // ✅ sync reference — this was missing!
    DMA_sync& sync_;

    sc_out<data_t>   wordsNum;
    sc_out<addr_t>   fromAddress;
    sc_out<addr_t>   toAddress;
    sc_out<data_t>   mode;

    template<int, int> friend class DMA;

public:
    SC_HAS_PROCESS(DMA_configUnit);

    // ✅ Constructor now takes DMA_sync& as last parameter
    DMA_configUnit(sc_module_name name, TraceManager* tf,
                   sc_address_space* space,
                   uint64_t startAddress, uint64_t memorySize,
                   DMA_sync& sync)
        : sc_slave_module<A_WIDTH, D_WIDTH>(name, tf, space, startAddress, memorySize)
        , sync_(sync)
    {
        if (tf) {
            const std::string prefix = std::string(name);
            tf->trace(fromAddress, prefix + ".fromAddress");
            tf->trace(toAddress,   prefix + ".toAddress");
            tf->trace(wordsNum,    prefix + ".wordsNum");
            tf->trace(mode,        prefix + ".mode");
        }

        SC_THREAD(evalConfig);
        this->sensitive << this->clk.pos();
    }
};

// ============================================================================
// 
// Address map:
//   WRITE 0: wordsNum        READ 4: transfer_done (status)
//   WRITE 1: fromAddress
//   WRITE 2: toAddress
//   WRITE 3: mode (1=config_done, 2=Ld, 3=St)
//
// Mode writes fire events:
//   mode == 1 → sync_.config_done_ev.notify()
//   mode == 2 → sync_.start_transfer_ev.notify()
//   mode == 3 → sync_.start_transfer_ev.notify()
// ============================================================================

template<int A_WIDTH, int D_WIDTH>
void DMA_configUnit<A_WIDTH, D_WIDTH>::evalConfig()
{
    while (true)
    {
        this->ready = SC_LOGIC_0;
        this->out   = 0;

        do { wait(this->clk.posedge_event()); }
        while (this->chipSelect.read() != SC_LOGIC_1);

        const uint64_t localAddress = this->address.read().to_uint64() / 4;

        if (this->write.read() == SC_LOGIC_1)
        {
            switch (localAddress) {
                case 0:
                    wordsNum = this->input.read();
                    SC_REPORT_INFO("DMA-Config",
                        std::format("wordsNum = 0x{}", this->input.read().to_string()).c_str());
                    break;
                case 1:
                    fromAddress = this->input.read();
                    SC_REPORT_INFO("DMA-Config",
                        std::format("fromAddress = 0x{}", this->input.read().to_string()).c_str());
                    break;
                case 2:
                    toAddress = this->input.read();
                    SC_REPORT_INFO("DMA-Config",
                        std::format("toAddress = 0x{}", this->input.read().to_string()).c_str());
                    break;
                case 3: {
                    mode = this->input.read();
                    const uint64_t m = this->input.read().to_uint64();
                    SC_REPORT_INFO("DMA-Config",
                        std::format("mode = {}", m).c_str());

                    if (m == 1) {
                        sync_.config_done_ev.notify();
                    } else if (m == 2 || m == 3) {
                        sync_.start_transfer_ev.notify();
                    }
                    break;
                }
                default:
                    SC_REPORT_ERROR("DMA-Config",
                        std::format("Invalid write address {} in config state",
                                    localAddress).c_str());
                    break;
            }
        }
        else if (this->read.read() == SC_LOGIC_1)
        {
            if (localAddress == 4) {
                sc_lv<D_WIDTH> val = 0;
                val[0] = sync_.transfer_done ? SC_LOGIC_1 : SC_LOGIC_0;
                this->out = val;
            } else {
                SC_REPORT_ERROR("DMA-Config",
                    std::format("Invalid read address {} for process check",
                                localAddress).c_str());
            }
        }

        this->ready = SC_LOGIC_1;
        wait(this->clk.posedge_event());
    }
}

#endif // DMA_CONFIG_HPP