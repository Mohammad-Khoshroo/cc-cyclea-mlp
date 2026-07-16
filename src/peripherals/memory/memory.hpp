#ifndef MEMORY_HPP
#define MEMORY_HPP


#include "include/bus-interface/slave/slave_module.hpp"
#include "libs/cc-vrapi/cc_vrapi.hpp"

using namespace sc_dt;
using namespace ccvr::cast;
using namespace ccvr::report;

template <int A_WIDTH, int D_WIDTH>
class Memory : public sc_slave_module<A_WIDTH, D_WIDTH> {

    using data_t = sc_lv<D_WIDTH>;
    using addr_t = sc_lv<A_WIDTH>;

private:
    enum class State
    {
        IDLE = 0,
        READ = 1,
        WRITE = 2,
    };

    // Register of Memory
    // Instructions and Data
    std::vector<data_t> regFile;

    // Write File Stream
    // Save Files
    std::vector<uint64_t> _dumpTimes; // times to dump memory

    std::ofstream memoryFile;
    std::string _memPath; // Path to memory file

    std::ofstream dumpFile;
    std::string _dumpPath; // Path to dump file

    // Trace signal
    sc_signal<sc_lv<2>> traceState;

    /*Functions*/
    /////////////////////////////////////////////////////////////////////////
    void readCSV(csv::CSVReader& fileStream, bool fullMemory = true);
    void writeCSV(std::ofstream& outFile);
    void checkFile();
    void checkdumpFile();

    void evalRead();
    void evalWrite();
    void evalReady();
    // when you save all Memory n dumpFile
    void dump_clk();



public:

    SC_HAS_PROCESS(Memory);

    Memory(
        sc_module_name name,
        TraceManager* tf,
        sc_address_space* space,
        uint64_t startAddress,
        uint64_t memorySize,
        std::string memPath,
        bool is_max,
        std::string dumpPath = "",
        std::vector<uint64_t> dumpTimes = {})
        :sc_slave_module<A_WIDTH, D_WIDTH>(name, tf, space, startAddress, memorySize)
        , _dumpTimes(std::move(dumpTimes))
        , _memPath(std::move(memPath))
        , _dumpPath(std::move(dumpPath))
    {
        checkFile();

        csv::CSVReader csvFile(_memPath.c_str());
        readCSV(csvFile, is_max);

        checkdumpFile();

        if (tf) {
            const std::string prefix = std::string(name);
            tf->trace(traceState, prefix + "/traceState");
        }

        // synchronous read
        SC_THREAD(evalRead);
        this->sensitive << this->clk.pos();

        // synchronous write
        SC_THREAD(evalWrite);
        this->sensitive << this->clk.pos();

        SC_THREAD(evalReady);
        this->sensitive << this->clk.pos();
    }

    ~Memory()
    {
        // Output files
        memoryFile.open(_dumpPath, std::ios::out);
        if (memoryFile.is_open())
            writeCSV(memoryFile);
        else
            SC_REPORT_FATAL("Memory",
                std::format("Failed to open memory output file: '{}'", _dumpPath).c_str());

        memoryFile.close();

        if (dumpFile.is_open())
            dumpFile.close();

    }
};

#include "memory.inl"
#include "io.inl"

#endif // MEMORY_HPP