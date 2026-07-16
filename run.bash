#!/usr/bin/env bash

# Exit immediately if a command exits with a non-zero status
set -e

# ================= Configuration =================
TEST_NAME="${1:-initial-test}"
SRC_FILE="src" # source file name without extension (.c, .elf, etc.)
# =================================================

TEST_DIR="test/${TEST_NAME}"
OUT_DIR="out/${TEST_NAME}"

echo "=== [1/7] Compiling RISC-V C code (${TEST_DIR}/${SRC_FILE}.c) ==="
riscv32-unknown-elf-gcc \
    -march=rv32im_zicsr \
    -mabi=ilp32 \
    -O2 \
    -nostartfiles \
    -T link/link.common.ld \
    link/crt0.boot_M.S \
    "${TEST_DIR}/${SRC_FILE}.c" \
    -o "${TEST_DIR}/${SRC_FILE}.elf"

echo "=== [2/7] Generating Disassembly ==="
riscv32-unknown-elf-objdump -d "${TEST_DIR}/${SRC_FILE}.elf" > "${TEST_DIR}/${SRC_FILE}.s"

echo "=== [3/7] Copying ELF to S-Record (SREC) ==="
riscv32-unknown-elf-objcopy -O srec "${TEST_DIR}/${SRC_FILE}.elf" "${TEST_DIR}/${SRC_FILE}.srec"

echo "=== [4/7] Converting SREC to CSV using vrsrec-mem ==="
# Performed directly using full paths without any 'cd' commands
vrsrec-mem "${TEST_DIR}/${SRC_FILE}.srec" --csv --with-address --byte-format -o "${TEST_DIR}/bytes.csv"
vrsrec-mem "${TEST_DIR}/${SRC_FILE}.srec" --csv --with-address --byte-format -o "data/${TEST_NAME}.csv"
vrsrec-mem group "${TEST_DIR}/bytes.csv" -o "${TEST_DIR}/words.csv"

echo "=== [5/7] Preparing output directories (${OUT_DIR}) ==="
mkdir -p "${OUT_DIR}"

echo "=== [6/7] Compiling SystemC simulation ==="
g++ -std=c++20 -Wall -Wextra \
    -I"$SYSTEMC_HOME/include" \
    -I./include \
    -I./src \
    -I./libs/cc-vrapi \
    -L"$SYSTEMC_HOME/lib" -Wl,-rpath,"$SYSTEMC_HOME/lib" \
    tb.cpp \
    -lsystemc -lz -lpthread \
    -o "${OUT_DIR}/sim" > "${OUT_DIR}/compile.log" 2>&1

echo "=== [7/7] Running SystemC simulation ==="
"./${OUT_DIR}/sim" > "${OUT_DIR}/sim.terminal.log" 2>&1

echo "=== Process Completed Successfully for test: '${TEST_NAME}' ==="
