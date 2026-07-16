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

    uint64_t clk_edges_ = 0;

public:
    SC_HAS_PROCESS(Testbench);

    explicit Testbench(sc_module_name name)
        : sc_module(name)
    {
        // ----- 1. Report handler setup -----
        config::set_log_file_path("logs/sim.log");
        config::set_min_severity(SC_INFO);
        config::set_force_no_color(false);
        config::set_capture_hierarchy(true);
        handler::init_report_handler("logs/sim.log");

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
        tf_ = tr::create_trace_file("wave");
        tf_->set_time_unit(10.0, SC_PS);
        tf_->set_top_scope("tb");

        // ----- 4. JSON trace (TRIGGERED delta mode) -----
        // We'll set the trigger after DUT construction (need clk signal).
        jt_ = tr::create_json_trace("wave.json");

        // ----- 5. Instantiate the DUT -----
        dut_ = std::make_shared<System>("dut", tf_.get());

        // Now that DUT exists, hook its clk into JSON trace + watch
        // (System's clk is internal — we trace it via top-level scope instead).
        // For simplicity, we add a counter SC_METHOD to verify sim is alive.
        SC_METHOD(count_clk_edges);
        // We can't directly access dut_'s clk (it's private). Instead, we
        // poll sim time in the run() thread.

        // ----- 6. Main stimulus thread -----
        SC_THREAD(run);
    }

    ~Testbench()
    {
        SC_REPORT_INFO("TB", "========================================");
        SC_REPORT_INFO("TB", "  Simulation End                        ");
        SC_REPORT_INFO("TB", "========================================");

        // Close VCD
        tf_->close();

        // Write JSON
        jt_->write();

        // Print stats
        stats::print();

        // Close report handler
        handler::close_report_log();
    }

private:

    void count_clk_edges() {
        ++clk_edges_;
    }

    void run()
    {
        SC_REPORT_INFO("TB", "Starting simulation — memory loaded internally");

        // No external stimulus needed: memory has its own program,
        // ISS will start fetching from address 0, MMA/DMA are idle
        // until the CPU configures them via MMIO writes.

        // Run for 5000 ns (= 1000 clock edges @ 5 ns period)
        SC_REPORT_INFO("TB",
            std::format("Running for {} ns", 5000).c_str());

        sc_start(5000, SC_NS);

        SC_REPORT_INFO("TB",
            std::format("Simulation stopped at {}", sc_time_stamp().to_string()).c_str());
    }
};

int sc_main(int argc, char* argv[])
{
    Testbench tb("tb");
    return 0;
}
