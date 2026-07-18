/*
 * test/mlp-simple/src.c
 *
 * Simplest DMA + MMA test (1 neuron, 1 layer, soft-float).
 *
 * 🔧 FIX: DMA macro order corrected to match DMA config switch cases.
 *
 * DMA config register layout (from DMA_configUnit::evalConfig):
 *   case 0: wordsNum      → offset 0
 *   case 1: fromAddress   → offset 4
 *   case 2: toAddress     → offset 8
 *   case 3: mode          → offset 12
 *
 * MMA config register layout (from MMA_configUnit::evalConfig):
 *   case 0: _A_width      → offset 0
 *   case 1: _A_length     → offset 4
 *   case 2: _B_width      → offset 8
 *   case 3: _B_length     → offset 12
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
 * Expected final result at memory 0x1018:
 *   float 14.0 = 0x41600000 = bytes [0x00, 0x00, 0x60, 0x41]
 */

#include <stdint.h>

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
// 🔧 FIX: Order matches DMA_configUnit switch cases!
//   case 0 = wordsNum    → offset 0
//   case 1 = fromAddress → offset 4
//   case 2 = toAddress   → offset 8
//   case 3 = mode        → offset 12
#define DMA_BASE        0x1A110000
#define DMA_BLOCK_SIZE  (*(volatile int*)(DMA_BASE + 0))   // case 0: wordsNum
#define DMA_SRC         (*(volatile int*)(DMA_BASE + 4))   // case 1: fromAddress
#define DMA_DST         (*(volatile int*)(DMA_BASE + 8))   // case 2: toAddress
#define DMA_MODE        (*(volatile int*)(DMA_BASE + 12))  // case 3: mode

// -------- Memory-mapped MMA config (byte addresses) --------
// MMA config switch: case 0=_A_width, case 1=_A_length, case 2=_B_width, case 3=_B_length
#define MMA_BASE        0x1A110010
#define MMA_A_WIDTH     (*(volatile int*)(MMA_BASE + 0))   // case 0: _A_width
#define MMA_A_LENGTH    (*(volatile int*)(MMA_BASE + 4))   // case 1: _A_length
#define MMA_B_WIDTH     (*(volatile int*)(MMA_BASE + 8))   // case 2: _B_width
#define MMA_B_LENGTH    (*(volatile int*)(MMA_BASE + 12))  // case 3: _B_length

// -------- Constants --------
// #define DATA_MEMORY_START  0x00001000   // byte address of dataram
#define DATA_MEMORY_START  0x00001100

// MMA buffer word addresses (on exclusive/DMA bus)
#define MMA_A_START   0    // A starts at word 0
#define MMA_B_START   3    // B starts at word 3 (= A_width * A_length)
#define MMA_C_START   6    // C starts at word 6 (= A_w*A_l + B_w*B_l)

// -------- DMA helpers --------
// For Load (mode=2): memory → exclusive
//   DMA_SRC = byte address on global bus
//   DMA_DST = word address on exclusive bus
void DMA_config_Load(int src_byteAddr, int dst_wordAddr, int blockWords) {
    DMA_BLOCK_SIZE = blockWords;   // case 0
    DMA_SRC        = src_byteAddr; // case 1 (fromAddress = global)
    DMA_DST        = dst_wordAddr; // case 2 (toAddress   = exclusive)
    DMA_MODE       = 1;            // case 3: config_done
}

// For Store (mode=3): exclusive → memory
//   DMA_SRC = word address on exclusive bus
//   DMA_DST = byte address on global bus
void DMA_config_Store(int src_wordAddr, int dst_byteAddr, int blockWords) {
    DMA_BLOCK_SIZE = blockWords;    // case 0
    DMA_SRC        = src_wordAddr;  // case 1 (fromAddress = exclusive)
    DMA_DST        = dst_byteAddr;  // case 2 (toAddress   = global)
    DMA_MODE       = 1;             // case 3: config_done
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
    
    union {
        float f;
        uint32_t i;
    } u;
    
    u.f = *p;
    
    if ((u.i & 0x80000000) && (u.i != 0x80000000)) {
        *p = 0.0f;
    }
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
    DMA_config_Load(inputAddr, MMA_A_START, 3);
    DMA_runLoad();
    waitForDMA();

    // --- Step 2: DMA weights → MMA buffer (B matrix) ---
    // Source: byte address 0x100C
    // Dest:   word address 3 (B starts after A)
    // Words:  3
    DMA_config_Load(weightsAddr, MMA_B_START, 3);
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
    DMA_config_Store(MMA_C_START, outAddr, 1);
    DMA_runStore();
    waitForDMA();

    // --- Step 5: Apply ReLU activation ---
    // Expected: 1*1 + 2*2 + 3*3 = 14.0 → ReLU(14.0) = 14.0
    ReLU_f(outAddr);

    // Halt
    while (1) {}

    return 0;
}
