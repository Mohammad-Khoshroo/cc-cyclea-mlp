#ifndef SLAVE_MODULE_HPP
#define SLAVE_MODULE_HPP

#include <memory>
#include "../../address-mapping/addrmap.hpp"
#include "libs/cc-vrapi/cc_vrapi.hpp"

using namespace sc_dt;
using namespace ccvr::trace;

using namespace sc_dt;

template <int A_WIDTH, int D_WIDTH>
class sc_slave_module : public sc_module {

    using addr_t = sc_lv<A_WIDTH>;
    using data_t = sc_lv<D_WIDTH>;

public:
    sc_in<bool> clk;
    sc_in<sc_logic> chipSelect;
    sc_in<sc_logic> read;
    sc_in<sc_logic> write;
    sc_in<addr_t> address;
    sc_in<data_t> input;
    sc_out<data_t> out;
    sc_out<sc_logic> ready;
    
    std::shared_ptr<AddressMap> memory;

protected:

    sc_slave_module(sc_module_name name, TraceManager* tf,
        sc_address_space* space, uint64_t startAddress, uint64_t memorySize)
        : sc_module(name) {

        memory = std::make_shared<AddressMap>(startAddress, memorySize, space);

        if (!tf) return;

        tf->trace(this->address, "address");
        tf->trace(this->input, "input");
        tf->trace(this->out, "out");
        tf->trace(this->read, "read");
        tf->trace(this->write, "write");
        tf->trace(this->ready, "ready");
        tf->trace(this->chipSelect,"chipselect");
    }

    virtual ~sc_slave_module() { delete memory; }

};
#endif // SLAVE_MODULE_HPP
