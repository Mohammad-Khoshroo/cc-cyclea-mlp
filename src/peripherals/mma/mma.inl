#ifndef MMA_INL
#define MMA_INL

#include "mma.hpp"

template <int A_WIDTH, int D_WIDTH>
void MMA<A_WIDTH, D_WIDTH>::evalResult()
{
    while (true)
    {
        interrupt = SC_LOGIC_0;
        sync_.result_done = false;

        wait(sync_.load_done_ev);

        multiplyMatrices();

        sync_.result_done = true;
        sync_.result_done_ev.notify();

        buffer->C->print();

        interrupt = SC_LOGIC_1;
        for (int i = 0; i < 2000; ++i) {
            wait(clk.posedge_event());
        }
    }
}

template <int A_WIDTH, int D_WIDTH>
inline void MMA<A_WIDTH, D_WIDTH>::multiplyMatrices()
{
    const auto [A_width, A_length] = buffer->A->shape();
    const auto [B_width, B_length] = buffer->B->shape();
    const auto [C_width, C_length] = buffer->C->shape();

    const std::vector<float> A_vec = buffer->A->data();
    const std::vector<float> B_T_vec = buffer->B->transpose().data();

    std::vector<float> C_vec(C_width * C_length);

    const size_t commonDim = static_cast<size_t>(A_length);

    for (size_t row = 0; row < static_cast<size_t>(A_width); row++) {
        for (size_t column = 0; column < static_cast<size_t>(B_length); column++) {
            float result = 0;
            for (size_t index = 0; index < commonDim; index++) {
                result += A_vec[row * commonDim + index] *
                    B_T_vec[column * commonDim + index];
                wait(clk.posedge_event()); // Assume this operation consume one clk cycle
            }
            C_vec[row * static_cast<size_t>(B_length) + column] = result;
        }
    }

    buffer->C->setIndices(C_vec.data());
}

#endif // MMA_INL