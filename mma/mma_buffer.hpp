#ifndef MMA_BUFFER_HPP
#define MMA_BUFFER_HPP

#include "bus/slave_module.hpp"
#include "matrix.hpp"
#include "include/sc_cast/sc_cast.hpp"

template<int A_WIDTH, int D_WIDTH>
class MMA_bufferUnit : public sc_slave_module<A_WIDTH, D_WIDTH> {

    using addr_t = sc_lv<A_WIDTH>;
    using data_t = sc_lv<D_WIDTH>;

private:

    void loadMatrix(Matrix<float>* M, uint64_t startAddr)
    {
        int width = M->shape()[0];
        int length = M->shape()[1];
        uint64_t endAddress = startAddr + (width * length);
        float* tempIndices = new float[width * length];

        for (int row = 0; row < width; row++)
            for (int column = 0; column < length; column++)
            {
                this->ready = SC_LOGIC_0;
                this->out = 0;

                do { wait(this->clk.posedge_event()); } while ((this->chipSelect.read() != SC_LOGIC_1) && (this->read.read() != SC_LOGIC_1));


                uint64_t localAddr = this->address.read().to_uint64();

                if ((localAddr < startAddr) || (localAddr >= endAddress))
                {
                    std::string msg = "invalid address in load Matrix";
                    std::string ctx = "MMA-buffer";
                    SC_REPORT_FATAL(ctx.c_str(), msg.c_str());
                    return;
                }

                uint64_t MatrixLocalAddr = (localAddr - startAddr);

                if (MatrixLocalAddr == (row * length + column))
                {
                    tempIndices[MatrixLocalAddr] = sc_cast::sc_lv_cast<float>(this->input.read());
                    this->ready = SC_LOGIC_1;

                    wait(this->clk.posedge_event());
                    std::cout << "Data in Row " << row << " and column " << column << " collected" << endl;
                }
                else
                {
                    std::string msg = "address is not what we wait for in load Matrix";
                    std::string ctx = "MMA-buffer";
                    SC_REPORT_FATAL(ctx.c_str(), msg.c_str());
                    return;
                }
            }

        M->setIndices(tempIndices);
        delete[] tempIndices;
    };

    void evalLoad() {

        is_load_done = SC_LOGIC_0;

        while (true)
        {


            is_load_done = SC_LOGIC_0;

            do { wait(this->clk.posedge_event()); } while (is_config_done.read() != SC_LOGIC_1);

            if (is_config_done.read() == SC_LOGIC_1)
            {
                // Allocate Memory for Matrix Data
                // which means how many Register we need in Accelerator
                // each indices; one Register 16bit
                A->setShape(_A_width.read().to_int(), _A_length.read().to_int());
                B->setShape(_B_width.read().to_int(), _B_length.read().to_int());
                C->setShape(_A_width.read().to_int(), _B_length.read().to_int());

                std::cout << "A width sets: " << A->shape()[0] << " " << "A length sets: " << A->shape()[1] << endl;
                std::cout << "B width sets: " << B->shape()[0] << " " << "B length sets: " << B->shape()[1] << endl;
                std::cout << "C width sets: " << C->shape()[0] << " " << "C length sets: " << C->shape()[1] << endl;
            }

            this->ready = SC_LOGIC_0;
            this->out = 0;

            // Assume that First collect MatrixA data then MatrixB
            // row by row
            loadMatrix(A, 0);
            A->print();

            this->ready = SC_LOGIC_0;
            this->out = 0;

            uint64_t B_startAddr = A->shape()[0] * A->shape()[1];
            loadMatrix(B, B_startAddr);
            B->print();

            this->ready = SC_LOGIC_0;
            this->out = 0;

            is_load_done = SC_LOGIC_1;

            wait(this->clk.posedge_event());

            std::cout << "load buffer is done!" << endl;

        }
    }

    void evalStore()
    {
        is_store_done = SC_LOGIC_0;

        do { wait(this->clk.posedge_event()); } while (is_result_done.read() != SC_LOGIC_1);

        std::vector<int> A_shape = A->shape();
        std::vector<int> B_shape = B->shape();
        std::vector<int> C_shape = C->shape();
        int A_width = A_shape[0];
        int A_length = A_shape[1];
        int B_width = B_shape[0];
        int B_length = B_shape[1];
        int C_width = C_shape[0];
        int C_length = C_shape[1];
        float* C_ = C->getIndices();

        uint64_t startAddr = (A_width * A_length) + (B_width * B_length);
        uint64_t endAddress = startAddr + (C_width * C_length);

        for (int row = 0; row < C_width; row++)
            for (int column = 0; column < C_length; column++)
            {
                this->ready = SC_LOGIC_0;
                this->out = 0;

                do { wait(this->clk.posedge_event()); } while ((this->chipSelect.read() != SC_LOGIC_1) && (this->write.read() != SC_LOGIC_1));


                uint64_t localAddr = this->address.read().to_uint64();

                if ((localAddr < startAddr) || (localAddr >= endAddress))
                {
                    std::string msg = "invalid address in store result Matrix";
                    std::string ctx = "MMA-buffer";
                    SC_REPORT_FATAL(ctx.c_str(), msg.c_str());
                    return;
                }

                uint64_t MatrixLocalAddr = (localAddr - startAddr);

                if (MatrixLocalAddr == (row * C_length + column))
                {
                    this->out = sc_cast::sc_lv_cast<data_t>(C_[row * C_length + column]);
                    this->ready = SC_LOGIC_1;

                    wait(this->clk.posedge_event());

                    std::cout << "Data " << C_[row * C_length + column] << " in Row " << row << " and column " << column << " stored" << endl;
                }
                else
                {
                    std::string msg = "address is not what we wait for in load Matrix";
                    std::string ctx = "MMA-buffer";
                    SC_REPORT_FATAL(ctx.c_str(), msg.c_str());
                    return;
                }

                this->ready = SC_LOGIC_0;
                this->out = 0;

            }

        is_store_done = SC_LOGIC_1;

        wait(this->clk.posedge_event());

        is_store_done = SC_LOGIC_0;

    }

protected:

    // Registers of A
    Matrix<float>* A;

    // Registers of B
    Matrix<float>* B;

    // Registers of C
    Matrix<float>* C;
    // matrixC: A * B
    // matrixC: A_width * B_length

    sc_in<data_t> _A_width;
    sc_in<data_t> _A_length;
    sc_in<data_t> _B_width;
    sc_in<data_t> _B_length;


    sc_out<sc_logic> is_load_done;   //  it rises when buffer read a complete Matrix from DMA
    sc_out<sc_logic> is_store_done;

    sc_in<sc_logic>  is_config_done;
    sc_in<sc_logic> is_result_done;

    template<int, int> friend class MMA;

public:

    SC_HAS_PROCESS(MMA_bufferUnit);
    MMA_bufferUnit(sc_module_name name, sc_trace_file* tf, sc_address_space* space, uint64_t startAddress, int memorySize)
        : sc_slave_module<A_WIDTH, D_WIDTH>(name, tf, space, startAddress, memorySize) {

        A = new Matrix<float>("A");
        B = new Matrix<float>("B");
        C = new Matrix<float>("C");

        is_load_done = SC_LOGIC_0;
        is_store_done = SC_LOGIC_0;

        std::string prefix = std::string(name);
        sc_trace(tf, is_load_done, (prefix + "/is_load_done").c_str());
        sc_trace(tf, is_store_done, (prefix + "/is_store_done").c_str());

        SC_THREAD(evalLoad);
        this->sensitive << this->clk.pos();
        SC_THREAD(evalStore);
        this->sensitive << this->clk.pos();

    }
    ~MMA_bufferUnit()
    {
        delete A;
        delete B;
        delete C;
    }
};

#endif //MMA_BUFFER_HPP
