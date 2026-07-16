#ifndef SYSTEM_HPP
#define SYSTEM_HPP

#include <systemc.h>
#include <memory>
#include <map>
#include <string>
#include <tuple>
#include <vector>
#include <cstdint>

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
    void setup_buses(TraceManager* tf);
    void setup_memory(TraceManager* tf);
    void setup_iss(TraceManager* tf);
    void setup_dma(TraceManager* tf);
    void setup_mma(TraceManager* tf);
    void connect_buses(TraceManager* tf);

public:
    SC_HAS_PROCESS(System);

    System(sc_module_name name, TraceManager* tf);
};




System::System(sc_module_name name, TraceManager* tf)
    : sc_module(name)
    , clk("clk", 5, SC_NS)
{
    if (tf) {
        tf->trace(clk, std::string(name) + "/clk");
    }

    setup_address_spaces();
    setup_buses(tf);
    setup_memory(tf);
    setup_iss(tf);
    setup_dma(tf);
    setup_mma(tf);
    connect_buses(tf);

    SC_METHOD(combine_interrupts);
    sensitive << dma_interrupt << mma_interrupt;
}




void System::setup_address_spaces()
{
    global_space = std::make_unique<sc_address_space>();
    DMA_space = std::make_unique<sc_address_space>();
}

void System::setup_buses(TraceManager* tf)
{
    global_bus = std::make_unique<sc_bus<2, 3, 32, 32>>("globalBus", tf);
    global_bus->clk(clk);

    DMA_bus = std::make_unique<sc_bus<1, 1, 32, 32>>("dmaBus", tf);
    DMA_bus->clk(clk);
}

void System::setup_memory(TraceManager* tf)
{
    // Memory starts at 0x00000000, total size 0x2000 (8KB for instrram, dataram, and stack)
    memory = std::make_shared<Memory<32, 8>>(
        sc_module_name("memory"),
        tf,
        global_space.get(),
        0x00000000ULL,
        0x2000ULL,
        std::string("data/initial-test.csv"),
        true,
        std::string("out/dump-mem.csv"),
        std::vector<uint64_t>{}
    );


    mem_wrapper = std::make_unique<memory_wrapper8to32<32>>(
        "memory_wrapper", tf, memory
    );
    mem_wrapper->clk(clk);
}

void System::setup_iss(TraceManager* tf)
{
    iss = std::make_shared<AFTAB::ISS>("cpu", tf);
    iss->reservedInterruptSignals(reservedInterruptSignals_combined);
    iss->interruptSignals(iss_interruptSignals);
    iss->interruptProcessing(iss_interruptProcessing);

    iss_wrapper = std::make_unique<AFTAB::iss_wrapperto32>("wrapper", tf, iss);
    iss_wrapper->clk(clk);


    iss_interruptSignals.write("000000");

}

void System::setup_dma(TraceManager* tf)
{
    std::map<std::string, std::tuple<sc_address_space*, uint64_t, uint64_t>> DMA_addrMap{
        {"config", {global_space.get(), 0x200000ULL, 0x100ULL}}   // size = 256 bytes
    };

    dma = std::make_unique<DMA<32, 32>>("dma", tf, DMA_addrMap);
    dma->clk(clk);
    dma->interrupt(dma_interrupt);
}

void System::setup_mma(TraceManager* tf)
{
    std::map<std::string, std::tuple<sc_address_space*, uint64_t, uint64_t>> MMA_addrMap{
        {"config", {global_space.get(), 0x200100ULL, 0x100ULL}},  // global bus: 256 bytes
        {"buffer", {DMA_space.get(),    0x0ULL,      0x1000ULL}}  // DMA bus: 4KB
    };

    mma = std::make_unique<MMA<32, 32>>("addAcc", tf, MMA_addrMap);
    mma->clk(clk);
    mma->interrupt(mma_interrupt);
}

void System::connect_buses(TraceManager* tf)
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
    sc_lv<16> temp = "0000000000000000";
    temp[0] = dma_interrupt.read();
    temp[1] = mma_interrupt.read();
    reservedInterruptSignals_combined.write(temp);
}


#endif // SYSTEM_HPP