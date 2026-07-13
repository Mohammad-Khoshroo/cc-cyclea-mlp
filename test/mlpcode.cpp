#include <cmath>
#include <cstring>
#include <cstdint>

// -------- Interrupt flags (set by ISR) --------
volatile int dma_done = 0;
volatile int mma_done = 0;

// -------- Machine-mode trap handler (no status regs needed) --------
__attribute__((interrupt("machine")))
void machine_trap_handler(void) {
    uintptr_t mcause;
    asm volatile("csrr %0, mcause" : "=r"(mcause));

    // Top bit = 1 → it's an interrupt (not an exception)
    const uintptr_t is_interrupt = mcause >> (sizeof(uintptr_t) * 8 - 1);
    const uintptr_t cause_code = mcause & ((uintptr_t)~0 >> 1); // low bits

    if (is_interrupt) {
        switch (cause_code) {
        case 11: // Machine External Interrupt (MEI) → DMA (assumption)
            dma_done = 1;
            break;
        case 3:  // Machine Software Interrupt (MSI) → MMA (assumption)
            mma_done = 1;
            break;
        default:
            // ignore other interrupt sources
            break;
        }
    }
}


// -------- Memory-mapped control (byte-addressed based on AFTAB Environment Memory Map) --------
#define DMA_MODE        (*(volatile int*)(0x1A110000))  // 1:start, 2:mem->mods, 4:mods->mem
#define DMA_BLOCK_SIZE  (*(volatile int*)(0x1A110004))  // words to transfer
#define DMA_SRC         (*(volatile int*)(0x1A110008))  // word address in memory
#define DMA_DST         (*(volatile int*)(0x1A11000C))  // word address in module space

#define MMA_A_WIDTH     (*(volatile int*)(0x1A110010))
#define MMA_A_LENGTH    (*(volatile int*)(0x1A110014))
#define MMA_B_WIDTH     (*(volatile int*)(0x1A110018))
#define MMA_B_LENGTH    (*(volatile int*)(0x1A11001C))

#define DATA_MEMORY_START_ADDR 0x00001000 

#define MMA_INPUT_ADDR  0x0000

// -------- Activations (in-place) --------
template<typename T>
void ReLU(int outputAddr) {
    volatile T* p = (volatile T*)(outputAddr);
    T v = *p;
    *p = (v > 0) ? v : 0;
}
template<typename T>
void sigmoid(int outputAddr) {
    volatile T* p = (volatile T*)(outputAddr);
    T v = *p;
    *p = static_cast<T>(1) / (static_cast<T>(1) + std::exp(-v));
}
template<typename T>
void Tanh(int outputAddr) {
    volatile T* p = (volatile T*)(outputAddr);
    T v = *p;
    *p = std::tanh(v);
}
template<typename T>
void leakyReLU(int outputAddr, T a = static_cast<T>(0.01)) {
    volatile T* p = (volatile T*)(outputAddr);
    T v = *p;
    *p = (v > 0) ? v : a * v;
}
template<typename T>
void linear(int outputAddr) {
    volatile T* p = (volatile T*)(outputAddr);
    T v = *p;
    *p = v;
}

// -------- DMA / MMA control --------
void DMA_config(int src, int dst, int blockWords) {

    DMA_BLOCK_SIZE = blockWords;
    DMA_SRC = src;
    DMA_DST = dst;
    DMA_MODE = 1;

}
void DMA_runTransfer() {
    dma_done = 0;
    DMA_MODE = 2;
}

static inline void waitForDMA() {
    while (!dma_done) { /* spin; ISR will set dma_done */ }
}

static inline void waitForMMA() {
    while (!mma_done) { /* spin; ISR will set mma_done */ }
    mma_done = 0;
}
void MMA_config(int Aw, int Al, int Bw, int Bl) {
    MMA_A_WIDTH = Aw;
    MMA_A_LENGTH = Al;
    MMA_B_WIDTH = Bw;
    MMA_B_LENGTH = Bl;
}

// -------- Layer / MLP --------
template <typename T>
struct Layer {
    int inputSize;                 // includes bias
    int neuronCount;
    const char* activationFunc = "";

    void activate(int outputAddr) {
        if (!std::strcmp(activationFunc, "ReLU"))        ReLU<T>(outputAddr);
        if (!std::strcmp(activationFunc, "sigmoid"))     sigmoid<T>(outputAddr);
        if (!std::strcmp(activationFunc, "Tanh")
            || !std::strcmp(activationFunc, "tanh"))        Tanh<T>(outputAddr);
        if (!std::strcmp(activationFunc, "leakyReLU"))   leakyReLU<T>(outputAddr);
        if (!std::strcmp(activationFunc, "")
            || !std::strcmp(activationFunc, "linear"))      linear<T>(outputAddr);
    }
};

template<typename T, int NumLayers>
struct mlp {
    Layer<T> layers[NumLayers];
    int networkInputSize;     // without bias
    int inputBufferAddr;      // word address
    int weightsStartAddr;     // word address

    void setStoreAddr() {
        inputBufferAddr = weightsStartAddr;
        for (int i = 0; i < NumLayers; i++)
            inputBufferAddr += (((layers[i].inputSize + 1) * layers[i].neuronCount) * 4);
    }

    void loadInput(T* in) {
        *(volatile T*)(inputBufferAddr) = static_cast<T>(1); // bias
        for (int i = 0; i < networkInputSize; i++)
            *(volatile T*)(inputBufferAddr + (1 + i) * 4) = in[i];
    }

    void run() {
        int inAddr = inputBufferAddr;
        int wAddr = weightsStartAddr;
        int outAddr = inputBufferAddr + (networkInputSize + 1) * 4; // after input+bias

        for (int L = 0; L < NumLayers; L++) {
            Layer<T>& ly = layers[L];

            // place next-layer bias seed (except last layer)
            if (L < NumLayers - 1) {
                *(volatile T*)(outAddr) = static_cast<T>(1);
                outAddr += 4;
            }

            const int vecLen = ly.inputSize + 1;      // include bias (1)
            const int nNeurons = ly.neuronCount;

            const int mmaIn = MMA_INPUT_ADDR;
            const int mmaW = mmaIn + vecLen;
            const int mmaOut = mmaW + vecLen;

            MMA_config(1, vecLen, vecLen, 1);

            for (int n = 0; n < nNeurons; n++) {
                // A: input vector
                DMA_config(inAddr, mmaIn, vecLen);
                DMA_runTransfer();
                waitForDMA();

                // B: weight vector
                DMA_config(wAddr, mmaW, vecLen);
                DMA_runTransfer();
                waitForDMA();

                // MMA finishes and asserts its own IRQ (MSI in this setup)
                waitForMMA();

                // move result back
                DMA_config(mmaOut, outAddr, 1);
                DMA_runTransfer();
                waitForDMA();

                // activation
                ly.activate(outAddr);

                // next neuron
                wAddr += vecLen * 4;
                outAddr += 4;
            }

            // next layer input = this layer output (which already has bias at its head)
            inAddr += vecLen * 4;
        }
    }
};

int main() {


    // --- Enable interrupts ---
    // Global MIE
    asm volatile("csrs mstatus, %0" : : "r"(0x8));
    // Enable MEIE (bit 11) for DMA and MSIE (bit 3) for MMA
    asm volatile("csrs mie, %0" : : "r"((1 << 11) | (1 << 3)));

    // Set trap vector to our machine handler (direct mode is fine here)
    uintptr_t mtvec_value = (uintptr_t)&machine_trap_handler;
    asm volatile("csrw mtvec, %0" : : "r"(mtvec_value));



    // --- Example network ---
    mlp<float, 2> net = {
        .layers = {
            Layer<float>{.inputSize = 3, .neuronCount = 5, .activationFunc = "ReLU"},
            Layer<float>{.inputSize = 5, .neuronCount = 4, .activationFunc = "Tanh"},
        },
        .networkInputSize = 3,
        .weightsStartAddr = DATA_MEMORY_START_ADDR
    };

    net.setStoreAddr();

    float input[3] = { 4, 5, 6 };
    net.loadInput(input);
    net.run();
    return 0;
}