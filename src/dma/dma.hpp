#ifndef DMA_HPP
#define DMA_HPP

#include "bus/slave_module.hpp"
#include "bus/master_module.hpp"
#include "dma_config.hpp"
#include <tuple>

using namespace sc_dt;

template<int, int>
class DMA;

template<int A_WIDTH, int D_WIDTH>
class sc_distributor_module : public sc_master_module<A_WIDTH, D_WIDTH> {

    template<int, int> friend class DMA;

public:
    sc_distributor_module(sc_module_name name, sc_trace_file* tf) : sc_master_module<A_WIDTH, D_WIDTH>(name, tf) {};

};


template<int A_WIDTH, int D_WIDTH>
class DMA : public sc_module {

    using addr_t = sc_lv<A_WIDTH>;
    using data_t = sc_lv<D_WIDTH>;

private:


    void initialize() {

        global->address = 0;
        global->out = 0;
        global->read = SC_LOGIC_0;
        global->write = SC_LOGIC_0;

        exclusive->address = 0;
        exclusive->out = 0;
        exclusive->write = SC_LOGIC_0;
        exclusive->read = SC_LOGIC_0;

    }

    void transfer_from_memory_to_other(int offset) {

        global->address = fromAddress.read().to_uint64() + offset * 4;

        global->write = SC_LOGIC_0;
        global->read = SC_LOGIC_1;

        wait(clk.posedge_event());
        do { wait(clk.posedge_event()); } while (global->ready.read() != SC_LOGIC_1);

        global->write = SC_LOGIC_0;
        global->read = SC_LOGIC_0;

        // cout << "addr set to : " << toAddress.read().to_uint64() + offset << endl;

        exclusive->address = toAddress.read().to_uint64() + offset;


        cout << global->input.read() << endl;

        exclusive->out = global->input;

        exclusive->write = SC_LOGIC_1;
        exclusive->read = SC_LOGIC_0;

        wait(clk.posedge_event());
        do { wait(clk.posedge_event()); } while (exclusive->ready.read() != SC_LOGIC_1);

        exclusive->write = SC_LOGIC_0;
        exclusive->read = SC_LOGIC_0;

    }

    void transfer_from_other_to_memory(int offset) {

        exclusive->address = fromAddress.read().to_uint64() + offset;

        exclusive->write = SC_LOGIC_0;
        exclusive->read = SC_LOGIC_1;

        wait(clk.posedge_event());
        do { wait(clk.posedge_event()); } while (exclusive->ready.read() != SC_LOGIC_1);

        exclusive->write = SC_LOGIC_0;
        exclusive->read = SC_LOGIC_0;

        global->address = toAddress.read().to_uint64() + offset * 4;

        global->out = exclusive->input;

        global->write = SC_LOGIC_1;
        global->read = SC_LOGIC_0;

        wait(clk.posedge_event());
        do { wait(clk.posedge_event()); } while (global->ready.read() != SC_LOGIC_1);


        global->write = SC_LOGIC_0;
        global->read = SC_LOGIC_0;


    }

    void evalTransfer() {

        while (true) {

            // Wait until the mode is set to "config_is_done" (mode == 1)
            do { wait(clk.posedge_event()); } while (mode.read() != 1);

            initialize();

            // Wait until the mode is set to "RD" (mode == 2) or "WR" (mode == 3)
            do { wait(clk.posedge_event()); } while ((mode.read() != 2) && (mode.read() != 3));

            uint64_t _wordsNum = wordsNum.read().to_uint64();

            for (int offset = 0; offset < _wordsNum; ++offset) {

                if (mode.read() != 2 && mode.read() != 3) {
                    SC_REPORT_FATAL("DMA", "DMA mode changed unexpectedly during transfer.");
                    break;
                }

                if (mode.read() == 2)
                    transfer_from_memory_to_other(offset);

                else if (mode.read() == 3)
                    transfer_from_other_to_memory(offset);

            }

            interrupt = SC_LOGIC_1;

            is_transfer_done = SC_LOGIC_1; // true

            wait(clk.posedge_event());

            interrupt = SC_LOGIC_0;
        }
    }

    sc_signal<data_t> wordsNum;
    sc_signal<addr_t> fromAddress;  //based on global address mapping
    sc_signal<addr_t> toAddress;    //based on exclusive DMA bus address mapping
    sc_signal<data_t> mode;         // config_is_done/ Ld/ St

    sc_signal<sc_logic> is_transfer_done;


public:

    DMA_configUnit<A_WIDTH, D_WIDTH>* config;

    sc_distributor_module<A_WIDTH, D_WIDTH>* global;
    sc_distributor_module<A_WIDTH, D_WIDTH>* exclusive;

    sc_in<bool> clk;
    sc_out<sc_logic> interrupt;


    SC_HAS_PROCESS(DMA);
    DMA(sc_module_name name,
        sc_trace_file* tf,
        const std::map<std::string, std::tuple<sc_address_space*, uint64_t, uint64_t>>& addrMaps)
        : sc_module(name)
    {
        is_transfer_done = SC_LOGIC_0;

        std::string prefix = std::string(name);
        sc_trace(tf, is_transfer_done, (prefix + "/is_transfer_done").c_str());

        if (auto it = addrMaps.find("config"); it != addrMaps.end())
        {
            config = new DMA_configUnit<A_WIDTH, D_WIDTH>(
                (prefix + "_config").c_str(),
                tf,
                std::get<0>(it->second), // sc_address_space*
                std::get<1>(it->second), // startAddress
                std::get<2>(it->second)  // memorySize
            );

            config->clk(this->clk);

            config->is_transfer_done(this->is_transfer_done);

            config->wordsNum(this->wordsNum);
            config->fromAddress(this->fromAddress);
            config->toAddress(this->toAddress);
            config->mode(this->mode);

        }

        global = new sc_distributor_module<A_WIDTH, D_WIDTH>((prefix + "global").c_str(), tf);
        global->clk(this->clk);

        exclusive = new sc_distributor_module<A_WIDTH, D_WIDTH>((prefix + "_exclusive").c_str(), tf);
        global->clk(this->clk);

        initialize();

        SC_THREAD(evalTransfer);
        sensitive << clk.pos();
    }

};

#endif // DMA_HPP
