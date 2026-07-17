#ifndef TB_HPP
#define TB_HPP

#include <systemc.h>
#include <string>
#include <format>

#include "system.hpp"
#include "include/def.hpp"
#include "libs/cc-vrapi/cc_vrapi.hpp"

using namespace sc_dt;
using namespace ccvr::cast;
using namespace ccvr::report;
namespace tr = ccvr::trace;

class Testbench : public sc_module {
private:
    std::shared_ptr<TraceManager> tf_;
    std::shared_ptr<JsonTrace>    jt_;
    std::shared_ptr<System>       dut_;

public:
    SC_HAS_PROCESS(Testbench);

    explicit Testbench(sc_module_name name)
        : sc_module(name)
    {
        
        config::set_log_file_path(OUT_LOG);
        config::set_min_severity(SC_INFO);
        
        config::set_force_no_color(false);
        config::set_capture_hierarchy(true);
        handler::init_report_handler(OUT_LOG);

        SC_REPORT_INFO("TB", "========================================");
        SC_REPORT_INFO("TB", "  AFTAB System Simulation Starting      ");
        SC_REPORT_INFO("TB", "========================================");

        
        CC_VRWRAPPER_REGISTER_COMMON_TYPES();
        tr::register_signal_type<sc_lv<32>>();
        tr::register_signal_type<sc_lv<16>>();
        tr::register_signal_type<sc_lv<8>>();
        tr::register_signal_type<sc_lv<2>>();

        
        tf_ = tr::create_trace_file(OUT_VCD);
        tf_->set_time_unit(10.0, SC_PS);
        tf_->set_top_scope("tb");

        
        jt_ = tr::create_json_trace(OUT_JSON);

        
        dut_ = std::make_shared<System>("dut", tf_.get(), jt_.get());

    }

    ~Testbench()
    {
        SC_REPORT_INFO("TB", "========================================");
        SC_REPORT_INFO("TB", "  Simulation End                        ");
        SC_REPORT_INFO("TB", "========================================");

        tf_->close();
        jt_->write();
        stats::print();
        handler::close_report_log();
    }
};

int sc_main(int argc, char* argv[])
{
    (void)argc;
    (void)argv;
    
    Testbench tb("tb");
    
    sc_start(145700, SC_NS);
    
    return 0;
}

#endif

// mohammad-khoshroo@DESKTOP-GMQQFUO:/mnt/d/MCI/cc-cyclea-mlp$ 
// g++ -std=c++20 -Wall -Wextra     -I$SYSTEMC_HOME/include     -I./include     -I./src     -I./libs/cc-vrapi     -L$SYSTEMC_HOME/lib -Wl,-rpath,$SYSTEMC_HOME/lib     tb.cpp     -lsystemc -lz -lpthread     -o out/sim > out/compile.log   2>&1
// ./out/sim > out/sim.terminal.log 2>&1
// find src/peripherals/dma/ -maxdepth 1 -type f -exec sh -c 'for f do echo "=== $f ==="; cat "$f"; echo; done' sh {} + >out.txt