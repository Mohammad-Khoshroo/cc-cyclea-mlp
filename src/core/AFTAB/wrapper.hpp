#ifndef WRAPPER_AFTAB_HPP
#define WRAPPER_AFTAB_HPP

#include <systemc.h>
#include <string>
#include <memory>
#include <cstdint>
#include <format>

//   ISS INCLUDE   //
#include "iss.hpp"
#include "_utils.hpp"
#include "_morph.hpp"
#include "_exception.hpp"
#include "_interrupt.hpp"
#include "_instruction.hpp"

//   ARCH INCLUDE   ///
#include "include/bus-interface/master/port_bundle.hpp"
#include "libs/cc-vrapi/cc_vrapi.hpp"

namespace AFTAB
{

    using addr32_t = sc_lv<32>;
    using data32_t = sc_lv<32>;
    using data8_t  = sc_lv<8>;

    // ========================================================================
    // iss_wrapperto32 — sub-word access adapter
    //
    // ISS has an 8-bit master interface. The system bus is 32-bit.
    // This wrapper caches one 32-bit word and serves 8-bit slices to ISS.
    //
    // FSM (SC_THREAD — clocked, can wait):
    //   IDLE          → wait for ISS request (read or write)
    //   READING_WORD  → fetch 32-bit word from bus (if cache miss)
    //   SERVING_ISS   → exchange byte with ISS, handshake
    //   WRITING_WORD  → write modified 32-bit word back to bus
    // ========================================================================

    class iss_wrapperto32 : public sc_master_module<32, 32> {
    public:
        sc_master_portBundle<32, 8> iss_port;

    private:
        // FSM state — kept in a signal so it shows up in waveform traces.
        enum State {
            IDLE          = 0,
            READING_WORD  = 1,
            WRITING_WORD  = 2,
            SERVING_ISS   = 3,
        };

        sc_signal<sc_lv<3>> current_state;

        // Word cache
        data32_t word_buffer;
        bool     buffer_valid       = false;
        addr32_t buffered_word_addr = 0;

        // Pending ISS request
        addr32_t pending_request_addr = 0;
        bool     pending_is_write     = false;

        // ---- State handlers (wrapperto32.inl) ----
        void wrapper_process();
        void handle_idle_state();
        void handle_reading_word_state();
        void handle_writing_word_state();
        void handle_serving_iss_state();

        // ---- Bit helpers (wrapperto32.inl) ----
        addr32_t  get_word_address(const addr32_t& byte_addr);
        int       get_byte_offset(const addr32_t& byte_addr);
        data8_t   extract_byte_from_word(const data32_t& word, int byte_offset);
        data32_t  insert_byte_to_word(const data32_t& word,
                                       const data8_t& byte_data,
                                       int byte_offset);

    public:
        SC_HAS_PROCESS(iss_wrapperto32);

        iss_wrapperto32(sc_module_name name, TraceManager* tf,
                        std::shared_ptr<ISS> aftab)
            : sc_master_module<32, 32>(name, tf)
        {
            // this->read.write(SC_LOGIC_0);
            // this->write.write(SC_LOGIC_0);

            // Bind the 8-bit ISS master port bundle
            iss_port.bind(
                aftab->address,
                aftab->out,
                aftab->input,
                aftab->write,
                aftab->read,
                aftab->ready
            );

            aftab->clk(this->clk);

            if (tf) {
                const std::string prefix = std::string(name) + "_iss";
                iss_port.trace(tf);
                tf->trace(current_state, prefix + "/state");
            }

            iss_port.initialize();

            SC_THREAD(wrapper_process);
            sensitive << this->clk.pos();

            SC_REPORT_INFO("ISS-Wrapper", "wrapper instantiated");
        }
    };

} // namespace AFTAB

#include "wrapper.inl"

#endif // WRAPPER_AFTAB_HPP