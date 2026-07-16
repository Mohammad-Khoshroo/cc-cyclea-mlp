#ifndef WRAPPER_AFTAB_INL
#define WRAPPER_AFTAB_INL

#include "wrapper.hpp"

namespace AFTAB
{

// ============================================================================
// wrapper_process — main FSM thread (clocked, can wait)
// ============================================================================

inline void iss_wrapperto32::wrapper_process()
{
    current_state = static_cast<int>(State::IDLE);

    while (true) {
        switch (static_cast<State>(current_state.read().to_int())) {
            case State::IDLE:
                handle_idle_state();
                break;
            case State::READING_WORD:
                handle_reading_word_state();
                break;
            case State::WRITING_WORD:
                handle_writing_word_state();
                break;
            case State::SERVING_ISS:
                handle_serving_iss_state();
                break;
        }
        wait(this->clk.posedge_event());
    }
}

// ============================================================================
// IDLE — wait for ISS request
// ============================================================================

inline void iss_wrapperto32::handle_idle_state()
{
    iss_port.ready.write(SC_LOGIC_0);
    this->read.write(SC_LOGIC_0);
    this->write.write(SC_LOGIC_0);

    if (iss_port.read.read()  == SC_LOGIC_1 ||
        iss_port.write.read() == SC_LOGIC_1)
    {
        const addr32_t requested_addr = iss_port.address.read();
        const addr32_t word_addr      = get_word_address(requested_addr);

        pending_request_addr = requested_addr;
        pending_is_write     = (iss_port.write.read() == SC_LOGIC_1);

        if (!pending_is_write && (!buffer_valid || buffered_word_addr != word_addr)) {
            buffer_valid = false; // Force cache miss on read
        }

        // Cache miss: need to fetch the word from the bus first
        if (!buffer_valid || buffered_word_addr != word_addr) {
            buffered_word_addr   = word_addr;
            this->address.write(word_addr);
            this->read.write(SC_LOGIC_1);
            this->write.write(SC_LOGIC_0);
            current_state = static_cast<int>(State::READING_WORD);
        } else {
            // Cache hit: serve immediately
            current_state = static_cast<int>(State::SERVING_ISS);
        }
    }
}

// ============================================================================
// READING_WORD — wait for bus to deliver the 32-bit word
// ============================================================================

inline void iss_wrapperto32::handle_reading_word_state()
{
    if (this->ready.read() == SC_LOGIC_1) {
        word_buffer   = this->input.read();
        buffer_valid  = true;
        this->read.write(SC_LOGIC_0);
        current_state = static_cast<int>(State::SERVING_ISS);
    }
}

// ============================================================================
// WRITING_WORD — wait for bus to accept the modified 32-bit word
// ============================================================================

inline void iss_wrapperto32::handle_writing_word_state()
{
    if (this->ready.read() == SC_LOGIC_1) {
        this->write.write(SC_LOGIC_0);
        current_state = static_cast<int>(State::IDLE);
    }
}

// ============================================================================
// SERVING_ISS — exchange byte with ISS, handshake on ready/read/write
// ============================================================================

inline void iss_wrapperto32::handle_serving_iss_state()
{
    const int byte_offset = get_byte_offset(pending_request_addr);

    if (!pending_is_write) {
        // --------- READ: send byte to ISS ---------
        const data8_t byte_data = extract_byte_from_word(word_buffer, byte_offset);
        
        // Put data and ready on the port simultaneously
        iss_port.input.write(byte_data);
        iss_port.ready.write(SC_LOGIC_1);

        // Wait for ISS to de-assert read (it means it has consumed the data)
        do { wait(this->clk.posedge_event()); }
        while (iss_port.read.read() == SC_LOGIC_1);

        // De-assert ready immediately after ISS drops read
        iss_port.ready.write(SC_LOGIC_0);
        current_state = static_cast<int>(State::IDLE);
    }
    else {
        // --------- WRITE: receive byte from ISS ---------
        const data8_t new_byte = iss_port.out.read();
        word_buffer = insert_byte_to_word(word_buffer, new_byte, byte_offset);

        iss_port.ready.write(SC_LOGIC_1);

        // Wait for ISS to de-assert write
        do { wait(this->clk.posedge_event()); }
        while (iss_port.write.read() == SC_LOGIC_1);

        iss_port.ready.write(SC_LOGIC_0);

        // Write the modified word back to the bus
        this->out.write(word_buffer);
        this->address.write(buffered_word_addr);
        this->write.write(SC_LOGIC_1);
        this->read.write(SC_LOGIC_0);

        current_state = static_cast<int>(State::WRITING_WORD);
    }
}

// ============================================================================
// Bit manipulation helpers
// ============================================================================

inline addr32_t iss_wrapperto32::get_word_address(const addr32_t& byte_addr)
{
    // Clear lower 2 bits → 4-byte aligned word address
    addr32_t word_addr = byte_addr;
    word_addr[1] = SC_LOGIC_0;
    word_addr[0] = SC_LOGIC_0;
    return word_addr;
}

inline int iss_wrapperto32::get_byte_offset(const addr32_t& byte_addr)
{
    // Lower 2 bits of address = byte offset within word (0..3)
    int offset = 0;
    if (byte_addr[0] == SC_LOGIC_1) offset += 1;
    if (byte_addr[1] == SC_LOGIC_1) offset += 2;
    return offset;
}

inline data8_t iss_wrapperto32::extract_byte_from_word(
    const data32_t& word, int byte_offset)
{
    data8_t byte_data;
    const int start_bit = byte_offset * 8;
    for (int i = 0; i < 8; i++) {
        byte_data[i] = word[start_bit + i];
    }
    return byte_data;
}

inline data32_t iss_wrapperto32::insert_byte_to_word(
    const data32_t& word, const data8_t& byte_data, int byte_offset)
{
    data32_t new_word = word;
    const int start_bit = byte_offset * 8;
    for (int i = 0; i < 8; i++) {
        new_word[start_bit + i] = byte_data[i];
    }
    return new_word;
}

} // namespace AFTAB

#endif // WRAPPER_AFTAB_INL