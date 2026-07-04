#ifndef STRUCTURE_AFTAB_HPP
#define STRUCTURE_AFTAB_HPP

#include "table_CSR.hpp"
#include "table_exception.hpp"
#include "table_instruction.hpp"
#include "table_interrupt.hpp"
#include "table_morph.hpp" 
#include <cstdint>

using addr32_t = sc_lv<32>;
using data32_t = sc_lv<32>;

#define name_str(x) #x

namespace AFTAB {

    class ISS;

    struct MainStruct {

        using  DisPathFunc = void (ISS::*)(data32_t); // pointer to fuction! interesting things


        data32_t RegFile[32];

        DisPathFunc MorphFuncs[InstructionType::INST_NUM];
        CSR_TABLE CSR;
        InstructionTABLE InstTable;
        InterruptTABLE IntrTable;
        ExceptionTABLE ExcpTable;

        static constexpr uint64_t addrSpace = static_cast<uint64_t>(1ULL << 32);

        data32_t PC;

        MainStruct() {

            setCSR_TABLE(CSR);
            setInstTABLE(InstTable);
            setIntrTABLE(IntrTable);
            setExpTABLE(ExcpTable);

            for (int i = 0; i < 32; i++)
                RegFile[i] = 0;
        };

        // struct RegBankS {
            // 	data32_t CSR[16];
            // 	data32_t CarbonCopyReg[3];

        // 	RegBankS() {
        // 		for (int i = 0; i < 16; i++)
        // 			CSR[i] = 0;
        // 		for (int i = 0; i < 3; i++)
        // 			CarbonCopyReg[i] = 0;
        // 	}
        // };

    };



    enum PrivilegeMode { USER = 0, MACHINE = 3 };

    enum Timing {

        // how many clock cycle does consume
        // C = cycle 

        FETCH = 1,
        DECODE = 1,
        WR_RegFILE = 1,
        MULTIPLY = 33,
        DIVIDE = 1,

        ADDR_Reg = 1,

        PC_UPDATE = 1,

        DARU_START = 1,
        DAWU_START = 1,

        ONE_C = 1
    };



}
#endif //STRUCTURE_AFTAB_HPP