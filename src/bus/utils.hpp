#include "include/bus-interface/master/port_bundle.hpp"
#include "include/bus-interface/slave/port_bundle.hpp"
#include "include/address-mapping/addrmap.hpp"
#include "libs/cc-vrapi/cc_vrapi.hpp"

using namespace sc_dt;
using namespace ccvr::cast;
using namespace ccvr::report;
namespace tr = ccvr::trace;


// Helper class for RAII-style mutex locking
// Resource Acquisition Is Initialization
class sc_mutex_lock {
    sc_mutex& mtx;
public:
    // explicit ensures the lock object must be created intentionally,
    // avoiding accidental implicit conversions from sc_mutex.
    // sc_mutex_lock lock(my_mutex);
    explicit sc_mutex_lock(sc_mutex& m) : mtx(m) { mtx.lock(); }
    ~sc_mutex_lock() { mtx.unlock(); }

    sc_mutex_lock(const sc_mutex_lock&) = delete;
    sc_mutex_lock& operator=(const sc_mutex_lock&) = delete;
};

class sc_bus_identifier {
    static int busID;
public:
    sc_bus_identifier() = default;
    int gen() { return ++busID; }
    static int lastID() { return busID; }
};

int sc_bus_identifier::busID = -1;