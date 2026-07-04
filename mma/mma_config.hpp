#ifndef MMA_CONFIG_HPP
#define MMA_CONFIG_HPP

#include "matrix.hpp"
#include "bus/slave_module.hpp"
using namespace sc_dt;

template<int, int>
class MMA;

template<int A_WIDTH, int D_WIDTH>
class MMA_configUnit : public sc_slave_module<A_WIDTH, D_WIDTH> {

    using addr_t = sc_lv<A_WIDTH>;
    using data_t = sc_lv<D_WIDTH>;

private:

    void evalConfig() {

        sc_lv<4> is_done_bits = "0000";
        is_config_done = SC_LOGIC_0;

        while (true) {

            this->ready = SC_LOGIC_0;
            this->out = 0;


            do {
                // if (is_result_done.read() == SC_LOGIC_1)
                // {
                //     is_config_done = SC_LOGIC_0;
                //     is_done_bits = "0000";
                // }
                wait(this->clk.posedge_event());
            } while (this->chipSelect.read() != SC_LOGIC_1);

            if (is_config_done.read() == SC_LOGIC_1)
            {
                SC_REPORT_INFO("MMA-Config", "You Do new Configuration");
                is_config_done = SC_LOGIC_0;
                is_done_bits = "0000";
            }

            uint64_t localAddress = this->address.read().to_uint64();

            if ((this->write.read() == SC_LOGIC_1) && this->read.read() == SC_LOGIC_1)
                SC_REPORT_FATAL("MMA-Config", "Conflict: both read and write are asserted");

            if (this->write.read() == SC_LOGIC_1)
            {
                switch (localAddress) {

                case 0:
                    // std::cout << this->input.read() << ": _A_width" << endl;
                    _A_width = this->input.read();
                    is_done_bits[0] = SC_LOGIC_1;
                    break;

                case 1:
                    // std::cout << this->input.read() << ": _A_length" << endl;
                    _A_length = this->input.read();
                    is_done_bits[1] = SC_LOGIC_1;
                    break;

                case 2:
                    // std::cout << this->input.read() << ": _B_width" << endl;
                    _B_width = this->input.read();
                    is_done_bits[2] = SC_LOGIC_1;
                    break;

                case 3:
                    // std::cout << this->input.read() << ": _B_length" << endl;
                    _B_length = this->input.read();
                    is_done_bits[3] = SC_LOGIC_1;
                    break;
                case 4:

                default:
                    SC_REPORT_ERROR("MMA", "Invalid address in config state.");
                    break;
                }

            }
            else if (this->read.read() == SC_LOGIC_1)
            {
                sc_lv<D_WIDTH> val = 0;
                switch (localAddress) {

                case 4:
                    val[0] = is_config_done.read();
                    this->out = val;
                    break;

                case 5:
                    val[0] = is_load_done.read();
                    this->out = val;
                    break;

                case 6:
                    val[0] = is_result_done.read();
                    this->out = val;
                    break;

                case 7:
                    val[0] = is_store_done.read();
                    this->out = val;
                    break;
                default:
                    SC_REPORT_ERROR("MMA", "Invalid address in config state.");
                    break;
                }

            }

            this->ready = SC_LOGIC_1;
            is_config_done = is_done_bits[0] & is_done_bits[1] & is_done_bits[2] & is_done_bits[3];

            wait(this->clk.posedge_event());

        }
    }

protected:

    sc_in<sc_logic> is_load_done;
    sc_in<sc_logic> is_store_done;
    sc_in<sc_logic> is_result_done;

    sc_out<sc_logic>  is_config_done;

    sc_out<data_t> _A_width;
    sc_out<data_t> _A_length;
    sc_out<data_t> _B_width;
    sc_out<data_t> _B_length;

    template<int, int> friend class MMA;

public:

    SC_HAS_PROCESS(MMA_configUnit);
    MMA_configUnit(sc_module_name name, sc_trace_file* tf, sc_address_space* space, uint64_t startAddress, int memorySize)
        : sc_slave_module<A_WIDTH, D_WIDTH>(name, tf, space, startAddress, memorySize) {

        is_config_done = SC_LOGIC_0;
        _A_width = 0;
        _A_length = 0;
        _B_width = 0;
        _B_length = 0;

        std::string prefix = std::string(name);

        sc_trace(tf, is_config_done, (prefix + "/is_config_done").c_str());
        sc_trace(tf, _A_width, (prefix + "/_A_width").c_str());
        sc_trace(tf, _A_length, (prefix + "/_A_length").c_str());
        sc_trace(tf, _B_width, (prefix + "/_B_width").c_str());
        sc_trace(tf, _A_length, (prefix + "/_A_length").c_str());

        SC_THREAD(evalConfig);
        this->sensitive << this->clk.pos();

    }
};

#endif //MMA_CONFIG_HPP