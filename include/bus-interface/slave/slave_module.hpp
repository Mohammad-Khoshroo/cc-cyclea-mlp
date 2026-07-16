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

private:
    void setup_tracing(TraceManager* tf, sc_module_name name) {
        if (tf) {
            std::string prefix = std::string(name);
            tf->trace(this->address, prefix + "/address");
            tf->trace(this->input, prefix + "/input");
            tf->trace(this->out, prefix + "/out");
            tf->trace(this->read, prefix + "/read");
            tf->trace(this->write, prefix + "/write");
            tf->trace(this->chipSelect, prefix + "/chipSelect");
            tf->trace(this->ready, prefix + "/ready");
        }
    }
protected:


    // Normal constructor — allocates its own AddressMap
    sc_slave_module(sc_module_name name, TraceManager* tf,
        sc_address_space* space, uint64_t startAddress, uint64_t memorySize)
        : sc_module(name) {
        memory = std::make_shared<AddressMap>(startAddress, memorySize, space);
        setup_tracing(tf, name);
    }

    // Wrapper constructor — no AddressMap (wrapper sets memory = inner->memory)
    sc_slave_module(sc_module_name name, TraceManager* tf)
        : sc_module(name), memory(nullptr) {
        setup_tracing(tf, name);
    }

    virtual ~sc_slave_module() {}

};
#endif // SLAVE_MODULE_HPP