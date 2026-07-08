#ifndef WRAPPER_HPP
#define WRAPPER_HPP

#include "slave_module.hpp"

template <int A_WIDTH, int SLAVE_D_WIDTH, int BUS_D_WIDTH>
class sc_wrapper_module : public sc_module {

    using addr_t = sc_lv<A_WIDTH>;
    using slave_data_t = sc_lv<SLAVE_D_WIDTH>;
    using bus_data_t = sc_lv<BUS_D_WIDTH>;

public:
    
    sc_in<bool> clk;
    sc_in<sc_logic> chipSelect;
    sc_in<sc_logic> read;
    sc_in<sc_logic> write;
    sc_in<addr_t> address;
    sc_in<bus_data_t> input;
    sc_out<bus_data_t> out;
    sc_out<sc_logic> ready;

    
    sc_slave_module<A_WIDTH, SLAVE_D_WIDTH>* slave_inst;
    AddressMap* memory; 

    
    sc_signal<slave_data_t> slave_input;
    sc_signal<slave_data_t> slave_out;
    sc_signal<sc_logic> slave_ready;

    SC_HAS_PROCESS(sc_wrapper_module);
    
    sc_wrapper_module(sc_module_name name, TraceManager* tf,
        sc_slave_module<A_WIDTH, SLAVE_D_WIDTH>* slave)
        : sc_module(name), slave_inst(slave) {

        
        this->memory = slave->memory;

        
        
        slave->clk(this->clk);
        slave->chipSelect(this->chipSelect);
        slave->read(this->read);
        slave->write(this->write);
        slave->address(this->address);

        
        slave->input(slave_input);
        slave->out(slave_out);
        slave->ready(slave_ready);

        
        SC_METHOD(input_converter);
        sensitive << this->input;

        SC_METHOD(output_converter);
        sensitive << slave_out << slave_ready;

        
        if (tf) {
            tf->trace(this->address, "wrapper_address");
            tf->trace(this->input, "wrapper_input");
            tf->trace(this->out, "wrapper_out");
            tf->trace(this->read, "wrapper_read");
            tf->trace(this->write, "wrapper_write");
            tf->trace(this->ready, "wrapper_ready");
            tf->trace(this->chipSelect, "wrapper_chipselect");
        }
    }

private:

    void input_converter() {
        
        if constexpr (BUS_D_WIDTH == SLAVE_D_WIDTH) {
            slave_input.write(this->input.read());
        }
        else if constexpr (BUS_D_WIDTH > SLAVE_D_WIDTH) {
            
            bus_data_t bus_data = this->input.read();
            slave_data_t slave_data;
            for (int i = 0; i < SLAVE_D_WIDTH; i++) {
                slave_data[i] = bus_data[i];
            }
            slave_input.write(slave_data);
        }
        else {
            
            bus_data_t bus_data = this->input.read();
            slave_data_t slave_data = 0;
            for (int i = 0; i < BUS_D_WIDTH; i++) {
                slave_data[i] = bus_data[i];
            }
            slave_input.write(slave_data);
        }
    }

    void output_converter() {
        
        this->ready.write(slave_ready.read());

        
        if constexpr (BUS_D_WIDTH == SLAVE_D_WIDTH) {
            this->out.write(slave_out.read());
        }
        else if constexpr (BUS_D_WIDTH > SLAVE_D_WIDTH) {
            
            slave_data_t slave_data = slave_out.read();
            bus_data_t bus_data = 0;
            for (int i = 0; i < SLAVE_D_WIDTH; i++) {
                bus_data[i] = slave_data[i];
            }
            this->out.write(bus_data);
        }
        else {
            
            slave_data_t slave_data = slave_out.read();
            bus_data_t bus_data;
            for (int i = 0; i < BUS_D_WIDTH; i++) {
                bus_data[i] = slave_data[i];
            }
            this->out.write(bus_data);
        }
    }
};

#endif 
