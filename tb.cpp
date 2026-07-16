#ifndef TB_HPP
#define TB_HPP

#include <systemc.h>
#include <string>
#include <format>

#include "system.hpp"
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
        // ----- 1. Report handler setup -----
        config::set_log_file_path("out/sim.log");
        config::set_min_severity(SC_INFO);
        // config::set_log_as_json(true);
        config::set_force_no_color(false);
        config::set_capture_hierarchy(true);
        handler::init_report_handler("out/sim.log");

        SC_REPORT_INFO("TB", "========================================");
        SC_REPORT_INFO("TB", "  AFTAB System Simulation Starting      ");
        SC_REPORT_INFO("TB", "========================================");

        // ----- 2. Register common types for auto-trace -----
        CC_VRWRAPPER_REGISTER_COMMON_TYPES();
        tr::register_signal_type<sc_lv<32>>();
        tr::register_signal_type<sc_lv<16>>();
        tr::register_signal_type<sc_lv<8>>();
        tr::register_signal_type<sc_lv<2>>();

        // ----- 3. VCD trace -----
        tf_ = tr::create_trace_file("out/wave");
        tf_->set_time_unit(10.0, SC_PS);
        tf_->set_top_scope("tb");

        // ----- 4. JSON trace (TRIGGERED delta mode) -----
        jt_ = tr::create_json_trace("out/wave.json");

        // ----- 5. Instantiate the DUT -----
        dut_ = std::make_shared<System>("dut", tf_.get());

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
    
    sc_start(5000, SC_NS);
    
    return 0;
}

#endif // TB_HPP