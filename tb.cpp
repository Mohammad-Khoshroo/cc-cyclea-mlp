#include "system.hpp"

int sc_main(int argc, char* argv[]) {


    sc_trace_file* tf = sc_create_vcd_trace_file("dma_test");

    System* system = new System(sc_module_name("top"), tf);

    sc_start();
    sc_close_vcd_trace_file(tf);

    return 0;
}