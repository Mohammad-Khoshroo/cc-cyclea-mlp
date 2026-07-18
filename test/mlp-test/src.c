#include <math.h>
#include <string.h>
#include <stdint.h>

// -------- Interrupt flags (set by ISR) --------
volatile int dma_done = 0;
volatile int mma_done = 0;

// -------- Machine-mode trap handler (no status regs needed) --------
__attribute__((interrupt("machine")))
void machine_trap_handler(void) {
    uintptr_t mcause;
    asm volatile("csrr %0, mcause" : "=r"(mcause));

    // Top bit = 1 -> it's an interrupt (not an exception)
    const uintptr_t is_interrupt = mcause >> (sizeof(uintptr_t) * 8 - 1);
    const uintptr_t cause_code = mcause & ((uintptr_t)~0 >> 1); // low bits

    if (is_interrupt) {
        switch (cause_code) {
        case 11: // Machine External Interrupt (MEI) -> DMA (assumption)
            dma_done = 1;
            break;
        case 3:  // Machine Software Interrupt (MSI) -> MMA (assumption)
            mma_done = 1;
            break;
        default:
            // ignore other interrupt sources
            break;
        }
    }
}

// -------- Memory-mapped control --------
#define DMA_BLOCK_SIZE  (*(volatile int*)(0x1A110000))
#define DMA_SRC         (*(volatile int*)(0x1A110004))
#define DMA_DST         (*(volatile int*)(0x1A110008))
#define DMA_MODE        (*(volatile int*)(0x1A11000C))

#define MMA_A_WIDTH     (*(volatile int*)(0x1A110010))
#define MMA_A_LENGTH    (*(volatile int*)(0x1A110014))
#define MMA_B_WIDTH     (*(volatile int*)(0x1A110018))
#define MMA_B_LENGTH    (*(volatile int*)(0x1A11001C))

#define DATA_MEMORY_START_ADDR 0x00002100
#define MMA_INPUT_ADDR  0x0000

// -------- Soft-Float Helper for No-FPU targets (Sign Check) --------
static inline int is_negative(float val) {
    union {
        float f;
        uint32_t i;
    } u;
    u.f = val;
    return (u.i & 0x80000000) && (u.i != 0x80000000);
}

// -------- Activations (in-place for float) --------
void act_ReLU(int outputAddr) {
    volatile float* p = (volatile float*)(outputAddr);
    if (is_negative(*p)) {
        *p = 0.0f;
    }
}

void act_sigmoid(int outputAddr) {
    volatile float* p = (volatile float*)(outputAddr);
    float v = *p;
    float exp_neg_v = 1.0f - v + (v * v) / 2.0f - (v * v * v) / 6.0f;
    if (v > 4.0f) exp_neg_v = 0.018f;
    if (v < -4.0f) exp_neg_v = 54.59f;
    
    *p = 1.0f / (1.0f + exp_neg_v);
}

void act_Tanh(int outputAddr) {
    volatile float* p = (volatile float*)(outputAddr);
    float v = *p;
    float v2 = v * v;
    float approx = v * (27.0f + v2) / (27.0f + 9.0f * v2);
    if (approx > 1.0f) approx = 1.0f;
    if (approx < -1.0f) approx = -1.0f;
    
    *p = approx;
}

void act_leakyReLU(int outputAddr, float a) {
    volatile float* p = (volatile float*)(outputAddr);
    if (is_negative(*p)) {
        *p = a * (*p);
    }
}

void act_linear(int outputAddr) {
    volatile float* p = (volatile float*)(outputAddr);
    float v = *p;
    *p = v;
}

// -------- DMA / MMA control --------
void DMA_config_Load(int src, int dst, int blockWords) {
    DMA_BLOCK_SIZE = blockWords;
    DMA_SRC = src;
    DMA_DST = dst;
    DMA_MODE = 1;
}
void DMA_config_Store(int src, int dst, int blockWords) {
    DMA_BLOCK_SIZE = blockWords;
    DMA_SRC = src;
    DMA_DST = dst;
    DMA_MODE = 1;
}
void DMA_runLoad() {
    dma_done = 0;
    DMA_MODE = 2;
}
void DMA_runStore() {
    dma_done = 0;
    DMA_MODE = 3;
}

static inline void waitForDMA() {
    while (!dma_done) { }
}

static inline void waitForMMA() {
    while (!mma_done) { }
    mma_done = 0;
}
void MMA_config(int Aw, int Al, int Bw, int Bl) {
    MMA_A_WIDTH = Aw;
    MMA_A_LENGTH = Al;
    MMA_B_WIDTH = Bw;
    MMA_B_LENGTH = Bl;
}

// -------- Layer / MLP structures --------
typedef struct {
    int inputSize;                 // includes bias
    int neuronCount;
    const char* activationFunc;
} Layer;

void Layer_activate(Layer* ly, int outputAddr) {
    if (strcmp(ly->activationFunc, "ReLU") == 0)        act_ReLU(outputAddr);
    else if (strcmp(ly->activationFunc, "sigmoid") == 0)     act_sigmoid(outputAddr);
    else if (strcmp(ly->activationFunc, "Tanh") == 0 || 
             strcmp(ly->activationFunc, "tanh") == 0)        act_Tanh(outputAddr);
    else if (strcmp(ly->activationFunc, "leakyReLU") == 0)   act_leakyReLU(outputAddr, 0.01f);
    else if (strcmp(ly->activationFunc, "") == 0 || 
             strcmp(ly->activationFunc, "linear") == 0)      act_linear(outputAddr);
}

// Assuming a max of 4 layers for general embedded use (can be adjusted)
#define MAX_LAYERS 2

typedef struct {
    Layer layers[MAX_LAYERS];
    int numLayers;
    int networkInputSize;     // without bias
    int inputBufferAddr;      // word address
    int weightsStartAddr;     // word address
} MLP;

void MLP_setStoreAddr(MLP* net) {
    net->inputBufferAddr = net->weightsStartAddr;
    for (int i = 0; i < net->numLayers; i++) {
        net->inputBufferAddr += (((net->layers[i].inputSize + 1) * net->layers[i].neuronCount) * 4);
    }
}

void MLP_loadInput(MLP* net, float* in) {
    *(volatile float*)(net->inputBufferAddr) = 1.0f; // bias
    for (int i = 0; i < net->networkInputSize; i++) {
        *(volatile float*)(net->inputBufferAddr + (1 + i) * 4) = in[i];
    }
}

void MLP_run(MLP* net) {
    int inAddr = net->inputBufferAddr;
    int wAddr = net->weightsStartAddr;
    int outAddr = net->inputBufferAddr + (net->networkInputSize + 1) * 4;

    for (int L = 0; L < net->numLayers; L++) {
        Layer* ly = &net->layers[L];

        if (L < net->numLayers - 1) {
            *(volatile float*)(outAddr) = 1.0f;
            outAddr += 4;
        }

        const int vecLen = ly->inputSize + 1;
        const int nNeurons = ly->neuronCount;

        const int mmaIn = MMA_INPUT_ADDR;
        const int mmaW = mmaIn + vecLen;
        const int mmaOut = mmaW + vecLen;

        for (int n = 0; n < nNeurons; n++) {
            MMA_config(1, vecLen, vecLen, 1);

            DMA_config_Load(inAddr, mmaIn, vecLen);
            DMA_runLoad();
            waitForDMA();

            DMA_config_Load(wAddr, mmaW, vecLen);
            DMA_runLoad();
            waitForDMA();

            waitForMMA();

            DMA_config_Store(mmaOut, outAddr, 1);
            DMA_runStore();
            waitForDMA();

            Layer_activate(ly, outAddr);

            wAddr += vecLen * 4;
            outAddr += 4;
        }

        inAddr += vecLen * 4;
    }
}

int main() {
    // --- Enable interrupts ---
    asm volatile("csrs mstatus, %0" : : "r"(0x8));
    asm volatile("csrs mie, %0" : : "r"((1 << 11) | (1 << 3)));

    uintptr_t mtvec_value = (uintptr_t)&machine_trap_handler;
    asm volatile("csrw mtvec, %0" : : "r"(mtvec_value));

    // --- Example network ---
    MLP net = {
        .layers = {
            {.inputSize = 3, .neuronCount = 5, .activationFunc = "ReLU"},
            {.inputSize = 5, .neuronCount = 4, .activationFunc = "ReLU"}
        },
        .numLayers = 2,
        .networkInputSize = 3,
        .weightsStartAddr = DATA_MEMORY_START_ADDR
    };

    MLP_setStoreAddr(&net);

    // --- Initialize weights ---
    for (int n = 0; n < 5; n++) {
        for (int i = 0; i < 4; i++) {
            *(volatile float*)(DATA_MEMORY_START_ADDR + (n * 4 + i) * 4) = 1.0f;
        }
    }

    for (int n = 0; n < 4; n++) {
        for (int i = 0; i < 6; i++) {
            *(volatile float*)(DATA_MEMORY_START_ADDR + 80 + (n * 6 + i) * 4) = 1.0f;
        }
    }

    float input[3] = { 4.0f, 5.0f, 6.0f };
    MLP_loadInput(&net, input);
    MLP_run(&net);
    
    while (1) { /* Halt execution */ }
    return 0;
}
