#ifndef MMA_CONFIG_INL
#define MMA_CONFIG_INL

#include "config.hpp"

template<int A_WIDTH, int D_WIDTH>
void MMA_configUnit<A_WIDTH, D_WIDTH>::evalConfig()
{
    sc_lv<4> is_done_bits = "0000";

    while (true) {

        this->ready = SC_LOGIC_0;
        this->out = 0;

        do { wait(); } while (this->chipSelect.read() != SC_LOGIC_1);

        if (sync_.config_done)
        {
            SC_REPORT_INFO("MMA-Config", "New configuration cycle");
            sync_.config_done = false;
            is_done_bits = "0000";
        }

        const uint64_t localAddress = this->address.read().to_uint64() / 4;

        if ((this->write.read() == SC_LOGIC_1) &&
            (this->read.read() == SC_LOGIC_1))
        {
            SC_REPORT_FATAL("MMA-Config",
                "Conflict: both read and write are asserted");
        }

        if (this->write.read() == SC_LOGIC_1)
        {
            switch (localAddress) {
            case 0:
                _A_width = this->input.read();
                is_done_bits[0] = SC_LOGIC_1;
                break;
            case 1:
                _A_length = this->input.read();
                is_done_bits[1] = SC_LOGIC_1;
                break;
            case 2:
                _B_width = this->input.read();
                is_done_bits[2] = SC_LOGIC_1;
                break;
            case 3:
                _B_length = this->input.read();
                is_done_bits[3] = SC_LOGIC_1;
                break;
            default:
                SC_REPORT_ERROR("MMA-Config",
                    std::format("Invalid write address {} in config state",
                        localAddress).c_str());
                break;
            }
        }
        else if (this->read.read() == SC_LOGIC_1)
        {
            sc_lv<D_WIDTH> val = 0;
            switch (localAddress) {
            case 4:
                val[0] = sync_.config_done ? SC_LOGIC_1 : SC_LOGIC_0;
                this->out = val;
                break;
            case 5:
                val[0] = sync_.load_done ? SC_LOGIC_1 : SC_LOGIC_0;
                this->out = val;
                break;
            case 6:
                val[0] = sync_.result_done ? SC_LOGIC_1 : SC_LOGIC_0;
                this->out = val;
                break;
            case 7:
                val[0] = sync_.store_done ? SC_LOGIC_1 : SC_LOGIC_0;
                this->out = val;
                break;
            default:
                SC_REPORT_ERROR("MMA-Config",
                    std::format("Invalid read address {} in config state",
                        localAddress).c_str());
                break;
            }
        }

        this->ready = SC_LOGIC_1;

        bool all_done = (is_done_bits[0] & is_done_bits[1] &
            is_done_bits[2] & is_done_bits[3]) == SC_LOGIC_1;

        if (all_done && !sync_.config_done)
        {
            sync_.config_done = true;
            sync_.config_done_ev.notify();
        }

        wait();

    }
}

#endif // MMA_CONFIG_INL