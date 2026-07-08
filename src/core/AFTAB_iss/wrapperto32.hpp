#ifndef WRAPPER_AFTAB_HPP
#define WRAPPER_AFTAB_HPP

//   ISS INCLUDE   //
#include "iss.hpp"
#include "_utils.hpp"
#include "_morph.hpp"
#include "_exception.hpp"
#include "_interrupt.hpp"
#include "_instruction.hpp"

//   ARCH INCLUDE   ///
#include "bus/master_module.hpp"
#include "bus/master_portBundle.hpp"

namespace AFTAB
{

    using addr32_t = sc_lv<32>;
    using data32_t = sc_lv<32>;
    using data8_t = sc_lv<8>;

    class iss_wrapperto32 : public sc_master_module<32, 32> {
    public:
        sc_master_portBundle<32, 8> iss_port;

    private:

        data32_t word_buffer;
        bool buffer_valid;

        // Wrapper state machine
        enum State {
            IDLE,           // Waiting for a new request from ISS
            READING_WORD,   // Reading a word from the bus
            WRITING_WORD,   // Writing a word back to the bus
            SERVING_ISS     // Serving the ISS request using the buffer
        } current_state;

        // Address of the word currently stored in the buffer
        addr32_t buffered_word_addr;

        // Pending request information
        addr32_t pending_request_addr;
        bool pending_is_write;

    public:

        iss_wrapperto32(sc_module_name name, sc_trace_file* tf, ISS* aftab)
            : sc_master_module<32, 32>(name, tf),
            buffer_valid(false),
            current_state(IDLE),
            pending_is_write(false) {

            this->read.write(SC_LOGIC_0);
            this->write.write(SC_LOGIC_0);

            iss_port.bind(
                aftab->address,
                aftab->out,
                aftab->input,
                aftab->write,
                aftab->read,
                aftab->ready
            );

            aftab->clk(this->clk);

            std::string prefix = std::string(name) + "_iss";
            iss_port.trace(tf, prefix);

            iss_port.initialize();

            SC_METHOD(wrapper_process);
            this->sensitive << this->clk.pos();

        }

        void wrapper_process() {
            switch (current_state) {
            case IDLE:
                handle_idle_state();
                break;
            case READING_WORD:
                handle_reading_word_state();
                break;
            case WRITING_WORD:
                handle_writing_word_state();
                break;
            case SERVING_ISS:
                handle_serving_iss_state();
                break;
            }
        }

    private:

        // -------------------- State Handlers --------------------

        void handle_idle_state() {
            iss_port.ready.write(SC_LOGIC_0);

            // Check if ISS has a new request
            if (iss_port.read.read() == SC_LOGIC_1 || iss_port.write.read() == SC_LOGIC_1) {
                addr32_t requested_addr = iss_port.address.read();
                addr32_t word_addr = get_word_address(requested_addr);

                pending_request_addr = requested_addr;
                pending_is_write = (iss_port.write.read() == SC_LOGIC_1);

                // If buffer is invalid or doesn't contain this word, fetch new word from bus
                if (!buffer_valid || buffered_word_addr != word_addr) {
                    buffered_word_addr = word_addr;
                    this->address.write(word_addr);
                    this->read.write(SC_LOGIC_1);
                    this->write.write(SC_LOGIC_0);
                    current_state = READING_WORD;
                }
                else {
                    // Word already in buffer, directly serve ISS
                    current_state = SERVING_ISS;
                }
            }
        }

        void handle_reading_word_state() {
            if (this->ready.read() == SC_LOGIC_1) {
                // Word received from the bus
                word_buffer = this->input.read();
                buffer_valid = true;

                this->read.write(SC_LOGIC_0);
                current_state = SERVING_ISS;
            }
        }

        void handle_writing_word_state() {
            if (this->ready.read() == SC_LOGIC_1) {
                // Bus accepted the write
                this->write.write(SC_LOGIC_0);
                current_state = IDLE;
            }
        }

        void handle_serving_iss_state() {
            int byte_offset = get_byte_offset(pending_request_addr);

            if (!pending_is_write) {
                // --------- READ request from ISS ---------
                data8_t byte_data = extract_byte_from_word(word_buffer, byte_offset);
                iss_port.input.write(byte_data);
                iss_port.ready.write(SC_LOGIC_1);

                // Wait until ISS lowers read signal
                if (iss_port.read.read() == SC_LOGIC_0) {
                    iss_port.ready.write(SC_LOGIC_0);
                    current_state = IDLE;
                }

            }
            else {
                // --------- WRITE request from ISS ---------
                data8_t new_byte = iss_port.out.read();
                word_buffer = insert_byte_to_word(word_buffer, new_byte, byte_offset);

                // Immediately acknowledge to ISS
                iss_port.ready.write(SC_LOGIC_1);

                // Wait until ISS lowers write signal
                if (iss_port.write.read() == SC_LOGIC_0) {
                    iss_port.ready.write(SC_LOGIC_0);

                    // Write modified word back to bus
                    this->out.write(word_buffer);
                    this->address.write(buffered_word_addr);
                    this->write.write(SC_LOGIC_1);
                    this->read.write(SC_LOGIC_0);

                    current_state = WRITING_WORD;
                }
            }
        }

        // -------------------- Helper Functions --------------------

        addr32_t get_word_address(const addr32_t& byte_addr) {
            // Clear lower 2 bits to get word-aligned address
            addr32_t word_addr = byte_addr;
            word_addr[1] = SC_LOGIC_0;
            word_addr[0] = SC_LOGIC_0;
            return word_addr;
        }

        int get_byte_offset(const addr32_t& byte_addr) {
            // Compute byte offset inside a word (0..3)
            int offset = 0;
            if (byte_addr[0] == SC_LOGIC_1) offset += 1;
            if (byte_addr[1] == SC_LOGIC_1) offset += 2;
            return offset;
        }

        data8_t extract_byte_from_word(const data32_t& word, int byte_offset) {
            data8_t byte_data;
            int start_bit = byte_offset * 8;

            for (int i = 0; i < 8; i++) {
                byte_data[i] = word[start_bit + i];
            }
            return byte_data;
        }

        data32_t insert_byte_to_word(const data32_t& word, const data8_t& byte_data, int byte_offset) {
            data32_t new_word = word;
            int start_bit = byte_offset * 8;

            for (int i = 0; i < 8; i++) {
                new_word[start_bit + i] = byte_data[i];
            }
            return new_word;
        }
    };



}


#endif // WRAPPER_AFTAB_HPP