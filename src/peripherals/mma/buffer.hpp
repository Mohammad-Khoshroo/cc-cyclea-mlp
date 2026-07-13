#ifndef MMA_BUFFER_HPP
#define MMA_BUFFER_HPP

#include <systemc.h>
#include <memory>
#include <string>
#include <cstdint>

#include "include/bus-interface/slave/slave_module.hpp"
#include "include/matrix-2D/matrix.hpp"
#include "sync.hpp"
#include "libs/cc-vrapi/cc_vrapi.hpp"

using namespace sc_dt;
using namespace ccvr::cast;
using namespace ccvr::report;

template<int, int> class MMA;

template<int A_WIDTH, int D_WIDTH>
class MMA_bufferUnit : public sc_slave_module<A_WIDTH, D_WIDTH> {

    using addr_t = sc_lv<A_WIDTH>;
    using data_t = sc_lv<D_WIDTH>;

private:

    void loadMatrix(Matrix<float>& M, uint64_t startAddr);
    void evalLoad();
    void evalStore();

protected:

    MMA_sync& sync_;

    // Registers of A, B, C
    // matrixC: A * B
    // matrixC: A_width * B_length
    std::unique_ptr<Matrix<float>> A;
    std::unique_ptr<Matrix<float>> B;
    std::unique_ptr<Matrix<float>> C;


    sc_in<data_t> _A_width;
    sc_in<data_t> _A_length;
    sc_in<data_t> _B_width;
    sc_in<data_t> _B_length;

    template<int, int> friend class MMA;

public:

    SC_HAS_PROCESS(MMA_bufferUnit);
    MMA_bufferUnit(
        sc_module_name name, 
        TraceManager* tf,
        sc_address_space* space,
        uint64_t startAddress,
        uint64_t memorySize,
        MMA_sync& sync
        ) :
        sc_slave_module<A_WIDTH, D_WIDTH>(name, tf, space, startAddress, memorySize),
        sync_(sync)
    {
        A = std::make_unique<Matrix<float>>("A");
        B = std::make_unique<Matrix<float>>("B");
        C = std::make_unique<Matrix<float>>("C");

        if (tf) {
            const std::string prefix = std::string(name);
            tf->trace(_A_width, prefix + "/_A_width");
            tf->trace(_A_length, prefix + "/_A_length");
            tf->trace(_B_width, prefix + "/_B_width");
            tf->trace(_B_length, prefix + "/_B_length");
        }

        SC_THREAD(evalLoad);
        this->sensitive << this->clk.pos();
        SC_THREAD(evalStore);
        this->sensitive << this->clk.pos();

    }
    ~MMA_bufferUnit() = default;
};


#include "buffer.inl"

#endif //MMA_BUFFER_HPP
