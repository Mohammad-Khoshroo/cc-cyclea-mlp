GPT
1️⃣کامپایل C++
a) Soft-float (ABI ilp32)
float نرم‌افزاری اجرا می‌شود
Atomic, Mul/Div, CSR فعال هستند
~/riscv32-full-soft/bin/riscv32-unknown-elf-g++ -march=rv32imaf_zicsr -mabi=ilp32 -O2 -o prog.elf prog.cpp

b) Debug mode (با اطلاعات debug و بدون optimization)
~/riscv32-full-soft/bin/riscv32-unknown-elf-g++ -march=rv32imaf_zicsr -mabi=ilp32 -g -O0 -o prog.elf prog.cpp

c) تولید assembly مستقیم از C++
~/riscv32-full-soft/bin/riscv32-unknown-elf-g++ -march=rv32imaf_zicsr -mabi=ilp32 -O2 -S prog.cpp -o prog.s
-fverbose-asm برای کامنت‌های بیشتر:
~/riscv32-full-soft/bin/riscv32-unknown-elf-g++ -march=rv32imaf_zicsr -mabi=ilp32 -O2 -fverbose-asm -S prog.cpp -o prog_verbose.s



2️⃣ کامپایل C
Debug: -g -O0
Assembly: -S prog.c -o prog.s
~/riscv32-full-soft/bin/riscv32-unknown-elf-gcc -march=rv32imaf_zicsr -mabi=ilp32 -O2 -o prog.elf prog.c

3️⃣ تبدیل ELF به RAW binary
~/riscv32-full-soft/bin/riscv32-unknown-elf-objcopy -O binary prog.elf prog.bin

4️⃣ مشاهده محتویات ELF
~/riscv32-full-soft/bin/riscv32-unknown-elf-objdump -d prog.elf    # disassembly

5️⃣ بررسی toolchain
~/riscv32-full-soft/bin/riscv32-unknown-elf-readelf -a prog.elf    # بخش‌های ELF و symbol tables
~/riscv32-full-soft/bin/riscv32-unknown-elf-gcc -v                # نسخه و configuration
~/riscv32-full-soft/bin/riscv32-unknown-elf-gcc -print-multi-lib  # multilib و ABIهای پشتیبانی شده

7️⃣ Disassembly از ELF بعد از لینک
تفاوت با -S: -S assembly قبل از لینک تولید می‌کند، objdump assembly واقعی موجود در ELF را نشان می‌دهد
~/riscv32-full-soft/bin/riscv32-unknown-elf-objdump -d prog.elf > prog_from_elf.s

Moeen
# Compile command
# compiles a c code and generate an object file
riscv32-unknown-elf-gcc -march=rv32i_zicsr -o fibonacci.o fibonacci.c
###################################################################################################################################################################
# Assembler command
# converts an object file to an assembly file
riscv32-unknown-elf-objdump -d fibonacci.o > fibonacci.s
###################################################################################################################################################################
# Srecord command
# converts an object file to an srecord file
riscv32-unknown-elf-objcopy -O srec fibonacci.o fibonacci.srec
###################################################################################################################################################################
# Complete
# compile c code and creates an object file using startup file and linker setups
riscv32-unknown-elf-gcc -march=rv32i_zicsr -mabi=ilp32 -nostartfiles -T ./baseFiles/link.common.ld ./baseFiles/crt0.boot_M.S fibonacci/fibonacci.c -o fibonacci.o 
###################################################################################################################################################################
# Example
riscv32-unknown-elf-gcc -march=rv32i_zicsr -mabi=ilp32 -nostartfiles -T ./baseFiles/link.common.ld ./baseFiles/crt0.boot_M.S fibonacci.c -o fibonacci.o 
riscv32-unknown-elf-objdump -d fibonacci.o > fibonacci.s
riscv32-unknown-elf-objcopy -O srec fibonacci.o fibonacci.srec
###################################################################################################################################################################










~/riscv32-masoft/bin/riscv32-unknown-elf-g++ -march=rv32im_zicsr -o mlp.o mlpcode.cpp




# Compile command
# compiles a c code and generate an object file
riscv32-unknown-elf-gcc -march=rv32i_zicsr -o fibonacci.o fibonacci.c
###################################################################################################################################################################
# Assembler command
# converts an object file to an assembly file
riscv32-unknown-elf-objdump -d fibonacci.o > fibonacci.s
###################################################################################################################################################################
# Srecord command
# converts an object file to an srecord file
riscv32-unknown-elf-objcopy -O srec fibonacci.o fibonacci.srec
###################################################################################################################################################################
# Complete
# compile c code and creates an object file using startup file and linker setups
riscv32-unknown-elf-gcc -march=rv32i_zicsr -mabi=ilp32 -nostartfiles -T ./baseFiles/link.common.ld ./baseFiles/crt0.boot_M.S fibonacci/fibonacci.c -o fibonacci.o 
###################################################################################################################################################################
# Example
riscv32-unknown-elf-gcc -march=rv32i_zicsr -mabi=ilp32 -nostartfiles -T ./baseFiles/link.common.ld ./baseFiles/crt0.boot_M.S fibonacci.c -o fibonacci.o 
riscv32-unknown-elf-objdump -d fibonacci.o > fibonacci.s
riscv32-unknown-elf-objcopy -O srec fibonacci.o fibonacci.srec
###################################################################################################################################################################