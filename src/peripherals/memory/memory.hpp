#ifndef MEMORY_HPP
#define MEMORY_HPP

#include "include/csv/csv.hpp"
#include "include/sc_cast/sc_cast.hpp"
#include "bus/slave_module.hpp"

using namespace sc_dt;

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

    std::vector<uint64_t> _dumpTimes; // times to dump memory

    // Write File Stream
    // Save Files

    std::ofstream memoryFile;
    std::string _memPath; // Path to memory file

    std::ofstream dumpFile;
    std::string _dumpPath; // Path to dump file

    // Trace signal
    sc_signal<sc_lv<2>> traceState;

    /*Functions*/
    /////////////////////////////////////////////////////////////////////////

    void readCSV(csv::CSVReader& fileStream, bool fullMemory = true)
    {
        uint64_t i = 0;
        std::string defaultData(D_WIDTH, 'X'); // Default value for uninitialized memory

        data_t val;
        for (csv::CSVRow& row : fileStream)
        {
            std::string addr_str(row["address"].get_sv());

            if (addr_str[0] == '/') // avoid the comments
                continue;

            uint64_t addr = sc_cast::string_cast<uint64_t>(addr_str, "address", 16);

            if (addr >= this->memory->size())
            {
                SC_REPORT_WARNING("Memory", "Address out of bounds in CSV");
                continue; // Skip this entry
            }

            std::string data_str(row["data"].get_sv());

            if (data_str.empty())
            {
                SC_REPORT_WARNING("Memory", "Data field is empty in CSV!!!! Filling with default value X");
                val = data_t(defaultData.c_str());
            }

            else
                val = sc_cast::string_cast<data_t>(data_str, "data", 2);

            regFile[addr] = val;

            i++;
        }
        cout << "read data Done" << endl;
        if ((i != this->memory->size()) && fullMemory)
        {
            std::string msg = "CSV file does not match memory capacity. Expected: " + std::to_string(this->memory->size()) + ", Found: " + std::to_string(i);
            SC_REPORT_WARNING("Memory", msg.c_str());
            for (size_t j = i; j < this->memory->size(); j++)
            {
                val = data_t(defaultData.c_str()); // Initialize remaining memory to zero
                regFile[j] = val;
            }
        }
    }

    void writeCSV(std::ofstream& outFile)
    {
        outFile << "address,data\n";
        for (uint64_t i = 0; i < regFile.size(); ++i)
        {
            stringstream hexAddress;
            hexAddress << std::hex << i; // << std::hex sets hex format

            std::string dataStr = regFile[i].to_string();
            if (dataStr.find('X') != std::string::npos || dataStr.find('x') != std::string::npos)
                dataStr = std::string(D_WIDTH, 'X');

            outFile << "0X" << hexAddress.str() << "," << dataStr << "\n";
        }
    }

    void checkFile() {

        if (_memPath.empty())
            SC_REPORT_FATAL("Memory", "File path cannot be empty");

        // Check if file exists
        std::fstream iFile(_memPath, std::ios::in);
        uint64_t memLastSizeUsed = 0;

        if (!iFile.is_open())
            SC_REPORT_FATAL("Memory", "Failed to open memory input file");

        std::string line;

        // Skip the header line
        std::getline(iFile, line);

        // Count remaining data lines
        while (std::getline(iFile, line))
            if (!line.empty() && line[0] != '/') // ignore comments and whitespace lines 
                ++memLastSizeUsed;

        iFile.close();

        cout << "Memory last size used: " << memLastSizeUsed << endl;

        // Resize memory
        regFile.resize(memLastSizeUsed);
    }

    void checkdumpFile() {
        if (!_dumpPath.empty())
            dumpFile.open(_dumpPath, std::ios::out | std::ios::app);
        else
            SC_REPORT_WARNING("Memory", "Dump file path is empty");

        if (!_dumpTimes.empty())
        {
            sort(_dumpTimes.begin(), _dumpTimes.end());
            SC_THREAD(dump_clk);
        }
    }

    /////////////////////////////////////////////////////////////////////////


    // when you read from Memory one Data
    void evalRead();
    // when you write on Memory one Data
    void evalWrite();

    // when you save all Memory n dumpFile
    void dump_clk();
    // void dump_time();

    // issue ready signal for handShaking
    void evalReady();


public:

    SC_HAS_PROCESS(Memory);
    Memory(sc_module_name name, sc_trace_file* tf, sc_address_space* space, uint64_t startAddress, int memorySize, string memPath, bool is_max, string dumpPath = "", vector<uint64_t> dumpTimes = {})
        :sc_slave_module<A_WIDTH, D_WIDTH>(name, tf, space, startAddress, memorySize),
        _memPath(memPath),
        _dumpPath(dumpPath),
        _dumpTimes(std::move(dumpTimes))
    {
        checkFile();

        csv::CSVReader csvFile(_memPath.c_str());
        readCSV(csvFile, is_max);

        checkdumpFile();

        std::string prefix = std::string(name);
        sc_trace(tf, traceState, (prefix + "/traceState").c_str());

        // synchronous read
        SC_METHOD(evalRead);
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
        memoryFile.open(_memPath, std::ios::out);
        if (memoryFile.is_open())
            writeCSV(memoryFile);
        else
            SC_REPORT_FATAL("Memory", "Failed to open memory output file");

        memoryFile.close();

        if (dumpFile.is_open())
            dumpFile.close();

    }
};

template <int A_WIDTH, int D_WIDTH>
void Memory<A_WIDTH, D_WIDTH>::evalRead()
{

    while (true)
    {
        do { wait(this->clk.posedge_event()); } while ((this->chipSelect.read() != SC_LOGIC_1) && (this->read.read() == SC_LOGIC_1));

        uint64_t addr = this->address.read().to_uint64();

        if (this->memory->is_cover(addr))
        {
            SC_REPORT_ERROR("Memory", "Read address out of bounds");
            this->out = (std::string(D_WIDTH, 'X')).c_str();
        }
        else
            this->out = regFile[addr];

        wait(this->clk.posedge_event()); // avoid tight loop busy wait

    }
}

template <int A_WIDTH, int D_WIDTH>
void Memory<A_WIDTH, D_WIDTH>::evalWrite()
{
    while (true)
    {
        do { wait(this->clk.posedge_event()); } while ((this->chipSelect.read() != SC_LOGIC_1) && (this->write.read() == SC_LOGIC_1));

        uint64_t addr = this->address.read().to_uint64();

        if (this->memory->is_cover(addr))
            SC_REPORT_WARNING("Memory", "Write address invalid! Do nothing...");

        else
            regFile[addr] = this->input.read();

        wait(this->clk.posedge_event()); // avoid tight loop busy wait
    }
}

template <int A_WIDTH, int D_WIDTH>
void Memory<A_WIDTH, D_WIDTH>::evalReady()
{
    this->ready = SC_LOGIC_0;

    while (true)
    {
        this->ready = SC_LOGIC_0;
        traceState = static_cast<int>(State::IDLE);

        do { wait(this->clk.posedge_event()); } while (this->chipSelect.read() != SC_LOGIC_1);

        bool is_load = (this->read.read() == SC_LOGIC_1);
        bool is_store = (this->write.read() == SC_LOGIC_1);

        if (is_load && is_store)
            SC_REPORT_FATAL("Memory", "Conflict: both read and write signals are asserted simultaneously.");

        if (is_load)
            traceState = static_cast<int>(State::READ);

        else if (is_store)
            traceState = static_cast<int>(State::WRITE);

        this->ready = SC_LOGIC_1;

        wait(this->clk.posedge_event()); // wait for sensitivity signals (address, chipSelect, read, write)

    }

}

template <int A_WIDTH, int D_WIDTH>
void Memory<A_WIDTH, D_WIDTH>::dump_clk()
{
    int last_t = 0;
    for (uint64_t t : _dumpTimes)
    {
        int wait_cycles = t - last_t;
        for (int i = 0; i < wait_cycles; ++i)
            wait(this->clk->posedge_event());

        dumpFile << "Dump at " << sc_time_stamp().to_string() << " seconds (" << t << "clk):\n";
        writeCSV(dumpFile);
        dumpFile << "\n";

        last_t = t;

        wait(SC_ZERO_TIME);
    }
}

// template <int A_WIDTH, int D_WIDTH>
// void Memory<A_WIDTH, D_WIDTH>::dump_time()
// {
//     for (int t : _dumpTimes)
//     {
//         sc_time target = sc_time(t, SC_NS);

//         sc_time now = sc_time_stamp();
//         sc_time wait_time = target - now;
//         if (wait_time > SC_ZERO_TIME)
//             wait(wait_time);

//         dumpFile << "Dump at " << sc_time_stamp().to_string() << " seconds:\n";
//         writeCSV(dumpFile, memory);
//         dumpFile << "\n";

//         wait(SC_ZERO_TIME);
//     }
// }

#endif // MEMORY_HPP