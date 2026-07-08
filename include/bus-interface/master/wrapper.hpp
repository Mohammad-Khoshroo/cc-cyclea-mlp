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

    
    sc_master_module<A_WIDTH, MASTER_D_WIDTH>* master_inst;

    sc_signal<master_data_t> master_input;
    sc_signal<master_data_t> master_out;
    sc_signal<sc_logic> master_ready;

    SC_HAS_PROCESS(sc_master_wrapper_module);

    sc_master_wrapper_module(sc_module_name name, TraceManager* tf,
        sc_master_module<A_WIDTH, MASTER_D_WIDTH>* master)
        : sc_module(name), master_inst(master) {

        master->clk(this->clk);
        master->address(this->address);
        master->write(this->write);
        master->read(this->read);

        master->input(master_input);
        master->out(master_out);
        master->ready(master_ready);

        
        SC_METHOD(input_converter);
        sensitive << this->input;

        SC_METHOD(output_converter);
        sensitive << master_out << this->ready;

        
        if (tf) {
            tf->trace(this->address, "wrapper_master_address");
            tf->trace(this->input, "wrapper_master_input");
            tf->trace(this->out, "wrapper_master_out");
            tf->trace(this->read, "wrapper_master_read");
            tf->trace(this->write, "wrapper_master_write");
            tf->trace(this->ready, "wrapper_master_ready");
        }
    }

private:

    void input_converter() {
        
        if constexpr (BUS_D_WIDTH == MASTER_D_WIDTH) {
            master_input.write(this->input.read());
        }
        else if constexpr (BUS_D_WIDTH > MASTER_D_WIDTH) {    
            bus_data_t bus_data = this->input.read();
            master_data_t master_data;
            for (int i = 0; i < MASTER_D_WIDTH; i++) {
                master_data[i] = bus_data[i];
            }
            master_input.write(master_data);
        }
        else {
            bus_data_t bus_data = this->input.read();
            master_data_t master_data = 0;
            for (int i = 0; i < BUS_D_WIDTH; i++) {
                master_data[i] = bus_data[i];
            }
            master_input.write(master_data);
        }
    }

    void output_converter() {
        
        master_ready.write(this->ready.read());

        if constexpr (BUS_D_WIDTH == MASTER_D_WIDTH) {
            this->out.write(master_out.read());
        }
        else if constexpr (BUS_D_WIDTH > MASTER_D_WIDTH) {
            
            master_data_t master_data = master_out.read();
            bus_data_t bus_data = 0;
            for (int i = 0; i < MASTER_D_WIDTH; i++) {
                bus_data[i] = master_data[i];
            }
            this->out.write(bus_data);
        }
        else {            
            master_data_t master_data = master_out.read();
            bus_data_t bus_data;
            for (int i = 0; i < BUS_D_WIDTH; i++) {
                bus_data[i] = master_data[i];
            }
            this->out.write(bus_data);
        }
    }
};

#endif 
