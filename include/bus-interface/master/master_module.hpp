#ifndef MASTER_MODULE_HPP
#define MASTER_MODULE_HPP

#include <systemc.h>
#include <string>
#include "libs/cc-vrapi/cc_vrapi.hpp"

using namespace sc_dt;
using namespace ccvr::trace;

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

    sc_master_module(sc_module_name name, TraceManager* tf)
        : sc_module(name)
    {
        if (!tf) return;
        
        tf->trace_with_group(this->address, "address", name);
        tf->trace_with_group(this->input,   "input", name);
        tf->trace_with_group(this->out,     "out", name);
        tf->trace_with_group(this->read,    "read", name);
        tf->trace_with_group(this->write,   "write", name);
        tf->trace_with_group(this->ready,   "ready", name);

    }
};

#endif // MASTER_MODULE_HPP