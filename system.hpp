#ifndef SYSTEM_HPP
#define SYSTEM_HPP

#include <systemc.h>
#include <memory>
#include <map>
#include <string>
#include <tuple>
#include <vector>
#include <cstdint>

#include "include/def.hpp"
#include "src/peripherals/peripherals.hpp"
#include "src/bus/bus.hpp"
#include "include/address-mapping/addrmap.hpp"
#include "src/core/AFTAB/wrapper.hpp"
#include "libs/cc-vrapi/cc_vrapi.hpp"

using namespace sc_dt;
using namespace ccvr::cast;
using namespace ccvr::report;
using namespace ccvr::trace;

class System : public sc_module {

    using data32_t = sc_lv<32>;
    using addr32_t = sc_lv<32>;
    using data16_t = sc_lv<16>;
    using addr16_t = sc_lv<16>;
    using data8_t = sc_lv<8>;
    using addr8_t = sc_lv<8>;

    sc_clock clk;

    std::unique_ptr<sc_address_space> global_space;
    std::unique_ptr<sc_address_space> DMA_space;

    std::unique_ptr<sc_bus<2, 3, 32, 32>> global_bus;
    std::unique_ptr<sc_bus<1, 1, 32, 32>> DMA_bus;

    std::shared_ptr<Memory<32, 8>>                  memory;
    std::unique_ptr<memory_wrapper8to32<32>>        mem_wrapper;

    std::shared_ptr<AFTAB::ISS>                     iss;
    std::unique_ptr<AFTAB::iss_wrapperto32>         iss_wrapper;

    std::unique_ptr<DMA<32, 32>>                    dma;
    std::unique_ptr<MMA<32, 32>>                    mma;

    sc_signal<sc_logic> dma_interrupt;
    sc_signal<sc_logic> mma_interrupt;
    sc_signal<data16_t> reservedInterruptSignals_combined;
    sc_signal<sc_lv<6>>  iss_interruptSignals;
    sc_signal<sc_logic>  iss_interruptProcessing;

    void combine_interrupts();
    void setup_address_spaces();
    void setup_buses(TraceManager* tf, JsonTrace* jt);
    void setup_memory(TraceManager* tf, JsonTrace* jt);
    void setup_iss(TraceManager* tf, JsonTrace* jt);
    void setup_dma(TraceManager* tf, JsonTrace* jt);
    void setup_mma(TraceManager* tf, JsonTrace* jt);
    void connect_buses(TraceManager* tf, JsonTrace* jt);

public:
    SC_HAS_PROCESS(System);

    System(sc_module_name name, TraceManager* tf, JsonTrace* jt=nullptr);
};




System::System(sc_module_name name, TraceManager* tf, JsonTrace* jt)
    : sc_module(name)
    , clk("clk", 5, SC_NS)
{
    if (tf)
        tf->trace(clk, "clk");

    // if (jt)
    // {
    //     jt->set_delta_trigger(clk);
    //     jt->trace
    // }
    SC_REPORT_INFO("SYSTEM", "START INSTANTIATE OF MODULES");

    setup_address_spaces();
    setup_buses(tf, jt);
    setup_memory(tf, jt);
    setup_iss(tf, jt);
    setup_dma(tf, jt);
    setup_mma(tf, jt);
    connect_buses(tf, jt);

    SC_METHOD(combine_interrupts);
    sensitive << dma_interrupt << mma_interrupt;
}




void System::setup_address_spaces()
{
    global_space = std::make_unique<sc_address_space>();
    DMA_space = std::make_unique<sc_address_space>();
}

void System::setup_buses(TraceManager* tf, JsonTrace* jt)
{
    global_bus = std::make_unique<sc_bus<2, 3, 32, 32>>("GlobalBUS", tf);
    global_bus->clk(clk);

    DMA_bus = std::make_unique<sc_bus<1, 1, 32, 32>>("ExclusiveBUS", tf);
    DMA_bus->clk(clk);
}

void System::setup_memory(TraceManager* tf, JsonTrace* jt)
{
    // Memory starts at 0x00000000, total size 0x2000 (8KB for instrram, dataram, and stack)
    memory = std::make_shared<Memory<32, 8>>(
        sc_module_name("memory"),
        tf,
        global_space.get(),
        0x00000000ULL,
        0x2000ULL,
        std::string(TEST_MEM),
        true,
        std::string(OUT_MEM),
        std::vector<uint64_t>{}
    );

    mem_wrapper = std::make_unique<memory_wrapper8to32<32>>(
        "memory_wrapper", tf, memory
    );
    mem_wrapper->clk(clk);
}

void System::setup_iss(TraceManager* tf, JsonTrace* jt)
{
    iss = std::make_shared<AFTAB::ISS>("cpu", tf);
    iss->reservedInterruptSignals(reservedInterruptSignals_combined);
    iss->interruptSignals(iss_interruptSignals);
    iss->interruptProcessing(iss_interruptProcessing);

    iss_wrapper = std::make_unique<AFTAB::iss_wrapperto32>("iss_wrapper", tf, iss);
    iss_wrapper->clk(clk);

}

void System::setup_dma(TraceManager* tf, JsonTrace* jt)
{
    // Base address changed from 0x200000ULL to 0x1A110000ULL to match the software configuration
    std::map<std::string, std::tuple<sc_address_space*, uint64_t, uint64_t>> DMA_addrMap{
        {"config", {global_space.get(), 0x1A110000ULL, 0x10ULL}}   // size = 16 bytes (4 registers * 4 bytes)
    };

    dma = std::make_unique<DMA<32, 32>>("dma", tf, DMA_addrMap);
    dma->clk(clk);
    dma->interrupt(dma_interrupt);
}

void System::setup_mma(TraceManager* tf, JsonTrace* jt)
{
    // Config base address changed from 0x200100ULL to 0x1A110010ULL to match the software configuration
    std::map<std::string, std::tuple<sc_address_space*, uint64_t, uint64_t>> MMA_addrMap{
        {"config", {global_space.get(), 0x1A110010ULL, 0x10ULL}},  // size = 16 bytes (4 registers * 4 bytes)
        {"buffer", {DMA_space.get(),    0x0ULL,        0x1000ULL}}  // 4KB exclusive buffer on the DMA bus
    };

    mma = std::make_unique<MMA<32, 32>>("MMA", tf, MMA_addrMap);
    mma->clk(clk);
    mma->interrupt(mma_interrupt);
}

void System::connect_buses(TraceManager* tf, JsonTrace* jt)
{
    // ---- Global bus ----
    // Masters: ISS wrapper, DMA global distributor
    global_bus->addMaster(iss_wrapper.get(), tf);
    global_bus->addMaster(dma->global.get(), tf);

    // Slaves: memory wrapper, DMA config
    global_bus->addSlave(mem_wrapper.get(), tf);
    global_bus->addSlave(dma->config.get(), tf);
    global_bus->addSlave(mma->config.get(), tf);

    // ---- DMA bus ----
    // Master: DMA exclusive distributor
    DMA_bus->addMaster(dma->exclusive.get(), tf);

    // Slave: MMA buffer
    DMA_bus->addSlave(mma->buffer.get(), tf);
}

void System::combine_interrupts()
{
    sc_lv<6> standard_ints = "000000";

    standard_ints[5] = dma_interrupt.read();     
    standard_ints[1] = mma_interrupt.read(); 
    
    iss_interruptSignals.write(standard_ints);

    reservedInterruptSignals_combined.write("0000000000000000");
}


#endif // SYSTEM_HPP