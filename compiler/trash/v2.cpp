
#include <cmath>
#include <vector>
#include <cstring>

// Global flags for interrupt handling
volatile int dma_done = 0;
volatile int mma_done = 0;

// DMA/MMA completion interrupt handler
__attribute__((interrupt("machine")))
void hardware_completion_handler(void) {
    // Check which hardware completed
    volatile int* dma_status = (volatile int*)0x0010;  // DMA status register
    volatile int* mma_status = (volatile int*)0x0020;  // MMA status register
    
    if (*dma_status) {
        dma_done = 1;
        *dma_status = 0;  // Clear DMA status
    }
    
    if (*mma_status) {
        mma_done = 1;
        *mma_status = 0;  // Clear MMA status
    }
}

// global sharedBus addressMapping
#define DMA_MODE                    (*(volatile int*)(0x0000))  // Mode = 1 : start
                                                                // Mode = 2 : read from Memory & send to modules 
                                                                // Mode = 4 : read from module & store in Memory

#define DMA_BLOCK_SIZE              (*(volatile int*)(0x0001))  // this Address filled by a number: How many Words should transfer from Memory to DMA or inverse
#define DMA_SRC                     (*(volatile int*)(0x0002))  // this Address filled by another address which is belong to Memory
#define DMA_DST                     (*(volatile int*)(0x0003))  // this Address filled by another address based on DMA exclusive sharedBus addressMapping

#define MMA_A_WIDTH                 (*(volatile int*)(0x0004))
#define MMA_A_LENGTH                (*(volatile int*)(0x0005))
#define MMA_B_WIDTH                 (*(volatile int*)(0x0006))
#define MMA_B_LENGTH                (*(volatile int*)(0x0007))

#define MMA_INPUT_ADDR      0x0000                              // in memory Matrix A (first layer input) indics are stored in a local registerFile in address 0x0024
                                                                // and the weights are stored in 0xF000 Back to back for each layer
                                                                // in DMA exclusive sharedBus result Matrix indics are stored in a local registerFile after the input matrixes A & B
                                                                // in fact this is a data which stored in DMA_SRC and DMA_DST to use it in DMA exclusive sharedBus 

#define MEMORY_START_ADDR   0x0008                              // we store all weights in first of memory with this method:
                                                                // weights_addr:
                                                                // | w00 w01 w02 ... w0N | w10 w11 w12 ... | ...
                                                                //           ⬇               ⬇
                                                                //      perceptron 0     perceptron 1     ...

// ReLU activation function (in-place)
template<typename T>
void ReLU(int outputAddr) {
    volatile T* ptr = (volatile T*)(outputAddr);
    T val = *ptr;
    *ptr = (val > 0) ? val : 0;
}

template<typename T>
void sigmoid(int outputAddr) {
    volatile T* ptr = (volatile T*)(outputAddr);
    T val = *ptr;
    *ptr = static_cast<T>(1) / (static_cast<T>(1) + std::exp(-val));
}

template<typename T>
void Tanh(int outputAddr) {
    volatile T* ptr = (volatile T*)(outputAddr);
    T val = *ptr;
    *ptr = std::tanh(val);
}

template<typename T>
void leakyReLU(int outputAddr, T alpha = static_cast<T>(0.01)) {
    volatile T* ptr = (volatile T*)(outputAddr);
    T val = *ptr;
    *ptr = (val > 0) ? val : alpha * val;
}

template<typename T>
void linear(int outputAddr) { /*identity function*/ }

void DMA_config(int src, int dst, int blockSize) {
    DMA_BLOCK_SIZE = blockSize;
    DMA_SRC = src;
    DMA_DST = dst;
    DMA_MODE = 1;
}

void DMA_runTransfer() { 
    dma_done = 0;  // Reset flag
    DMA_MODE = 2; 
}

void waitForDMA() {
    while (!dma_done) {
        // Wait for DMA completion interrupt
    }
}

void waitForMMA() {
    while (!mma_done) {
        // Wait for MMA completion interrupt
    }
    mma_done = 0;  // Reset flag
}

void MMA_config(int Aw, int Al, int Bw, int Bl) {
    MMA_A_WIDTH = Aw;
    MMA_A_LENGTH = Al;
    MMA_B_WIDTH = Bw;
    MMA_B_LENGTH = Bl;
}

// Layer definition
template <typename T>
struct Layer {
    int inputSize;              // Number of inputs (including bias)
    int neuronCount;            // Number of neurons in this layer
    const char* activationFunc = "";   // activation function name

    void activate(int outputAddr)
    {
        if (!std::strcmp(activationFunc, "ReLU"))
            ReLU<T>(outputAddr);
        if (!std::strcmp(activationFunc, "sigmoid"))
            sigmoid<T>(outputAddr);
        if (!std::strcmp(activationFunc, "Tanh") || !std::strcmp(activationFunc, "tanh"))
            Tanh<T>(outputAddr);
        if (!std::strcmp(activationFunc, "leakyReLU"))
            leakyReLU<T>(outputAddr);
        if (!std::strcmp(activationFunc, "") || !std::strcmp(activationFunc, "linear"))
            linear<T>(outputAddr);
    }
};

template<typename T, int NumLayers>
struct mlp {
    Layer<T> layers[NumLayers];
    int networkInputSize;        // Size of network input (without bias)
    int inputBufferAddr;         // Address where input data is stored
    int weightsStartAddr;        // Starting address of weight data

    void setStoreAddr() {
        inputBufferAddr = weightsStartAddr;
        for (int i = 0; i < NumLayers; i++) {
            inputBufferAddr += ((layers[i].inputSize + 1) * layers[i].neuronCount);
        }
    }

    void loadInput(const std::vector<T>& inputData) {
        // Set bias element first
        *(volatile T*)(inputBufferAddr) = static_cast<T>(1);
        // Set actual input data
        for (int i = 0; i < networkInputSize; i++) {
            *(volatile T*)(inputBufferAddr + i + 1) = inputData[i];
        }
    }

    void run() {
        int currentInputAddr = inputBufferAddr;
        int currentWeightAddr = weightsStartAddr;
        int currentOutputAddr = inputBufferAddr + networkInputSize + 1; // Skip input + bias

        int mmaInputAddr = 0;
        int mmaWeightAddr = 0;
        int mmaOutputAddr = 0;
        int inputVectorSize = 0;
        int neuronCount = 0;

        for (int layerIdx = 0; layerIdx < NumLayers; layerIdx++) {
            Layer<T>& currentLayer = layers[layerIdx];

            // Set bias element for current layer output (except for last layer)
            if (layerIdx < NumLayers - 1) {
                *(volatile T*)(currentOutputAddr) = static_cast<T>(1);
                currentOutputAddr = currentOutputAddr + 1; // Move past bias
            }

            mmaInputAddr = MMA_INPUT_ADDR;
            inputVectorSize = currentLayer.inputSize + 1; // Include bias
            neuronCount = currentLayer.neuronCount;
            mmaWeightAddr = mmaInputAddr + inputVectorSize;
            mmaOutputAddr = mmaWeightAddr + inputVectorSize;

            // Configure MMA for dot product computation
            MMA_config(
                1,                      // Matrix A: 1 row (input vector)
                inputVectorSize,        // Matrix A: vector length
                inputVectorSize,        // Matrix B: vector length  
                1                       // Matrix B: 1 column (weight vector)
            );

            // Process each neuron in current layer
            for (int neuronIdx = 0; neuronIdx < neuronCount; neuronIdx++) {
                // Transfer input vector to MMA
                DMA_config(currentInputAddr, mmaInputAddr, inputVectorSize);
                DMA_runTransfer();
                waitForDMA();

                // Transfer weight vector to MMA
                DMA_config(currentWeightAddr, mmaWeightAddr, inputVectorSize);
                DMA_runTransfer();
                waitForDMA();

                // Wait for MMA dot product computation
                mma_done = 0;  // Reset MMA flag
                waitForMMA();

                // Transfer result back to memory
                DMA_config(mmaOutputAddr, currentOutputAddr, 1);
                DMA_runTransfer();
                waitForDMA();

                // Apply activation function
                currentLayer.activate(currentOutputAddr);

                // Move to next neuron's weights and output position
                currentWeightAddr = currentWeightAddr + inputVectorSize;
                currentOutputAddr = currentOutputAddr + 1;
            }

            // Move input pointer to current layer's output (for next layer)
            currentInputAddr = currentInputAddr + inputVectorSize;
        }
    }
};

int main() {
    // Setup interrupt handling
    asm volatile("csrs mstatus, %0" : : "r"(0x8));  // Enable interrupts
    asm volatile("csrs mie, %0" : : "r"(0x800));     // Enable external interrupts
    
    // Set interrupt handler
    uintptr_t mtvec_value = (uintptr_t)&hardware_completion_handler;
    asm volatile("csrw mtvec, %0" : : "r"(mtvec_value));

    mlp<float, 2> neuralNetwork = {
        .layers = {
            Layer<float>{.inputSize = 3, .neuronCount = 5, .activationFunc = "ReLU"},
            Layer<float>{.inputSize = 5, .neuronCount = 4, .activationFunc = "Tanh"}
        },
        .networkInputSize = 3,
        .weightsStartAddr = MEMORY_START_ADDR
    };
    
    neuralNetwork.setStoreAddr();

    std::vector<float> inputData = { 4, 5, 6 };

    neuralNetwork.loadInput(inputData);
    neuralNetwork.run();

    return 0;
}