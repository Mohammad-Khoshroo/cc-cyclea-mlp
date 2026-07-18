#ifndef MMA_BUFFER_INL
#define MMA_BUFFER_INL

#include "buffer.hpp"

template<int A_WIDTH, int D_WIDTH>
inline void MMA_bufferUnit<A_WIDTH, D_WIDTH>::loadMatrix(Matrix<float>& M, uint64_t startAddr)
{
    const auto [width, length] = M.shape();

    const uint64_t endAddress = startAddr + static_cast<uint64_t>(width * length);
    std::vector<float> tempIndices(static_cast<size_t>(width * length));

    for (size_t row = 0; row < static_cast<size_t>(width); row++) {
        for (size_t column = 0; column < static_cast<size_t>(length); column++) {

            this->ready = SC_LOGIC_0;
            this->out = 0;

            do { wait(this->clk.posedge_event()); }
            while ((this->chipSelect.read() != SC_LOGIC_1) ||
            (this->write.read()      != SC_LOGIC_1));

            const uint64_t localAddr = this->address.read().to_uint64();

            if ((localAddr < startAddr) || (localAddr >= endAddress)) {
                SC_REPORT_FATAL("MMA-buffer",
                    std::format("invalid address 0x{:x} in load Matrix "
                                "(expected [0x{:x}, 0x{:x}))",
                                localAddr, startAddr, endAddress).c_str());
                return;
            }

            const uint64_t MatrixLocalAddr = localAddr - startAddr;
            const uint64_t expected = static_cast<uint64_t>(row * static_cast<size_t>(length) + column);

            if (MatrixLocalAddr == expected) {
                tempIndices[MatrixLocalAddr] = sc_cast<float>(this->input.read());
                this->ready = SC_LOGIC_1;

                wait();

                SC_REPORT_INFO("MMA-buffer",
                    std::format("Data in Row {} column {} collected", row, column).c_str());
            }
            else {
                SC_REPORT_FATAL("MMA-buffer",
                    std::format("address mismatch in load Matrix: "
                                "got {}, expected {}", MatrixLocalAddr, expected).c_str());
                return;
            }
        }
    }

    M.setIndices(tempIndices.data());
}

template<int A_WIDTH, int D_WIDTH>
void MMA_bufferUnit<A_WIDTH, D_WIDTH>::evalLoad()
{
    while (true)
    {
        sync_.load_done = false;
        wait(sync_.config_done_ev);

        wait(this->clk.posedge_event());
        
        A->setShape(_A_width.read().to_int(),  _A_length.read().to_int());
        B->setShape(_B_width.read().to_int(),  _B_length.read().to_int());
        C->setShape(_A_width.read().to_int(),  _B_length.read().to_int());

        const auto [Aw, Al] = A->shape();
        const auto [Bw, Bl] = B->shape();
        const auto [Cw, Cl] = C->shape();

        SC_REPORT_INFO("MMA-buffer",
            std::format("A={}x{}, B={}x{}, C={}x{}", Aw, Al, Bw, Bl, Cw, Cl).c_str());

        this->ready = SC_LOGIC_0;
        this->out = 0;
        loadMatrix(*A, 0);
        A->print();

        this->ready = SC_LOGIC_0;
        this->out = 0;
        const uint64_t B_startAddr = static_cast<uint64_t>(Aw * Al);
        loadMatrix(*B, B_startAddr);
        B->print();

        this->ready = SC_LOGIC_0;
        this->out = 0;

        sync_.load_done = true;
        sync_.load_done_ev.notify();

        SC_REPORT_INFO("MMA-buffer", "load buffer is done!");

        wait();
    }
}

template<int A_WIDTH, int D_WIDTH>
void MMA_bufferUnit<A_WIDTH, D_WIDTH>::evalStore()
{
    while (true)
    {
        sync_.store_done = false;
        wait(sync_.result_done_ev);

        const auto [A_width,  A_length] = A->shape();
        const auto [B_width,  B_length] = B->shape();
        const auto [C_width,  C_length] = C->shape();
        const std::vector<float> C_vec = C->data();

        const uint64_t startAddr  = static_cast<uint64_t>(A_width * A_length) +
                                    static_cast<uint64_t>(B_width * B_length);
        const uint64_t endAddress = startAddr + static_cast<uint64_t>(C_width * C_length);

        for (size_t row = 0; row < static_cast<size_t>(C_width); row++) {
            for (size_t column = 0; column < static_cast<size_t>(C_length); column++) {

                this->ready = SC_LOGIC_0;
                this->out = 0;

                do { wait(); }
                while ((this->chipSelect.read() != SC_LOGIC_1) ||
                       (this->read.read()      != SC_LOGIC_1));

                const uint64_t localAddr = this->address.read().to_uint64();

                if ((localAddr < startAddr) || (localAddr >= endAddress)) {
                    SC_REPORT_FATAL("MMA-buffer",
                        std::format("invalid address 0x{:x} in store result "
                                    "(expected [0x{:x}, 0x{:x}))",
                                    localAddr, startAddr, endAddress).c_str());
                    return;
                }

                const uint64_t MatrixLocalAddr = localAddr - startAddr;
                const uint64_t expected = static_cast<uint64_t>(row * static_cast<size_t>(C_length) + column);

                if (MatrixLocalAddr == expected) {
                    this->out = sc_cast<data_t>(C_vec[row * static_cast<size_t>(C_length) + column]);
                    this->ready = SC_LOGIC_1;

                    wait();

                    SC_REPORT_INFO("MMA-buffer",
                        std::format("Data {} in Row {} column {} stored",
                                    C_vec[row * static_cast<size_t>(C_length) + column],
                                    row, column).c_str());
                }
                else {
                    SC_REPORT_FATAL("MMA-buffer",
                        std::format("address mismatch in store: got {}, expected {}",
                                    MatrixLocalAddr, expected).c_str());
                    return;
                }

                this->ready = SC_LOGIC_0;
                this->out = 0;
            }
        }

        sync_.store_done = true;
        sync_.store_done_ev.notify();

        SC_REPORT_INFO("MMA-buffer", "store buffer is done!");

        wait();
    }
}

#endif // MMA_BUFFER_INL