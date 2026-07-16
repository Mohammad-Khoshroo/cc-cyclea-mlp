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
  test/test-name/src.c \
  -o test/test-name/src.elf
```
# converts an elf file to an assembly file
``` bash
riscv32-unknown-elf-objdump -d test/test-name/src.elf > test/test-name/src.s
```
# converts an elf file to an srecord file
``` bash
riscv32-unknown-elf-objcopy -O srec test/test-name/src.elf test/test-name/src.srec
```

# use vrsrec-mem to generate memory
``` bash
cd test/test-name/
vrsrec-mem src.srec --csv --with-address --byte-format -o bytes.csv

# if yout memory is word addressable 
vrsrec-mem group bytes.csv -o words.csv

mv bytes.csv path-to-data/

```