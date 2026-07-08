#ifndef MASTER_WRAPPER_HPP
#define MASTER_WRAPPER_HPP

#include "master_module.hpp"

template <int A_WIDTH, int MASTER_D_WIDTH, int BUS_D_WIDTH>
class sc_master_wrapper_module : public sc_module {

    using addr_t = sc_lv<A_WIDTH>;
    using master_data_t = sc_lv<MASTER_D_WIDTH>;
    using bus_data_t = sc_lv<BUS_D_WIDTH>;

public:
    
    sc_in<bool> clk;
    sc_in<bus_data_t> input;
    sc_out<bus_data_t> out;
    sc_out<addr_t> address;
    sc_in<sc_logic> ready;
    sc_out<sc_logic> write;
    sc_out<sc_logic> read;

    
    std::shared_ptr<sc_master_module<A_WIDTH, MASTER_D_WIDTH>> master;

    sc_signal<master_data_t> master_input;
    sc_signal<master_data_t> master_out;
    sc_signal<sc_logic> master_ready;

    SC_HAS_PROCESS(sc_master_wrapper_module);

    sc_master_wrapper_module(sc_module_name name, TraceManager* tf,
        std::shared_ptr<sc_master_module<A_WIDTH, MASTER_D_WIDTH>> master;)
        : sc_module(name), master(master) {

        this->master->clk(this->clk);
        this->master->address(this->address);
        this->master->write(this->write);
        this->master->read(this->read);

        this->master->input(master_input);
        this->master->out(master_out);
        this->master->ready(master_ready);

        
        SC_METHOD(input_converter);
        sensitive << this->input;

        SC_METHOD(output_converter);
        sensitive << master_out << this->ready;

        
        if (tf) {
            tf->trace(this->input, "wrapper_master_input");
            tf->trace(this->out, "wrapper_master_out");
            tf->trace(this->ready, "wrapper_master_ready");
        }
    }

private:

    void input_converter() {
        bus_data_t bus_data = this->input.read();

        if constexpr (BUS_D_WIDTH == MASTER_D_WIDTH) {
            master_input.write(bus_data);
        }
        else if constexpr (BUS_D_WIDTH > MASTER_D_WIDTH) {
            // Narrowing: LSBs
            master_input.write(ccvr::concat::lsb<MASTER_D_WIDTH>(bus_data));
        }
        else {
            // Widening: sign-extend
            master_input.write(ccvr::concat::sign_extend<MASTER_D_WIDTH>(bus_data));
        }
    }

     void output_converter() {
        master_ready.write(this->ready.read());

        if constexpr (BUS_D_WIDTH == MASTER_D_WIDTH) {
            this->out.write(master_out.read());
        }
        else if constexpr (MASTER_D_WIDTH > BUS_D_WIDTH) {
            // Narrowing: LSBs
            this->out.write(ccvr::concat::lsb<BUS_D_WIDTH>(master_out.read()));
        }
        else {
            // Widening: sign-extend
            this->out.write(ccvr::concat::sign_extend<BUS_D_WIDTH>(master_out.read()));
        }
    }

};

#endif // MASTER_WRAPPER_HPP
