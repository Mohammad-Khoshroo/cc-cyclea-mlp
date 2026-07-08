#ifndef MMA_HPP
#define MMA_HPP


#include "mma_buffer.hpp"
#include "mma_config.hpp"
#include <tuple>

template <int A_WIDTH, int D_WIDTH>
class MMA : public sc_module {


    using addr_t = sc_lv<A_WIDTH>;
    using data_t = sc_lv<D_WIDTH>;


private:

    void evalResult()
    {
        while (true)
        {
            interrupt = SC_LOGIC_0;
            is_result_done = SC_LOGIC_0;

            do { wait(clk.posedge_event()); } while (is_load_done.read() != SC_LOGIC_1);

            multiplyMatrices();

            is_result_done = SC_LOGIC_1;
            buffer->C->print();

            interrupt = SC_LOGIC_1;

            wait(clk.posedge_event());

        }
    };

    void multiplyMatrices()
    {
        std::vector<int> A_shape = buffer->A->shape();
        std::vector<int> B_shape = buffer->B->shape();
        std::vector<int> C_shape = buffer->C->shape();
        int A_width = A_shape[0];
        int A_length = A_shape[1];
        int B_width = B_shape[0];
        int B_length = B_shape[1];
        int C_width = C_shape[0];
        int C_length = C_shape[1];

        float* A_ = buffer->A->getIndices();
        float* B_ = buffer->B->getIndices();

        float* C_ = new float[C_width * C_length];

        Matrix<float>* B_T = buffer->B->transpose();
        B_T->print();
        float* B_T_ = B_T->getIndices();

        int commonDim = A_length;

        for (int row = 0; row < A_width; row++)
            for (int column = 0; column < B_length; column++)
            {
                float result = 0;
                for (int index = 0; index < commonDim; index++)
                {
                    result += A_[row * commonDim + index] * B_T_[column * commonDim + index];
                    wait(clk.posedge_event()); // Assume this operation consume one clk cycle
                }
                C_[row * B_length + column] = result;
            }

        buffer->C->setIndices(C_);
        delete[] C_;
    }


    sc_signal<sc_logic> is_load_done;   //  it rises when buffer read a complete Matrix from DMA
    sc_signal<sc_logic> is_store_done;

    sc_signal<sc_logic>  is_config_done;

    sc_signal<sc_logic> is_result_done;

    sc_signal<data_t> _A_width;
    sc_signal<data_t> _A_length;
    sc_signal<data_t> _B_width;
    sc_signal<data_t> _B_length;

public:

    MMA_configUnit<A_WIDTH, D_WIDTH>* config;
    MMA_bufferUnit<A_WIDTH, D_WIDTH>* buffer;

    sc_in<bool> clk;
    sc_out<sc_logic> interrupt;


    SC_HAS_PROCESS(MMA);
    MMA(sc_module_name name,
        sc_trace_file* tf,
        const std::map<std::string, std::tuple<sc_address_space*, uint64_t, uint64_t>>& addrMaps)
        : sc_module(name)
    {

        is_result_done = SC_LOGIC_0;

        std::string prefix = std::string(name);
        sc_trace(tf, is_result_done, (prefix + "/is_result_done").c_str());

        if (auto it = addrMaps.find("config"); it != addrMaps.end())
        {
            config = new MMA_configUnit<A_WIDTH, D_WIDTH>(
                (prefix + "_config").c_str(),
                tf,
                std::get<0>(it->second), // sc_address_space*
                std::get<1>(it->second), // startAddress
                std::get<2>(it->second)  // memorySize
            );

            config->is_config_done(this->is_config_done);
            config->is_load_done(this->is_load_done);
            config->is_store_done(this->is_store_done);
            config->is_result_done(this->is_result_done);

            config->_A_width(this->_A_width);
            config->_A_length(this->_A_length);
            config->_B_width(this->_B_width);
            config->_B_length(this->_B_length);

            config->clk(this->clk);

        }
        else
            SC_REPORT_FATAL("MMA", "Missing address map for 'config'");


        if (auto it = addrMaps.find("buffer"); it != addrMaps.end())
        {
            buffer = new MMA_bufferUnit<A_WIDTH, D_WIDTH>(
                (prefix + "_buffer").c_str(),
                tf,
                std::get<0>(it->second), // sc_address_space*
                std::get<1>(it->second), // startAddress
                std::get<2>(it->second)  // memorySize
            );

            buffer->is_config_done(this->is_config_done);
            buffer->is_load_done(this->is_load_done);
            buffer->is_store_done(this->is_store_done);
            buffer->is_result_done(this->is_result_done);

            buffer->_A_width(this->_A_width);
            buffer->_A_length(this->_A_length);
            buffer->_B_width(this->_B_width);
            buffer->_B_length(this->_B_length);

            buffer->clk(this->clk);
        }
        else
            SC_REPORT_FATAL("MMA", "Missing address map for 'buffer'");

        SC_THREAD(evalResult);
        sensitive << clk.pos();
    }

};

#endif // MMA_HPP