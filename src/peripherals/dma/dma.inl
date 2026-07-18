#ifndef DMA_INL
#define DMA_INL

#include "dma.hpp"


template<int A_WIDTH, int D_WIDTH>
void DMA<A_WIDTH, D_WIDTH>::initialize()
{
    global->address = 0;
    global->out = 0;
    global->read = SC_LOGIC_0;
    global->write = SC_LOGIC_0;

    exclusive->address = 0;
    exclusive->out = 0;
    exclusive->write = SC_LOGIC_0;
    exclusive->read = SC_LOGIC_0;
}

template<int A_WIDTH, int D_WIDTH>
void DMA<A_WIDTH, D_WIDTH>::transfer_from_memory_to_other(int offset)
{
    // --- Read from global memory ---
    global->address = fromAddress.read().to_uint64() + offset * 4;
    global->write = SC_LOGIC_0;
    global->read = SC_LOGIC_1;

    wait(clk.posedge_event());
    do { wait(clk.posedge_event()); } while (global->ready.read() != SC_LOGIC_1);

    global->write = SC_LOGIC_0;
    global->read = SC_LOGIC_0;

    // --- Write to exclusive bus ---
    exclusive->address = toAddress.read().to_uint64() + offset;
    exclusive->out = global->input.read();
    exclusive->write = SC_LOGIC_1;
    exclusive->read = SC_LOGIC_0;

    wait(clk.posedge_event());
    do { wait(clk.posedge_event()); } while (exclusive->ready.read() != SC_LOGIC_1);

    exclusive->write = SC_LOGIC_0;
    exclusive->read = SC_LOGIC_0;

    SC_REPORT_INFO("DMA",
        std::format("Transfer M->O offset={}", offset).c_str());
}

template<int A_WIDTH, int D_WIDTH>
void DMA<A_WIDTH, D_WIDTH>::transfer_from_other_to_memory(int offset)
{
    // --- Read from exclusive bus ---
    exclusive->address = fromAddress.read().to_uint64() + offset;
    exclusive->write = SC_LOGIC_0;
    exclusive->read = SC_LOGIC_1;

    wait(clk.posedge_event());
    do { wait(clk.posedge_event()); } while (exclusive->ready.read() != SC_LOGIC_1);

    exclusive->write = SC_LOGIC_0;
    exclusive->read = SC_LOGIC_0;

    // --- Write to global memory ---
    global->address = toAddress.read().to_uint64() + offset * 4;
    global->out = exclusive->input.read();
    global->write = SC_LOGIC_1;
    global->read = SC_LOGIC_0;

    wait(clk.posedge_event());
    do { wait(clk.posedge_event()); } while (global->ready.read() != SC_LOGIC_1);

    global->write = SC_LOGIC_0;
    global->read = SC_LOGIC_0;

    SC_REPORT_INFO("DMA",
        std::format("Transfer O->M offset={}", offset).c_str());
}

template<int A_WIDTH, int D_WIDTH>
void DMA<A_WIDTH, D_WIDTH>::evalTransfer()
{
    while (true)
    {
        sync_.transfer_done = false;

        // Wait for config_done event (mode == 1) — no while loop needed.
        wait(sync_.config_done_ev);

        // wait(clk.posedge_event());
        initialize();

        // Wait for start_transfer event (mode == 2 or 3) — no while loop needed.
        wait(sync_.start_transfer_ev);

        wait(clk.posedge_event());
        const uint64_t current_mode = mode.read().to_uint64();
        const uint64_t _wordsNum = wordsNum.read().to_uint64();

        for (int offset = 0; offset < static_cast<int>(_wordsNum); ++offset)
        {
            // Safety check: mode must not change mid-transfer
            // const uint64_t m = mode.read().to_uint64();
            // if (m != 2 && m != 3) {
            //     SC_REPORT_FATAL("DMA", "Mode changed unexpectedly during transfer");
            //     break;
            // }

            if (current_mode == 2) {
                transfer_from_memory_to_other(offset);
            }
            else if (current_mode == 3) {
                transfer_from_other_to_memory(offset);
            }
        }

        interrupt = SC_LOGIC_1;
        sync_.transfer_done = true;
        sync_.transfer_done_ev.notify();

        for (int i = 0; i < 200; ++i) {
            wait(clk.posedge_event());
        }

        wait(clk.posedge_event());

        interrupt = SC_LOGIC_0;

        SC_REPORT_INFO("DMA", "Transfer complete");
    }
}

#endif // DMA_INL