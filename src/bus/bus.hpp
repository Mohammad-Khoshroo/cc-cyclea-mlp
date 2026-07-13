#ifndef MASTER_SLAVE_SHARED_BUS_HPP
#define MASTER_SLAVE_SHARED_BUS_HPP

#include <systemc.h>
#include <cstdint>
#include <string>
#include <algorithm>
#include <memory>
#include <format>
#include <concepts>

#include "include/bus-interface/master/port_bundle.hpp"
#include "include/bus-interface/slave/port_bundle.hpp"
#include "include/bus-interface/addrmap.hpp"
#include "libs/cc-vrapi/cc_vrapi.hpp"

using namespace sc_dt;
using namespace ccvr::cast;
using namespace ccvr::report;
namespace tr = ccvr::trace;

// ============================================================================
// Constants
// ============================================================================

// Note: MAX_ADDR is computed per-instantiation because it depends on A_WIDTH.
// We use a helper function instead of a macro to avoid UB from dangling
// .c_str() pointers on temporary std::string objects.

// ============================================================================
// RAII mutex lock helper
// ============================================================================

class sc_mutex_lock {
    sc_mutex& mtx;
public:
    explicit sc_mutex_lock(sc_mutex& m) : mtx(m) { mtx.lock(); }
    ~sc_mutex_lock() { mtx.unlock(); }

    sc_mutex_lock(const sc_mutex_lock&) = delete;
    sc_mutex_lock& operator=(const sc_mutex_lock&) = delete;
};

// ============================================================================
// Bus identifier (auto-incrementing ID across all bus instances)
// ============================================================================

class sc_bus_identifier {
    static int busID;
public:
    sc_bus_identifier() = default;
    int gen() { return ++busID; }
    static int lastID() { return busID; }
};

// ============================================================================
// sc_bus — shared bus with round-robin arbitration
// ============================================================================
//
// Template parameters:
//   mastersNum  — number of master slots
//   slavesNum   — number of slave slots
//   A_WIDTH     — address bus width (bits)
//   D_WIDTH     — data bus width (bits)
//
// Behavior:
//   - Masters are serviced one at a time (blocking bus).
//   - Arbitration is round-robin: the granted master moves to the back of
//     the priority queue for the next round.
//   - Address decoding: each slave has an AddressMap; the bus translates
//     the master's global address to a slave-local offset.
//

template <int mastersNum, int slavesNum, int A_WIDTH, int D_WIDTH>
    requires (mastersNum > 0 && slavesNum > 0 && A_WIDTH > 0 && D_WIDTH > 0)
class sc_bus : public sc_bus_identifier, public sc_module {

    using addr_t = sc_lv<A_WIDTH>;
    using data_t = sc_lv<D_WIDTH>;

private:
    // ----------------------------------------------------------------
    // State
    // ----------------------------------------------------------------
    uint16_t availSlaveNum   = 0;
    uint16_t availMastersNum = 0;
    int      myID            = 0;

    sc_mutex bus_mutex;                       // protects arbitration state
    int      priorities[mastersNum];          // round-robin priority queue

    // addressMaps[i] is nullptr until addSlave(i) is called
    std::shared_ptr<AddressMap> addressMaps[slavesNum];

    // ----------------------------------------------------------------
    // Internal signals
    // ----------------------------------------------------------------
    sc_signal<sc_logic> is_there_request;
    sc_signal<sc_logic> requests[mastersNum];

    sc_slave_portBundle<A_WIDTH, D_WIDTH>  slavePortBundles[slavesNum];
    sc_master_portBundle<A_WIDTH, D_WIDTH> masterPortBundles[mastersNum];

    sc_signal<addr_t> targetAddr;             // global address (for tracing)
    sc_signal<addr_t> mappedAddr;             // slave-local offset (for tracing)

    int selectedSlave = -1;
    int selectedMaster = -1;

    // ----------------------------------------------------------------
    // Internal methods
    // ----------------------------------------------------------------
    void checkRequest();
    void arbiter();
    void fetchMaster();
    void fetchSlave();
    void initialize(TraceManager* tf);

    // ----------------------------------------------------------------
    // Helpers
    // ----------------------------------------------------------------
    static addr_t make_max_addr() {
        // All-ones pattern: bitwise NOT of default-constructed (all-zero) sc_lv.
        return ~addr_t();
    }

    std::string log_ctx() const {
        return std::format("sc_bus#{}", myID);
    }

public:
    sc_in<bool> clk;

    // ----------------------------------------------------------------
    // Public API
    // ----------------------------------------------------------------
    void addSlave(sc_slave_module<A_WIDTH, D_WIDTH>* slave, TraceManager* tf);
    void addMaster(sc_master_module<A_WIDTH, D_WIDTH>* master, TraceManager* tf);

    SC_HAS_PROCESS(sc_bus);
    sc_bus(sc_module_name name, TraceManager* tf);
};

#endif // MASTER_SLAVE_SHARED_BUS_HPP 