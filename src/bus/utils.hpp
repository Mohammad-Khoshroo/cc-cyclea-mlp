#ifndef SC_BUS_UTILS_HPP
#define SC_BUS_UTILS_HPP

#include <systemc.h>
#include <string>
#include <format>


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
    // static inline (C++17+) avoids ODR violations when this header is
    // included in multiple translation units.
    // first bus will get ID = 0
    static inline int busID = -1;
public:
    sc_bus_identifier() = default;
    int gen() { return ++busID; }
    static int lastID() { return busID; }
};

#endif // SC_BUS_UTILS_HPP