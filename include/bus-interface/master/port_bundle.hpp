#ifndef MASTER_MODULE_PORTBUNDLE_HPP
#define MASTER_MODULE_PORTBUNDLE_HPP

#include "master_module.hpp"

using namespace sc_dt;
using namespace ccvr::trace;

template <int A_WIDTH, int D_WIDTH>
struct sc_master_portBundle {

    using addr_t = sc_lv<A_WIDTH>;
    using data_t = sc_lv<D_WIDTH>;

    sc_signal<data_t> input;

    sc_signal<addr_t> address;
    sc_signal<data_t> out;

    sc_signal<sc_logic> ready;
    sc_signal<sc_logic> write;
    sc_signal<sc_logic> read;

    sc_master_portBundle() = default;

    void bind(
        sc_out<addr_t>& address_,
        sc_out<data_t>& out_,
        sc_in<data_t>& input_,
        sc_out<sc_logic>& write_,
        sc_out<sc_logic>& read_,
        sc_in<sc_logic>& ready_
    ) {
        address_(address);
        input_(input);
        out_(out);
        write_(write);
        read_(read);
        ready_(ready);

    }

    void initialize() {
        input = 0;
        ready = SC_LOGIC_0;
        write = SC_LOGIC_0;
        read = SC_LOGIC_0;

    }

    void trace(TraceManager* tf, std::string bus_ref_name) {

        
        if (!tf) return;        

        tf->trace_with_group(this->address, "address", bus_ref_name);
        tf->trace_with_group(this->input,   "input", bus_ref_name);
        tf->trace_with_group(this->out,     "out", bus_ref_name);
        tf->trace_with_group(this->read,    "read", bus_ref_name);
        tf->trace_with_group(this->write,   "write", bus_ref_name);
        tf->trace_with_group(this->ready,   "ready", bus_ref_name);

    }

};

#endif // MASTER_MODULE_PORTBUNDLE_HPP