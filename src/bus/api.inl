#ifndef MASTER_SLAVE_SHARED_BUS_API
#define MASTER_SLAVE_SHARED_BUS_API

#include "bus.hpp"

template <int mastersNum, int slavesNum, int A_WIDTH, int D_WIDTH>
    requires (mastersNum > 0 && slavesNum > 0 && A_WIDTH > 0 && D_WIDTH > 0)
void sc_bus<mastersNum, slavesNum, A_WIDTH, D_WIDTH>::addSlave(
    sc_slave_module<A_WIDTH, D_WIDTH>* slave, TraceManager* tf)
{
    if (availSlaveNum >= slavesNum) {
        const auto msg = std::format(
            "Too many slaves added. '{}' — bus capacity ({}) exceeded",
            slave->name(), slavesNum
        );
        SC_REPORT_FATAL(log_ctx().c_str(), msg.c_str());
        return;
    }

    addressMaps[availSlaveNum] = slave->memory;

    slavePortBundles[availSlaveNum].bind(
        slave->address,
        slave->input,
        slave->out,
        slave->read,
        slave->write,
        slave->chipSelect,
        slave->ready
    );
    if (tf) { slavePortBundles[availSlaveNum].trace(tf, std::format("{}.{}",this->basename(),slave->basename())); }
    slavePortBundles[availSlaveNum].initialize();

    const auto msg = std::format(
        "Slave '{}' connected to slot {} (range=[0x{:x} - 0x{:x}])",
        slave->name(), availSlaveNum,
        slave->memory->start(), slave->memory->end()
    );
    SC_REPORT_INFO(log_ctx().c_str(), msg.c_str());

    ++availSlaveNum;
}

template <int mastersNum, int slavesNum, int A_WIDTH, int D_WIDTH>
    requires (mastersNum > 0 && slavesNum > 0 && A_WIDTH > 0 && D_WIDTH > 0)
void sc_bus<mastersNum, slavesNum, A_WIDTH, D_WIDTH>::addMaster(
    sc_master_module<A_WIDTH, D_WIDTH>* master, TraceManager* tf)
{
    if (availMastersNum >= mastersNum) {
        const auto msg = std::format(
            "Too many masters added. '{}' — bus capacity ({}) exceeded",
            master->name(), mastersNum
        );
        SC_REPORT_FATAL(log_ctx().c_str(), msg.c_str());
        return;
    }

    masterPortBundles[availMastersNum].bind(
        master->address,
        master->out,
        master->input,
        master->write,
        master->read,
        master->ready
    );
    if (tf) { masterPortBundles[availMastersNum].trace(tf,std::format("{}.{}",this->basename(),master->basename())); }
    masterPortBundles[availMastersNum].initialize();

    const auto msg = std::format(
        "Master '{}' connected to slot {}", master->name(), availMastersNum
    );
    SC_REPORT_INFO(log_ctx().c_str(), msg.c_str());

    ++availMastersNum;
}

#endif // MASTER_SLAVE_SHARED_BUS_API