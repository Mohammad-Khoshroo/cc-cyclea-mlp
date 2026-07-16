/*
 * src.c — Memory-Layout-Aware Test Program for RISC-V (RV32IM)
 *
 * Memory Map (from link.common.ld):
 *   instrram: 0x00000000 - 0x00000FFF  (4KB)   Code (.text)
 *   dataram:  0x00001000 - 0x000015FF  (1.5KB) Data (.data + .bss)
 *   stack:    0x00001600 - 0x00001FFF  (2.5KB) Stack (top = 0x2000)
 *
 * Layout in dataram (after conversion with vrsrec-mem):
 *   0x1000: magic_start   = 0xDEADBEEF   (header marker)
 *   0x1004: header_size   = 16           (bytes used by header)
 *   0x1008: input_count   = 10           (number of input words)
 *   0x100C: output_count  = 20           (number of output words)
 *   0x1010: input_data[0] = 5
 *   0x1014: input_data[1] = 3
 *   ...
 *   0x1034: input_data[9] = 0x00000008
 *   0x1038: magic_end     = 0xCAFEBABE   (end-of-data marker)
 *   0x103C: output_data[0..19]           (in .bss, ZERO in S-Record)
 *
 * How to verify with vrsrec-mem:
 *   vrsrec-mem convert src.srec --word-format --little-endian \
 *       --with-address --csv -o words.csv
 *
 *   Then look for 0xDEADBEEF at address 0x1000, 0xCAFEBABE at 0x1038.
 *   output_data should be all 0x00000000 in the S-Record (filled at runtime).
 */

/* ====================================================================== */
/*  HEADER BLOCK — @ 0x1000..0x100F  (4 words)                            */
/*  Easy to spot in the memory dump: starts with 0xDEADBEEF.              */
/* ====================================================================== */
volatile unsigned int magic_start   = 0xDEADBEEFu;   /* @ 0x1000 */
volatile unsigned int header_size   = 16u;           /* @ 0x1004 */
volatile unsigned int input_count   = 10u;           /* @ 0x1008 */
volatile unsigned int output_count  = 20u;           /* @ 0x100C */

/* ====================================================================== */
/*  INPUT DATA — @ 0x1010..0x1037  (10 words = 40 bytes)                  */
/*  These appear in the S-Record exactly as written here.                 */
/* ====================================================================== */
volatile unsigned int input_data[10] = {
    5,                  /* input_data[0]  @ 0x1010 */
    3,                  /* input_data[1]  @ 0x1014 */
    10,                 /* input_data[2]  @ 0x1018 */
    15,                 /* input_data[3]  @ 0x101C */
    0x12345678u,        /* input_data[4]  @ 0x1020 */
    0xAAAAAAAAu,        /* input_data[5]  @ 0x1024 */
    0x55555555u,        /* input_data[6]  @ 0x1028 */
    0x80000000u,        /* input_data[7]  @ 0x102C */
    0xFFFFFFFFu,        /* input_data[8]  @ 0x1030 (-1 in signed) */
    0x00000008u         /* input_data[9]  @ 0x1034 */
};

/* ====================================================================== */
/*  END-OF-DATA MARKER — @ 0x1038                                         */
/*  Marks the boundary between initialized data and .bss.                 */
/* ====================================================================== */
volatile unsigned int magic_end = 0xCAFEBABEu;       /* @ 0x1038 */

/* ====================================================================== */
/*  OUTPUT DATA — @ 0x103C..0x108B  (20 words = 80 bytes)                 */
/*  In .bss: ZERO in the S-Record, filled at runtime by main().           */
/* ====================================================================== */
volatile unsigned int output_data[20];

int main(void)
{
    /* --- Basic arithmetic --- */
    output_data[0]  = input_data[0] + input_data[1];          /* 8 */
    output_data[1]  = input_data[0] - input_data[1];          /* 2 */
    output_data[2]  = input_data[2] + input_data[3];          /* 25 */

    /* --- Bitwise ops --- */
    output_data[3]  = input_data[3] & input_data[2];          /* 0x0000000A */
    output_data[4]  = input_data[3] | input_data[2];          /* 0x0000000F */
    output_data[5]  = input_data[3] ^ input_data[2];          /* 0x00000005 */

    /* --- Shifts --- */
    output_data[6]  = input_data[2] << 2;                     /* 40 = 0x28 */
    output_data[7]  = input_data[2] >> 1;                     /* 5 */

    /* --- Constants & combined ops --- */
    output_data[8]  = input_data[4] + 1u;                     /* 0x12345679 */
    output_data[9]  = input_data[5] & input_data[6];          /* 0x00000000 */
    output_data[10] = input_data[5] | input_data[6];          /* 0xFFFFFFFF */
    output_data[11] = input_data[5] ^ input_data[6];          /* 0xFFFFFFFF */

    /* --- Multiplications (M-Extension) --- */
    output_data[12] = input_data[0] * input_data[1];          /* 15 = 0xF   (mul)  */
    output_data[13] = input_data[2] * input_data[3];          /* 150 = 0x96 (mul)  */
    output_data[14] = (unsigned int)((unsigned long long)input_data[4]
                                     * input_data[9] >> 32);  /* mulh            */

    /* --- Signed multiplication (-1 * 8 = -8) --- */
    int signed_in8 = (int)input_data[8];
    int signed_in9 = (int)input_data[9];
    output_data[15] = (unsigned int)(signed_in8 * signed_in9); /* 0xFFFFFFF8     */

    /* --- Branches --- */
    if (input_data[0] > input_data[1]) {
        output_data[16] = 0x11111111u;
    } else {
        output_data[16] = 0x22222222u;
    }

    if (input_data[7] & 0x80000000u) {
        output_data[17] = 0x33333333u;
    } else {
        output_data[17] = 0x44444444u;
    }

    /* --- Composed operations --- */
    output_data[18] = output_data[0] + output_data[1];        /* 10 */
    output_data[19] = magic_start;                            /* 0xDEADBEEF */

    while (1) {
    }

    return 0;
}