#define INPUT_BASE   0x00001100u
#define OUTPUT_BASE  0x00001140u

int main(void)
{
    volatile unsigned int *in  = (volatile unsigned int *)INPUT_BASE;
    volatile unsigned int *out = (volatile unsigned int *)OUTPUT_BASE;

    /* Write test input data into memory */
    in[0] = 5;
    in[1] = 3;
    in[2] = 10;
    in[3] = 15;
    in[4] = 0x12345678u;
    in[5] = 0xAAAAAAAAu;
    in[6] = 0x55555555u;
    in[7] = 0x80000000u;
    in[8] = 0xFFFFFFFFu; /* -1 in signed */
    in[9] = 0x00000008u;

    /* Read back and perform simple operations */
    out[0]  = in[0] + in[1];          /* 8 */
    out[1]  = in[0] - in[1];          /* 2 */
    out[2]  = in[2] + in[3];          /* 25 */
    out[3]  = in[3] & in[2];          /* 0xA */
    out[4]  = in[3] | in[2];          /* 0xF */
    out[5]  = in[3] ^ in[2];          /* 0x5 */
    out[6]  = in[2] << 2;             /* 40 */
    out[7]  = in[2] >> 1;             /* 5 */
    out[8]  = in[4] + 1u;             /* 0x12345679 */
    out[9]  = in[5] & in[6];          /* 0x00000000 */
    out[10] = in[5] | in[6];          /* 0xFFFFFFFF */
    out[11] = in[5] ^ in[6];          /* 0xFFFFFFFF */

    /* --- Multiplications (M-Extension) --- */
    out[12] = in[0] * in[1];                        /* 5 * 3 = 15 (0xF) -> mul instruction */
    out[13] = in[2] * in[3];                        /* 10 * 15 = 150 (0x96) */
    out[14] = (unsigned int)((unsigned long long)in[4] * in[9] >> 32); /* Higher 32-bit of multiplication -> mulh */
    
    /* Signed multiplication test (-1 * 8 = -8) */
    int signed_in8 = (int)in[8];
    int signed_in9 = (int)in[9];
    out[15] = (unsigned int)(signed_in8 * signed_in9); /* -8 (0xFFFFFFF8) */

    if (in[0] > in[1]) {
        out[16] = 0x11111111u;
    } else {
        out[16] = 0x22222222u;
    }

    if (in[7] & 0x80000000u) {
        out[17] = 0x33333333u;
    } else {
        out[17] = 0x44444444u;
    }

    out[18] = out[0] + out[1];        /* 10 */
    out[19] = 0xDEADBEEFu;

    while (1) {
    }

    return 0;
}
