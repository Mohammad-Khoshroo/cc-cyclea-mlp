#ifndef SLAVE_MODULE_PORTBUNDLE_HPP
#define SLAVE_MODULE_PORTBUNDLE_HPP

#include "slave_module.hpp"

using namespace sc_dt;
using namespace ccvr::trace;

template <int A_WIDTH, int D_WIDTH>
struct sc_slave_portBundle {

    using addr_t = sc_lv<A_WIDTH>;
    using data_t = sc_lv<D_WIDTH>;

    sc_signal<data_t> input;
    sc_signal<addr_t> address;

    sc_signal<data_t> out;
    sc_signal<sc_logic> ready;

    sc_signal<sc_logic> read;
    sc_signal<sc_logic> write;
    sc_signal<sc_logic> chipSelect;

    sc_slave_portBundle() = default;

    void bind(
        sc_in<addr_t>& address_,
        sc_in<data_t>& input_,
        sc_out<data_t>& out_,
        sc_in<sc_logic>& read_,
        sc_in<sc_logic>& write_,
        sc_in<sc_logic>& chipSelect_,
        sc_out<sc_logic>& ready_
    ) {
        address_(address);
        input_(input);
        out_(out);
        read_(read);
        write_(write);
        chipSelect_(chipSelect);
        ready_(ready);
    }

    void initialize() {
        input = 0;
        address = 0;
        read = SC_LOGIC_0;
        write = SC_LOGIC_0;
        chipSelect = SC_LOGIC_0;
    }


    void trace(TraceManager* tf) {
        
        if (!tf) return;

        tf->trace(this->address, "address");
        tf->trace(this->input, "input");
        tf->trace(this->out, "out");
        tf->trace(this->read, "read");
        tf->trace(this->write, "write");
        tf->trace(this->ready, "ready");
        tf->trace(this->chipSelect,"chipselect");
    }

};

#endif // SLAVE_MODULE_PORTBUNDLE_HPP