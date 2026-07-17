#ifndef MEMORY_IO_INL
#define MEMORY_IO_INL

#include "memory.hpp"

// ============================================================================
// readCSV — load memory contents from a CSV file
//
// CSV format:
//   address,data
//   0X0,10101010...
//   0X1,11110000...
//
// Lines starting with '/' are treated as comments.
// ============================================================================

template <int A_WIDTH, int D_WIDTH>
void Memory<A_WIDTH, D_WIDTH>::readCSV(csv::CSVReader& fileStream, bool fullMemory)
{
    uint64_t i = 0;
    const std::string defaultData(D_WIDTH, 'X');

    // Track which addresses were actually touched by the CSV
    std::vector<bool> touched;
    if (fullMemory) {
        touched.assign(this->memory->size(), false);
    }

    data_t val;
    for (csv::CSVRow& row : fileStream)
    {
        const std::string addr_str(row["address"].get_sv());

        if (!addr_str.empty() && addr_str[0] == '/') {
            continue;
        }

        const uint64_t addr = string_cast<uint64_t>(addr_str, "address", 16);

        if (addr >= this->memory->size()) {
            SC_REPORT_WARNING("Memory",
                std::format("Address 0x{:x} out of bounds in CSV (size={})",
                            addr, this->memory->size()).c_str());
            continue;
        }

        const std::string data_str(row["data"].get_sv());

        if (data_str.empty()) {
            SC_REPORT_WARNING("Memory",
                "Data field is empty in CSV — filling with default X");
            val = data_t(defaultData.c_str());
        } else {
            val = sc_cast<data_t>(data_str, "data", 16);
        }

        regFile[addr] = val;
        if (fullMemory) {
            touched[addr] = true;
        }
        ++i;
    }

    SC_REPORT_INFO("Memory",
        std::format("readCSV done — {} entries loaded", i).c_str());

    if (fullMemory) {
        uint64_t unfilled = 0;
        for (uint64_t j = 0; j < this->memory->size(); ++j) {
            if (!touched[j]) {
                regFile[j] = data_t(defaultData.c_str());
                ++unfilled;
            }
        }
        if (unfilled > 0) {
            SC_REPORT_INFO("Memory",
                std::format("Filled {} uninitialized locations with default X "
                            "(memory size={})", unfilled, this->memory->size()).c_str());
        }
    }
}

// ============================================================================
// writeCSV — dump memory contents to a CSV file
// ============================================================================

template <int A_WIDTH, int D_WIDTH>
void Memory<A_WIDTH, D_WIDTH>::writeCSV(std::ofstream& outFile)
{
    outFile << "address,data\n";
    for (uint64_t i = 0; i < regFile.size(); ++i)
    {
        std::string dataStr = regFile[i].to_string();
        // Normalize any X/Z in the bit pattern to all-X (cleaner output)
        if (dataStr.find('X') != std::string::npos ||
            dataStr.find('x') != std::string::npos) {
            dataStr = std::string(D_WIDTH, 'X');
        }
        outFile << "0X" << std::hex << i << "," << dataStr << "\n" << std::dec;
    }
}

// ============================================================================
// checkFile — open the memory file, count data rows, resize regFile
// ============================================================================

template <int A_WIDTH, int D_WIDTH>
void Memory<A_WIDTH, D_WIDTH>::checkFile()
{
    if (_memPath.empty()) {
        SC_REPORT_FATAL("Memory", "File path cannot be empty");
        return;
    }

    std::ifstream iFile(_memPath);
    if (!iFile.is_open()) {
        SC_REPORT_FATAL("Memory",
            std::format("Failed to open memory input file: '{}'", _memPath).c_str());
        return;
    }

    std::string line;
    uint64_t memLastSizeUsed = 0;

    std::getline(iFile, line);  // skip header
    while (std::getline(iFile, line)) {
        if (!line.empty() && line[0] != '/') {
            ++memLastSizeUsed;
        }
    }
    iFile.close();

    SC_REPORT_INFO("Memory",
        std::format("Memory last size used: {} (capacity={})",
                    memLastSizeUsed, this->memory->size()).c_str());

    regFile.resize(this->memory->size());

    if (memLastSizeUsed > this->memory->size()) {
        SC_REPORT_WARNING("Memory",
            std::format("CSV has {} rows but memory capacity is {} — extra rows will be ignored",
                        memLastSizeUsed, this->memory->size()).c_str());
    }
}

// ============================================================================
// checkdumpFile — open the dump file and spawn the dump_clk thread
// ============================================================================

template <int A_WIDTH, int D_WIDTH>
void Memory<A_WIDTH, D_WIDTH>::checkdumpFile()
{
    if (!_dumpPath.empty()) {
        dumpFile.open(_dumpPath, std::ios::out | std::ios::app);
    } else {
        SC_REPORT_WARNING("Memory", "Dump file path is empty — dumping disabled");
        return;
    }

    if (!_dumpTimes.empty()) {
        std::sort(_dumpTimes.begin(), _dumpTimes.end());
        SC_THREAD(dump_clk);
    }
}

#endif // MEMORY_IO_INL