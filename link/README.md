```bash
export PATH="path-to-dir/cc-cyclea-mlp/external/riscv-gnu-toolchain-app/bin:$PATH"
```

# compile c code and creates an object file using startup file and linker setups
``` bash
riscv32-unknown-elf-gcc \
  -march=rv32im_zicsr \
  -mabi=ilp32 \
  -O2 \
  -nostartfiles \
  -T link/link.common.ld \
  link/crt0.boot_M.S \
  test/test-name/1.c \
  -o test/test-name/1.elf
```
# converts an elf file to an assembly file
``` bash
riscv32-unknown-elf-objdump -d test/test-name/1.elf > test/test-name/1.s
```
# converts an elf file to an srecord file
``` bash
riscv32-unknown-elf-objcopy -O srec test/test-name/1.elf test/test-name/1.srec
```