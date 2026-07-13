#ifndef MMA_HPP
#define MMA_HPP

#include "buffer.hpp"
#include "config.hpp"
#include "sync.hpp"
#include "libs/cc-vrapi/cc_vrapi.hpp"
#include <tuple>

using namespace sc_dt;
using namespace ccvr::cast;
using namespace ccvr::report;

template <int A_WIDTH, int D_WIDTH>
class MMA : public sc_module {

    using addr_t = sc_lv<A_WIDTH>;
    using data_t = sc_lv<D_WIDTH>;

private:

    MMA_sync sync_;

    // these are sc_signals cause they shared between config and buffer 
    // the could be data_t but this is better 
    // Register-style signals, so sc_buffer
    sc_buffer<data_t> _A_width;
    sc_buffer<data_t> _A_length;
    sc_buffer<data_t> _B_width;
    sc_buffer<data_t> _B_length;

    void evalResult();
    inline void multiplyMatrices();

public:

    std::unique_ptr<MMA_configUnit<A_WIDTH, D_WIDTH>> config;
    std::unique_ptr<MMA_bufferUnit<A_WIDTH, D_WIDTH>> buffer;

    sc_in<bool> clk;
    sc_out<sc_logic> interrupt;


    SC_HAS_PROCESS(MMA);
    MMA(sc_module_name name,
        TraceManager* tf,
        const std::map<std::string,
        std::tuple<sc_address_space*, uint64_t, uint64_t>>&addrMaps);
    : sc_module(name)
    {
        const std::string prefix = std::string(name);

        auto it = addrMaps.find("config");
        if (it != addrMaps.end())
        {
            config = std::make_unique<MMA_configUnit<A_WIDTH, D_WIDTH>>(
                (prefix + "_config").c_str(),
                tf,
                std::get<0>(it->second),
                std::get<1>(it->second),
                std::get<2>(it->second),
                sync_
            );

            config->_A_width(this->_A_width);
            config->_A_length(this->_A_length);
            config->_B_width(this->_B_width);
            config->_B_length(this->_B_length);

            config->clk(this->clk);
        }
        else
            SC_REPORT_FATAL("MMA", "Missing address map for 'config'");


        auto it = addrMaps.find("buffer");
        if (it != addrMaps.end())
        {
            buffer = std::make_unique<MMA_bufferUnit<A_WIDTH, D_WIDTH>>(
                (prefix + "_buffer").c_str(),
                tf,
                std::get<0>(it->second),
                std::get<1>(it->second),
                std::get<2>(it->second),
                sync_
            );

            buffer->_A_width(this->_A_width);
            buffer->_A_length(this->_A_length);
            buffer->_B_width(this->_B_width);
            buffer->_B_length(this->_B_length);

            buffer->clk(this->clk);
        }
        else
            SC_REPORT_FATAL("MMA", "Missing address map for 'buffer'");


        SC_THREAD(evalResult);
        sensitive << clk.pos();
    }

};

#include "mma.inl"


#endif // MMA_HPP