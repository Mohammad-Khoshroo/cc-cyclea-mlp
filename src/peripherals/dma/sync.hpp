#ifndef DMA_SYNC_HPP
#define DMA_SYNC_HPP

#include <systemc.h>

// Events: synchronization between config (slave) and transfer (DMA) threads
// Bool: status flag read by master via bus reads (config unit, address 4)
struct DMA_sync {
    sc_event config_done_ev;       // mode == 1
    sc_event start_transfer_ev;    // mode == 2 or 3
    sc_event transfer_done_ev;     // transfer complete

    bool transfer_done = false;
};

#endif // DMA_SYNC_HPP