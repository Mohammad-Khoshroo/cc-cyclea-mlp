#ifndef DMA_DISTRIBUTOR_HPP
#define DMA_DISTRIBUTOR_HPP

#include <systemc.h>
#include "include/bus-interface/master/master_module.hpp"
#include "libs/cc-vrapi/cc_vrapi.hpp"

using namespace sc_dt;
using namespace ccvr::cast;
using namespace ccvr::report;

// ============================================================================
// sc_distributor_module — master module used by DMA for bus access
//
// Two instances per DMA:
//   - global:    master on the main system bus (accesses memory-mapped slaves)
//   - exclusive: master on the dedicated DMA bus (accesses private slaves)
// ============================================================================

template<int A_WIDTH, int D_WIDTH>
class sc_distributor_module : public sc_master_module<A_WIDTH, D_WIDTH> {
    template<int, int> friend class DMA;
public:
    sc_distributor_module(sc_module_name name, TraceManager* tf)
        : sc_master_module<A_WIDTH, D_WIDTH>(name, tf) {}
};

#endif // DMA_DISTRIBUTOR_HPP