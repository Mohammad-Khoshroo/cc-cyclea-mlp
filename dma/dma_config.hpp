#ifndef DMA_CONFIG_HPP
#define DMA_CONFIG_HPP 

#include "bus/slave_module.hpp"
using namespace sc_dt;

template<int, int>
class DMA;

template<int A_WIDTH, int D_WIDTH>
class DMA_configUnit : public sc_slave_module<A_WIDTH, D_WIDTH> {

    using addr_t = sc_lv<A_WIDTH>;
    using data_t = sc_lv<D_WIDTH>;

private:

    void evalConfig() {

        while (true) {

            this->ready = SC_LOGIC_0;
            this->out = 0;

            do { wait(this->clk.posedge_event()); } while (this->chipSelect != SC_LOGIC_1);

            uint64_t localAddress = this->address.read().to_uint64();

            if (this->write.read() == SC_LOGIC_1) {
                switch (localAddress) {

                case 0:
                    cout << this->input.read() << ": wordsNum" << endl;
                    wordsNum = this->input.read();
                    break;

                case 1:
                    cout << this->input.read() << ": fromAddress" << endl;
                    fromAddress = this->input.read();
                    break;

                case 2:
                    cout << this->input.read() << ": toAddress" << endl;
                    toAddress = this->input.read();
                    break;

                case 3:
                    cout << this->input.read() << ": mode" << endl;
                    mode = this->input.read();
                    break;

                default:
                    SC_REPORT_ERROR("DMA", "Invalid address in config state.");
                    break;
                }
            }
            else if (this->read.read() == SC_LOGIC_1) {
                if (localAddress == 4)
                {
                    sc_lv<D_WIDTH> val = 0;
                    val[0] = this->is_transfer_done.read();
                    this->out = val;
                }
                else
                    SC_REPORT_ERROR("DMA", "Invalid address for process check.");
            }

            this->ready = SC_LOGIC_1;

            wait(this->clk.posedge_event());
        }
    }


protected:

    sc_in<sc_logic> is_transfer_done;

    sc_out<data_t> wordsNum;
    sc_out<addr_t> fromAddress;  //based on global address mapping
    sc_out<addr_t> toAddress;    //based on exclusive DMA bus address mapping
    sc_out<data_t> mode;         // 1: config_is_done/ 2: Ld/ 3: St

    template<int, int> friend class DMA;


public:

    SC_HAS_PROCESS(DMA_configUnit);
    DMA_configUnit(sc_module_name name, sc_trace_file* tf, sc_address_space* space, int startAddress, int memorySize)
        : sc_slave_module<A_WIDTH, D_WIDTH>(name, tf, space, startAddress, memorySize) {

        std::string prefix = std::string(name);

        sc_trace(tf, fromAddress, (prefix + "/fromAddress").c_str());
        sc_trace(tf, toAddress, (prefix + "/toAddress").c_str());
        sc_trace(tf, wordsNum, (prefix + "/wordsNum").c_str());
        sc_trace(tf, mode, (prefix + "/mode").c_str());

        SC_THREAD(evalConfig);
        this->sensitive << this->clk.pos();

    }
};


#endif // DMA_CONFIG_HPP