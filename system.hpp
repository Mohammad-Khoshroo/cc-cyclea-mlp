#ifndef SYSTEM_HPP
#define SYSTEM_HPP

#include "mma/mma.hpp"
#include "memory/memory.hpp"
#include "dma/dma.hpp"
#include "bus/wrapper.hpp"
#include "bus/shared_bus.hpp"
#include "AFTAB_iss/wrapperto32.hpp"
#include "memory/wrapper8to32.hpp"

#include <map>
#include <string>
#include <utility>

using namespace sc_dt;

class System : public sc_module {

    using data32_t = sc_lv<32>;
    using addr32_t = sc_lv<32>;
    using data16_t = sc_lv<16>;
    using addr16_t = sc_lv<16>;
    using data8_t = sc_lv<8>;
    using addr8_t = sc_lv<8>;


    sc_clock clk;

    sc_address_space* global_space;
    sc_bus<2, 2, 32, 32>* global_bus;

    sc_address_space* DMA_space;
    sc_bus<1, 1, 32, 32>* DMA_bus;

    AFTAB::ISS* iss;
    AFTAB::iss_wrapperto32* iss_wrapper;

    Memory<32, 8>* memory;
    memory_wrapper8to32<32>* mem_wrapper;
    
    DMA<32, 32>* dma;
    MMA<32, 32>* mma;

    sc_signal<sc_logic> dma_interrupt;
    sc_signal<sc_logic> mma_interrupt;
    sc_signal<data16_t> reservedInterruptSignals_combined;

public:
    SC_HAS_PROCESS(System);
    System(sc_module_name name, sc_trace_file* tf)
        :sc_module(name)
        , clk("clk", 5, SC_NS)
    {
        sc_trace(tf, clk, std::string(name) + "/clk");

        // Global bus (2 masters, 2 slaves)
        global_space = new sc_address_space;
        global_bus = new sc_bus<2, 2, 32, 32>("globalBus", tf);
        global_bus->clk(clk);

        // DMA bus (1 master, 1 slave)
        DMA_space = new sc_address_space;
        DMA_bus = new sc_bus<1, 1, 32, 32>("dmaBus", tf);
        DMA_bus->clk(clk);
        
        // Modules

        // Memory
        memory = new Memory<32, 8>("memory", tf, global_space, 0x105FF0, "/memory/_memory_input.csv", true);
        mem_wrapper = new memory_wrapper8to32<32>("memory_wrapper", tf, memory);
        
        // ISS
        iss = new AFTAB::ISS("cpu", tf);
        iss->reservedInterruptSignals(reservedInterruptSignals_combined);
        
        iss_wrapper = new AFTAB::iss_wrapperto32("wrapper",tf,iss);
        iss_wrapper->clk(clk);
        
        // DMA
        std::map<std::string, std::pair<sc_address_space*, uint64_t>> DMA_addrMap
        {
            {"config", {global_space, 0x000F} }
        };
        dma = new DMA<32, 32>("dma", tf, DMA_addrMap);
        dma->clk(clk);
        dma->interrupt(dma_interrupt);
        
        // MMA
        std::map<std::string, std::pair<sc_address_space*, uint64_t>> MMA_addrMap
        {
            {"config", {global_space, 0x000F} },
            {"buffer", {DMA_space, 256} }
        };
        mma = new MMA<32, 32>("addAcc", tf, MMA_addrMap);
        mma->clk(clk);
        mma->interrupt(mma_interrupt);


        // Bus connections
        global_bus->addMaster(iss_wrapper, tf);
        global_bus->addMaster(dma->global, tf);
        global_bus->addSlave(mem_wrapper, tf);
        global_bus->addSlave(dma->config, tf);

        DMA_bus->addMaster(dma->exclusive, tf);
        DMA_bus->addSlave(mma->buffer, tf);


        SC_METHOD(combine_interrupts);
        sensitive << dma_interrupt << mma_interrupt;

    }

    void combine_interrupts() {
        sc_lv<16> temp = "0000000000000000";
        temp[0] = dma_interrupt.read();
        temp[1] = mma_interrupt.read();
        reservedInterruptSignals_combined.write(temp);
    }
};


#endif // SYSTEM_HPP