#ifndef MEMORY_INL
#define MEMORY_INL

#include "memory.hpp"

// ============================================================================
// evalRead — synchronous read
// ============================================================================

template <int A_WIDTH, int D_WIDTH>
void Memory<A_WIDTH, D_WIDTH>::evalRead()
{
    while (true)
    {
        // Wait until BOTH chipSelect AND read are asserted.
        do { wait(this->clk.posedge_event()); }
        while ((this->chipSelect.read() != SC_LOGIC_1) ||
               (this->read.read()       != SC_LOGIC_1));

        const uint64_t addr = this->address.read().to_uint64();

        // FIXED: is_cover() == true means "in range" — error case is the inverse
        if (!this->memory->is_cover(addr)) {
            SC_REPORT_ERROR("Memory",
                std::format("Read address 0x{:x} out of bounds", addr).c_str());
            this->out = (std::string(D_WIDTH, 'X')).c_str();
        } else {
            this->out = regFile[addr];
        }

        wait(this->clk.posedge_event());
    }
}

// ============================================================================
// evalWrite — synchronous write
// ============================================================================

template <int A_WIDTH, int D_WIDTH>
void Memory<A_WIDTH, D_WIDTH>::evalWrite()
{
    while (true)
    {
        // Wait until BOTH chipSelect AND write are asserted.
        do { wait(this->clk.posedge_event()); }
        while ((this->chipSelect.read() != SC_LOGIC_1) ||
               (this->write.read()      != SC_LOGIC_1));

        const uint64_t addr = this->address.read().to_uint64();

        if (!this->memory->is_cover(addr)) {
            SC_REPORT_WARNING("Memory",
                std::format("Write address 0x{:x} out of bounds — ignored", addr).c_str());
        } else {
            regFile[addr] = this->input.read();
        }

        wait(this->clk.posedge_event());
    }
}

// ============================================================================
// evalReady — handshake / state-trace driver
// ============================================================================

template <int A_WIDTH, int D_WIDTH>
void Memory<A_WIDTH, D_WIDTH>::evalReady()
{
    this->ready = SC_LOGIC_0;

    while (true)
    {
        this->ready    = SC_LOGIC_0;
        traceState     = static_cast<int>(State::IDLE);

        do { wait(this->clk.posedge_event()); }
        while (this->chipSelect.read() != SC_LOGIC_1);

        const bool is_load  = (this->read.read()  == SC_LOGIC_1);
        const bool is_store = (this->write.read() == SC_LOGIC_1);

        if (is_load && is_store) {
            SC_REPORT_FATAL("Memory",
                "Conflict: both read and write signals are asserted simultaneously");
        }

        if (is_load) {
            traceState = static_cast<int>(State::READ);
        } else if (is_store) {
            traceState = static_cast<int>(State::WRITE);
        }

        this->ready = SC_LOGIC_1;

        wait(this->clk.posedge_event());
    }
}

// ============================================================================
// dump_clk — periodic memory dumps at specified clock cycles
// ============================================================================

template <int A_WIDTH, int D_WIDTH>
void Memory<A_WIDTH, D_WIDTH>::dump_clk()
{
    int last_t = 0;
    for (uint64_t t : _dumpTimes)
    {
        const int wait_cycles = static_cast<int>(t) - last_t;
        for (int i = 0; i < wait_cycles; ++i) {
            wait(this->clk.posedge_event());  // FIXED: was clk->posedge_event()
        }

        dumpFile << "Dump at " << sc_time_stamp().to_string()
                 << " (" << t << " clk):\n";
        writeCSV(dumpFile);
        dumpFile << "\n";

        last_t = static_cast<int>(t);
        wait(SC_ZERO_TIME);
    }
}

#endif // MEMORY_INL