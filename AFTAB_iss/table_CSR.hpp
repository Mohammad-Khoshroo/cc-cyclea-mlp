#ifndef CSR_TABLE_AFTAB_HPP
#define CSR_TABLE_AFTAB_HPP

#include <systemc.h>
#include <unordered_map>
#include <cstdint>

using addr32_t = sc_lv<32>;
using data32_t = sc_lv<32>;

#define name_str(x) #x


namespace AFTAB {

	enum CSR_Address {

		MSTATUS = 0x300,
		MIP = 0x344,
		MIE = 0x304,
		MTVEC = 0x305,
		MEPC = 0x341,
		MCAUSE = 0x342,
		MTVAL = 0x343,
		MIDELEG = 0x303,
		MEDELEG = 0x302,

		USTATUS = 0x000,
		UIP = 0x044,
		UIE = 0x004,
		UTVEC = 0x005,
		UEPC = 0x041,
		UCAUSE = 0x042,
		UTVAL = 0x043,

		LastCSR = -1  	// it's just for default number of instructions

	};

	struct CSR_Signature {

		std::string name;
		data32_t value;
		data32_t resetValue;
	};

	using  CSR_TABLE = std::unordered_map< CSR_Address, CSR_Signature>;


	inline void insert_CSR(CSR_TABLE& table, CSR_Address addr, int resetValue) {
		table[addr].name = name_str(addr);
		table[addr].value = resetValue;
		table[addr].resetValue = resetValue;
	}

	inline void  setCSR_TABLE(CSR_TABLE& table) {
		insert_CSR(table, MSTATUS, 0x00001800);
		insert_CSR(table, USTATUS, 0x00000000);
		// insert_CSR(table,MTVEC, 0x00000011);
		insert_CSR(table, MTVEC, 0x00000000);
		insert_CSR(table, UTVEC, 0x00000000);
		insert_CSR(table, MEPC, 0x00000000);
		insert_CSR(table, UEPC, 0x00000000);
		insert_CSR(table, MCAUSE, 0x00000000);
		insert_CSR(table, UCAUSE, 0x00000000);
		insert_CSR(table, MIP, 0x00000000);
		insert_CSR(table, UIP, 0x00000000);
		insert_CSR(table, MIE, 0x00000000);
		insert_CSR(table, UIE, 0x00000000);
		insert_CSR(table, MTVAL, 0x00000000);
		insert_CSR(table, UTVAL, 0x00000000);
		insert_CSR(table, MIDELEG, 0x00000000);
		insert_CSR(table, MEDELEG, 0x00000000);
	}

}
#endif //CSR_TABLE_AFTAB_HPP