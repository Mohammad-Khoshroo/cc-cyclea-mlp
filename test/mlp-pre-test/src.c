/*
 * test/mlp-simple/src.c
 *
 * Simplest DMA + MMA test (1 neuron, 1 layer, soft-float).
 *
 * Network:
 *   input  = [1.0, 2.0, 3.0]   (3 elements, stored as A matrix 1×3)
 *   weight = [1.0, 2.0, 3.0]   (3 elements, stored as B matrix 3×1)
 *   output = ReLU(input · weight) = ReLU(1+4+9) = ReLU(14) = 14.0
 *
 * Memory layout (byte addresses in dataram 0x1000+):
 *   0x1000..0x100B : input  [1.0, 2.0, 3.0]   (3 words = 12 bytes)
 *   0x100C..0x1017 : weight [1.0, 2.0, 3.0]   (3 words = 12 bytes)
 *   0x1018..0x101B : output (1 word = 4 bytes)
 *
 * MMA buffer layout (WORD addresses on exclusive bus):
 *   word 0,1,2 : matrix A (1×3, row-major)  = input
 *   word 3,4,5 : matrix B (3×1, row-major)  = weight
 *   word 6     : matrix C (1×1)             = result
 *
 * Addressing convention:
 *   - DMA_SRC: byte address (for global/memory bus, e.g. 0x1000)
 *   - DMA_DST: word address (for exclusive/MMA bus, e.g. 0, 3, 6)
 *   - MMA config registers: byte offset from 0x1A110010
 *
 * Expected final result at memory 0x1018:
 *   float 14.0 = 0x41600000 = bytes [0x00, 0x00, 0x60, 0x41]
 */

#include <cstdint>

// -------- Interrupt flags (set by ISR) --------
volatile int dma_done = 0;
volatile int mma_done = 0;

// -------- Machine-mode trap handler --------
__attribute__((interrupt("machine")))
void machine_trap_handler(void) {
    uintptr_t mcause;
    asm volatile("csrr %0, mcause" : "=r"(mcause));

    const uintptr_t is_interrupt = mcause >> (sizeof(uintptr_t) * 8 - 1);
    const uintptr_t cause_code = mcause & ((uintptr_t)~0 >> 1);

    if (is_interrupt) {
        switch (cause_code) {
        case 11: // MEI → DMA done
            dma_done = 1;
            break;
        case 3:  // MSI → MMA done
            mma_done = 1;
            break;
        default:
            break;
        }
    }
}

// -------- Memory-mapped DMA control (byte addresses) --------
#define DMA_BASE        0x1A110000
#define DMA_MODE        (*(volatile int*)(DMA_BASE + 0))   // offset 0 → word 0
#define DMA_BLOCK_SIZE  (*(volatile int*)(DMA_BASE + 4))   // offset 4 → word 1
#define DMA_SRC         (*(volatile int*)(DMA_BASE + 8))   // offset 8 → word 2
#define DMA_DST         (*(volatile int*)(DMA_BASE + 12))  // offset 12 → word 3

// -------- Memory-mapped MMA config (byte addresses) --------
#define MMA_BASE        0x1A110010
#define MMA_A_WIDTH     (*(volatile int*)(MMA_BASE + 0))   // offset 0 → word 0
#define MMA_A_LENGTH    (*(volatile int*)(MMA_BASE + 4))   // offset 4 → word 1
#define MMA_B_WIDTH     (*(volatile int*)(MMA_BASE + 8))   // offset 8 → word 2
#define MMA_B_LENGTH    (*(volatile int*)(MMA_BASE + 12))  // offset 12 → word 3

// -------- Constants --------
#define DATA_MEMORY_START  0x00001000   // byte address of dataram

// MMA buffer word addresses (on exclusive/DMA bus)
#define MMA_A_START   0    // A starts at word 0
#define MMA_B_START   3    // B starts at word 3 (= A_width * A_length)
#define MMA_C_START   6    // C starts at word 6 (= A_w*A_l + B_w*B_l)

// -------- DMA helpers --------
void DMA_config(int src_byteAddr, int dst_wordAddr, int blockWords) {
    DMA_BLOCK_SIZE = blockWords;
    DMA_SRC        = src_byteAddr;    // byte address (global bus)
    DMA_DST        = dst_wordAddr;    // word address (exclusive bus)
    DMA_MODE       = 1;               // config_done
}

void DMA_runLoad() {
    dma_done = 0;
    DMA_MODE = 2;   // Ld: memory → exclusive (MMA buffer)
}

void DMA_runStore() {
    dma_done = 0;
    DMA_MODE = 3;   // St: exclusive (MMA buffer) → memory
}

static inline void waitForDMA() {
    while (!dma_done) {}
}

static inline void waitForMMA() {
    while (!mma_done) {}
    mma_done = 0;
}

void MMA_config(int Aw, int Al, int Bw, int Bl) {
    MMA_A_WIDTH  = Aw;
    MMA_A_LENGTH = Al;
    MMA_B_WIDTH  = Bw;
    MMA_B_LENGTH = Bl;
}

// -------- ReLU (no math lib needed) --------
void ReLU_f(int byteAddr) {
    volatile float* p = (volatile float*)(byteAddr);
    float v = *p;
    *p = (v > 0.0f) ? v : 0.0f;
}

// -------- Main --------
int main() {
    // --- Enable interrupts ---
    asm volatile("csrs mstatus, %0" : : "r"(0x8));                   // MIE
    asm volatile("csrs mie, %0"    : : "r"((1u << 11) | (1u << 3))); // MEIE | MSIE
    uintptr_t mtvec_value = (uintptr_t)&machine_trap_handler;
    asm volatile("csrw mtvec, %0"  : : "r"(mtvec_value));

    // --- Memory layout ---
    const int inputAddr   = DATA_MEMORY_START;                    // 0x1000
    const int weightsAddr = inputAddr + 3 * 4;                    // 0x100C
    const int outAddr     = weightsAddr + 3 * 4;                  // 0x1018

    // --- Load input vector into memory ---
    *(volatile float*)(inputAddr + 0)  = 1.0f;   // A[0] = bias
    *(volatile float*)(inputAddr + 4)  = 2.0f;   // A[1]
    *(volatile float*)(inputAddr + 8)  = 3.0f;   // A[2]

    // --- Load weight vector into memory ---
    *(volatile float*)(weightsAddr + 0) = 1.0f;  // B[0]
    *(volatile float*)(weightsAddr + 4) = 2.0f;  // B[1]
    *(volatile float*)(weightsAddr + 8) = 3.0f;  // B[2]

    // --- Configure MMA: A=1×3, B=3×1, C=1×1 ---
    // This must be done BEFORE DMA transfers, so MMA buffer is ready to receive.
    MMA_config(1, 3, 3, 1);

    // --- Step 1: DMA input → MMA buffer (A matrix) ---
    // Source: byte address 0x1000 (in dataram)
    // Dest:   word address 0 (start of MMA buffer)
    // Words:  3
    DMA_config(inputAddr, MMA_A_START, 3);
    DMA_runLoad();
    waitForDMA();

    // --- Step 2: DMA weights → MMA buffer (B matrix) ---
    // Source: byte address 0x100C
    // Dest:   word address 3 (B starts after A)
    // Words:  3
    DMA_config(weightsAddr, MMA_B_START, 3);
    DMA_runLoad();
    waitForDMA();

    // --- Step 3: Wait for MMA to complete the dot product ---
    // MMA starts multiplying after both A and B are loaded.
    // The loadMatrix function loads A first, then B.
    // After B is loaded, load_done_ev fires, and MMA starts multiplying.
    // When done, result_done_ev fires and MMA interrupt is raised.
    waitForMMA();

    // --- Step 4: DMA result ← MMA buffer (C matrix) ---
    // Source: word address 6 (C starts after A and B)
    // Dest:   byte address 0x1018 (in dataram)
    // Words:  1
    DMA_config(MMA_C_START, outAddr, 1);
    // NOTE: For St mode, DMA_SRC = exclusive bus addr (word), DMA_DST = global bus addr (byte)
    // But our DMA_config sets DMA_SRC and DMA_DST the same way for both modes.
    // The DMA transfer_from_other_to_memory uses fromAddress (exclusive) and toAddress (global).
    // So: DMA_SRC = word addr on exclusive bus, DMA_DST = byte addr on global bus.
    // We need to swap src/dst for St mode!
    
    // Actually, looking at the DMA code:
    //   transfer_from_other_to_memory:
    //     exclusive->address = fromAddress + offset    (exclusive bus, word addr)
    //     global->address    = toAddress + offset * 4  (global bus, byte addr)
    // So for St mode: DMA_SRC = exclusive word addr, DMA_DST = global byte addr.
    // We need to call DMA_config with swapped parameters:
    DMA_BLOCK_SIZE = 1;
    DMA_SRC = MMA_C_START;     // exclusive bus word address
    DMA_DST = outAddr;         // global bus byte address
    DMA_MODE = 1;              // config_done
    DMA_runStore();
    waitForDMA();

    // --- Step 5: Apply ReLU activation ---
    // Expected: 1*1 + 2*2 + 3*3 = 14.0 → ReLU(14.0) = 14.0
    ReLU_f(outAddr);

    // Halt
    while (1) {}

    return 0;
}
