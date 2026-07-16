#ifndef MEMORY_WRAPPER_HPP
#define MEMORY_WRAPPER_HPP

#include <systemc.h>
#include <string>
#include <memory>
#include <cstdint>

#include "include/bus-interface/slave/port_bundle.hpp"
#include "libs/cc-vrapi/cc_vrapi.hpp"

using namespace sc_dt;
using namespace ccvr::cast;
using namespace ccvr::report;

// ============================================================================
// memory_wrapper8to32 — protocol converter: 32-bit bus ↔ 8-bit memory
//
// Translates a single 32-bit bus transaction into 4 sequential 8-bit memory
// accesses. Word-aligned addressing only (LSBs of address are masked).
//
// FSM:
//   IDLE          → wait for chipSelect + (read|write)
//   READING_BYTES → 4 read cycles (byte_addr = base + i)
//   WRITING_BYTES → 4 write cycles (byte_addr = base + i)
//   DONE          → assert ready, wait for chipSelect to drop
// ============================================================================

template <int A_WIDTH>
class memory_wrapper8to32 : public sc_slave_module<A_WIDTH, 32> {

    using addr_t   = sc_lv<A_WIDTH>;
    using data8_t  = sc_lv<8>;
    using data32_t = sc_lv<32>;

private:

    enum State {
        IDLE          = 0,
        READING_BYTES = 1,
        WRITING_BYTES = 2,
        DONE          = 3,
    };

    // FSM state — kept in a signal so it shows up in waveform traces.
    sc_signal<sc_lv<2>> current_state;

    // Port bundle to the inner 8-bit memory.
    sc_slave_portBundle<A_WIDTH, 8> memory_port;

    // Working registers
    addr_t   base_address;
    data32_t word_buffer;
    sc_signal<data32_t> trace_word_buffer;
    sc_signal<int>      trace_byte_counter;
    
    int      byte_counter      = 0;
    bool     is_read_operation = false;

    // ---- FSM handlers (memory_wrapper.inl) ----
    void handle_idle_state();
    void handle_reading_bytes_state();
    void handle_writing_bytes_state();
    void handle_done_state();
    void memory_wrapper_process();

    // ---- Bit manipulation helpers (memory_wrapper.inl) ----
    addr_t  get_word_aligned_address(const addr_t& byte_addr);
    void    insert_byte_to_word(const data8_t& byte_data, int byte_offset);
    data8_t extract_byte_from_word(int byte_offset);

public:

    SC_HAS_PROCESS(memory_wrapper8to32);
    memory_wrapper8to32(sc_module_name name, TraceManager* tf,
                        std::shared_ptr<sc_slave_module<A_WIDTH, 8>> memory_8bit)
        : sc_slave_module<A_WIDTH, 32>(name, tf)
    {
        // Share the AddressMap with the inner 8-bit memory.
        this->memory = memory_8bit->memory;

        // Bind clock port (other ports are bound via memory_port below).
        memory_8bit->clk(this->clk);

        // Bind inner memory ports through the local port bundle.
        memory_port.bind(
            memory_8bit->address,
            memory_8bit->input,
            memory_8bit->out,
            memory_8bit->read,
            memory_8bit->write,
            memory_8bit->chipSelect,
            memory_8bit->ready
        );
        memory_port.initialize();

        // Tracing
        if (tf) {
            const std::string prefix = std::string(name) + "_memory";
            tf->trace(current_state, prefix + "/state");
            tf->trace(trace_word_buffer,   prefix + "/word_buffer");
            tf->trace(trace_byte_counter,  prefix + "/byte_counter");
        }

        SC_THREAD(memory_wrapper_process);
        this->sensitive << this->clk.pos();

        SC_REPORT_INFO("Memory-Wrapper", "wrapper instantiated");
    }
};

#include "wrapper.inl"

#endif // MEMORY_WRAPPER_HPP