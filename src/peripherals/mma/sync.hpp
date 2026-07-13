#ifndef MMA_SYNC_HPP
#define MMA_SYNC_HPP

#include <systemc.h>

struct MMA_sync {
    sc_event config_done_ev;
    sc_event load_done_ev;
    sc_event result_done_ev;
    sc_event store_done_ev;
    
    // status flags read by the master via bus reads
    bool config_done = false;
    bool load_done   = false;
    bool result_done = false;
    bool store_done  = false;
};

#endif // MMA_SYNC_HPP