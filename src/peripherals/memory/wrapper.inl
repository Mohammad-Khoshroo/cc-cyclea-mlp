#ifndef MEMORY_WRAPPER_INL
#define MEMORY_WRAPPER_INL

#include "wrapper.hpp"

// ============================================================================
// memory_wrapper_process — main FSM thread
// ============================================================================

template <int A_WIDTH>
void memory_wrapper8to32<A_WIDTH>::memory_wrapper_process()
{
    current_state = static_cast<int>(State::IDLE);

    while (true) {
        switch (static_cast<State>(current_state.read().to_int())) {
            case State::IDLE:
                handle_idle_state();
                break;
            case State::READING_BYTES:
                handle_reading_bytes_state();
                break;
            case State::WRITING_BYTES:
                handle_writing_bytes_state();
                break;
            case State::DONE:
                handle_done_state();
                break;
        }
        wait(this->clk.posedge_event());
    }
}

// ============================================================================
// IDLE — wait for bus request
// ============================================================================

template <int A_WIDTH>
void memory_wrapper8to32<A_WIDTH>::handle_idle_state()
{
    this->ready = SC_LOGIC_0;

    if (this->chipSelect.read() == SC_LOGIC_1 &&
        (this->read.read()  == SC_LOGIC_1 ||
         this->write.read() == SC_LOGIC_1))
    {
        base_address      = get_word_aligned_address(this->address.read());
        byte_counter      = 0;
        is_read_operation = (this->read.read() == SC_LOGIC_1);

        if (is_read_operation) {
            word_buffer = 0xFFFFFFFF;  // neutral init for reads
        } else {
            word_buffer = this->input.read();
        }

        trace_byte_counter.write(byte_counter);
        trace_word_buffer.write(word_buffer);

        current_state = static_cast<int>(is_read_operation
                                          ? State::READING_BYTES
                                          : State::WRITING_BYTES);
    }
}

// ============================================================================
// READING_BYTES — read 4 bytes from the 8-bit memory
// ============================================================================

template <int A_WIDTH>
void memory_wrapper8to32<A_WIDTH>::handle_reading_bytes_state()
{
    for (int i = 0; i < 4; i++)
    {
        // Assert request to inner memory
        memory_port.chipSelect = SC_LOGIC_1;
        memory_port.read       = SC_LOGIC_1;
        memory_port.write      = SC_LOGIC_0;

        const addr_t byte_addr = base_address.to_uint64() + byte_counter;
        memory_port.address    = byte_addr;

        // Wait for memory to assert ready (transaction complete)
        do { wait(this->clk.posedge_event()); }
        while (memory_port.ready.read() != SC_LOGIC_1);

        // Capture byte and pack into word
        const data8_t byte_data = memory_port.out.read();
        insert_byte_to_word(byte_data, byte_counter);
        ++byte_counter;
        trace_byte_counter.write(byte_counter);
        trace_word_buffer.write(word_buffer);
    }

    // De-assert control signals
    memory_port.chipSelect = SC_LOGIC_0;
    memory_port.read       = SC_LOGIC_0;

    current_state = static_cast<int>(State::DONE);
}

// ============================================================================
// WRITING_BYTES — write 4 bytes to the 8-bit memory
// ============================================================================

template <int A_WIDTH>
void memory_wrapper8to32<A_WIDTH>::handle_writing_bytes_state()
{
    for (int i = 0; i < 4; i++)
    {
        const data8_t byte_to_write = extract_byte_from_word(byte_counter);

        memory_port.chipSelect = SC_LOGIC_1;
        memory_port.read       = SC_LOGIC_0;
        memory_port.write      = SC_LOGIC_1;
        memory_port.input      = byte_to_write;

        const addr_t byte_addr = base_address.to_uint64() + byte_counter;
        memory_port.address    = byte_addr;

        do { wait(this->clk.posedge_event()); }
        while (memory_port.ready.read() != SC_LOGIC_1);

        ++byte_counter;

        trace_byte_counter.write(byte_counter);
        trace_word_buffer.write(word_buffer);
    }

    memory_port.chipSelect = SC_LOGIC_0;
    memory_port.write      = SC_LOGIC_0;

    current_state = static_cast<int>(State::DONE);
}

// ============================================================================
// DONE — assert ready, wait for bus master to de-assert chipSelect
// ============================================================================

template <int A_WIDTH>
void memory_wrapper8to32<A_WIDTH>::handle_done_state()
{
    if (is_read_operation) {
        this->out = word_buffer;
    }

    this->ready = SC_LOGIC_1;

    // Wait for bus master to de-assert chipSelect (transaction acknowledged)
    do { wait(this->clk.posedge_event()); }
    while (this->chipSelect.read() != SC_LOGIC_0);

    if (this->read.read()  == SC_LOGIC_0 &&
        this->write.read() == SC_LOGIC_0) {
        current_state = static_cast<int>(State::IDLE);
    }
}

// ============================================================================
// Bit manipulation helpers
// ============================================================================

template <int A_WIDTH>
typename memory_wrapper8to32<A_WIDTH>::addr_t 
memory_wrapper8to32<A_WIDTH>::get_word_aligned_address(const addr_t& byte_addr)
{
    addr_t aligned = byte_addr;
    aligned[1] = SC_LOGIC_0;
    aligned[0] = SC_LOGIC_0;
    return aligned;
}

template <int A_WIDTH>
void memory_wrapper8to32<A_WIDTH>::insert_byte_to_word(
    const data8_t& byte_data, int byte_offset)
{
    const int start_bit = byte_offset * 8;
    for (int i = 0; i < 8; i++) {
        word_buffer[start_bit + i] = byte_data[i];
    }
}

template <int A_WIDTH>
typename memory_wrapper8to32<A_WIDTH>::data8_t 
memory_wrapper8to32<A_WIDTH>::extract_byte_from_word(int byte_offset)
{
    data8_t byte_data;
    const int start_bit = byte_offset * 8;
    for (int i = 0; i < 8; i++) {
        byte_data[i] = word_buffer[start_bit + i];
    }
    return byte_data;
}

#endif // MEMORY_WRAPPER_INL