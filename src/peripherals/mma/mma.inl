#ifndef MMA_INL
#define MMA_INL

#include "mma.hpp"

void evalResult()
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

        wait();

    }
};

inline void multiplyMatrices()
{
    const auto [A_width, A_length] = buffer->A->shape();
    const auto [B_width, B_length] = buffer->B->shape();
    const auto [C_width, C_length] = buffer->C->shape();

    const std::vector<float> A_vec = buffer->A->data();
    const std::vector<float> B_T_vec = buffer->B->transpose().data();
    B_T.print();

    std::vector<float> C_vec(C_width * C_length);


    int commonDim = A_length;

    for (int row = 0; row < A_width; row++)
        for (int column = 0; column < B_length; column++)
        {
            float result = 0;
            for (int index = 0; index < commonDim; index++)
            {
                result += A_vec[row * commonDim + index] * B_T_vec[column * commonDim + index];
                wait(clk.posedge_event()); // Assume this operation consume one clk cycle
            }
            C_vec[row * B_length + column] = result;
        }

    buffer->C->setIndices(C_vec.data());
}


#endif // MMA_INL