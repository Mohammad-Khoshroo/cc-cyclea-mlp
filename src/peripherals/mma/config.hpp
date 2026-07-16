#ifndef MMA_CONFIG_HPP
#define MMA_CONFIG_HPP

#include <systemc.h>
#include <string>
#include <cstdint>

#include "include/bus-interface/slave/slave_module.hpp"
#include "include/matrix-2D/matrix.hpp"
#include "sync.hpp"
#include "libs/cc-vrapi/cc_vrapi.hpp"

using namespace sc_dt;
using namespace ccvr::cast;
using namespace ccvr::report;

template<int, int> class MMA;

template<int A_WIDTH, int D_WIDTH>
class MMA_configUnit : public sc_slave_module<A_WIDTH, D_WIDTH> {

    using addr_t = sc_lv<A_WIDTH>;
    using data_t = sc_lv<D_WIDTH>;

private:

    void evalConfig();

protected:

    MMA_sync& sync_;

    sc_out<data_t> _A_width;
    sc_out<data_t> _A_length;
    sc_out<data_t> _B_width;
    sc_out<data_t> _B_length;

    template<int, int> friend class MMA;

public:

    SC_HAS_PROCESS(MMA_configUnit);
    MMA_configUnit(
        sc_module_name name,
        TraceManager* tf,
        sc_address_space* space,
        uint64_t startAddress,
        uint64_t memorySize,
        MMA_sync& sync) :
        sc_slave_module<A_WIDTH, D_WIDTH>(name, tf, space, startAddress, memorySize)
        , sync_(sync)
    {

        if (tf) {
            const std::string prefix = std::string(name);
            tf->trace(_A_width, prefix + "/_A_width");
            tf->trace(_A_length, prefix + "/_A_length");
            tf->trace(_B_width, prefix + "/_B_width");
            tf->trace(_B_length, prefix + "/_B_length");
        }

        SC_THREAD(evalConfig);
        this->sensitive << this->clk.pos();

    }

    void start_of_simulation() override {
        _A_width.write(0);
        _A_length.write(0);
        _B_width.write(0);
        _B_length.write(0);

    }
};

#include "config.inl"

#endif //MMA_CONFIG_HPP