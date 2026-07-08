#ifndef MASTER_MODULE_HPP
#define MASTER_MODULE_HPP

#include <systemc.h>
#include <string>
#include "libs/cc-vrapi/cc_vrapi.hpp"
// اگه sc_trace.hpp جدا include می‌شه:
#include "libs/cc-vrapi/sc-trace/sc_trace.hpp"

namespace tr = ccvr::trace;
using namespace sc_dt;

template <int A_WIDTH, int D_WIDTH>
class sc_master_module : public sc_module {

    using addr_t = sc_lv<A_WIDTH>;
    using data_t = sc_lv<D_WIDTH>;

public:
    sc_in<bool> clk;
    sc_in<data_t> input;
    sc_out<data_t> out;
    sc_out<addr_t> address;
    sc_in<sc_logic> ready;
    sc_out<sc_logic> write;
    sc_out<sc_logic> read;

protected:
    // امضای جدید: TraceManager* به‌جای sc_trace_file*
    sc_master_module(sc_module_name name, tr::TraceManager* tf)
        : sc_module(name)
    {
        if (!tf) return;  // حالت no-tracing

        // این‌جا دیگه prefix دستی نمی‌خواد - set_top_scope رو در sc_main تنظیم می‌کنیم
        tf->trace(this->clk,     "clk");      // ← قبلاً جا افتاده بود!
        tf->trace(this->address, "address");
        tf->trace(this->input,   "input");
        tf->trace(this->out,     "out");
        tf->trace(this->read,    "read");
        tf->trace(this->write,   "write");
        tf->trace(this->ready,   "ready");
    }
};
#endif