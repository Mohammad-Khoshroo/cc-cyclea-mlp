#ifndef MASTER_SLAVE_SHARED_BUS_HPP
#define MASTER_SLAVE_SHARED_BUS_HPP

#include <systemc.h>
#include <cstdint>
#include <string>
#include <algorithm>
#include <memory>
#include <format>
#include <concepts>

#include "utils.hpp"
#include "include/bus-interface/master/port_bundle.hpp"
#include "include/bus-interface/slave/port_bundle.hpp"
#include "include/address-mapping/addrmap.hpp"
#include "libs/cc-vrapi/cc_vrapi.hpp"

using namespace sc_dt;
using namespace ccvr::cast;
using namespace ccvr::report;
namespace tr = ccvr::trace;

// Masters are serviced one at a time (blocking bus)
// Arbitration is round-robin
// Address decoding: each slave has an AddressMap; the bus translates
// the master's global address to a slave-local offset.

template <int mastersNum, int slavesNum, int A_WIDTH, int D_WIDTH>
    requires (mastersNum > 0 && slavesNum > 0 && A_WIDTH > 0 && D_WIDTH > 0)
class sc_bus : public sc_bus_identifier, public sc_module {

    using addr_t = sc_lv<A_WIDTH>;
    using data_t = sc_lv<D_WIDTH>;

    static addr_t make_max_addr() {
        // addr_t()   = sc_lv<A_WIDTH>: "000...0";
        // ~ addr_t() = sc_lv<A_WIDTH>: "111...1"; 
        return ~addr_t();
    }

    // Usage: SC_REPORT_INFO(log_ctx().c_str(),"MY LOG");
    std::string log_ctx() const { return std::format("sc_bus#{}", myID); }

private:

    uint16_t availSlaveNum = 0;
    uint16_t availMastersNum = 0;
    int myID = 0;

    sc_mutex bus_mutex;

    int priorities[mastersNum]; // round-robin priority queue

    // addressMaps[i] is nullptr until addSlave(i) is called
    std::shared_ptr<AddressMap> addressMaps[slavesNum];

    sc_signal<sc_logic> is_there_request;
    sc_signal<sc_logic> requests[mastersNum];

    sc_slave_portBundle<A_WIDTH, D_WIDTH>  slavePortBundles[slavesNum];
    sc_master_portBundle<A_WIDTH, D_WIDTH> masterPortBundles[mastersNum];

    sc_signal<addr_t> targetAddr; // global address (for tracing)
    sc_signal<addr_t> mappedAddr; // slave-local offset (for tracing)

    int selectedSlave = -1;
    int selectedMaster = -1;

    void checkRequest();
    void arbiter();
    void fetchMaster();
    void fetchSlave();
    void initialize(TraceManager* tf, std::string module_name);


public:
    sc_in<bool> clk;

    void addSlave(sc_slave_module<A_WIDTH, D_WIDTH>* slave, TraceManager* tf);
    void addMaster(sc_master_module<A_WIDTH, D_WIDTH>* master, TraceManager* tf);

    SC_HAS_PROCESS(sc_bus);
    sc_bus(sc_module_name name, TraceManager* tf , JsonTrace* jt=nullptr)
        : sc_bus_identifier(), sc_module(name)
    {
        initialize(tf, std::string(name));
        myID = sc_bus_identifier::gen();

        SC_THREAD(checkRequest);
        for (int i = 0; i < mastersNum; i++)
            sensitive << masterPortBundles[i].write<< masterPortBundles[i].read;

        SC_THREAD(arbiter);
        sensitive << clk.pos();

    }
};

#include "bus.inl"
#include "api.inl"
#include "fetch.inl"


#endif // MASTER_SLAVE_SHARED_BUS_HPP 