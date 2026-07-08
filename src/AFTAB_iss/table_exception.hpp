#ifndef EXCP_TABLE_AFTAB_HPP
#define EXCP_TABLE_AFTAB_HPP


#include <systemc.h>
#include <string>

#define name_str(x) #x

using namespace sc_dt;

using addr32_t = sc_lv<32>;
using data32_t = sc_lv<32>;


namespace AFTAB {


	//******** AFTAB Exception Code of Exceptions = int (ExceptionType)
	enum ExceptionType {

		INST_ADDR_MIS,				// Instruction Addres Misalignment
		INST_ACC_FAULT,				// Instruction Access Fault			
		INST_ILLEGAL,
		INST_PAGE_FAULT,

		LOAD_ADDR_MIS,
		LOAD_ACC_FAULT,
		LOAD_PAGE_FAULT,

		STORE_ADDR_MIS,
		STORE_ACC_FAULT,
		STORE_PAGE_FAULT,

		ENV_CALL_U,					// Environmental Call from ...
		ENV_CALL_S,
		ENV_CALL_M,

		BREAKPOINT,

		LAST_EXCP					// it's just for save the number of instructions
									// not important
	};


	struct ExceptionSignature {

		std::string name;
		data32_t TVAL;

	};


	using  ExceptionTABLE = std::unordered_map<ExceptionType, ExceptionSignature>;


	inline void INSERT_ExceptionSignature(
		ExceptionTABLE& table,
		ExceptionType type,
		std::string Exception_Name) {

		table[type].name = Exception_Name;
	}

	inline void  setExpTABLE(ExceptionTABLE table) {

		INSERT_ExceptionSignature(table, INST_ADDR_MIS, "Instruction Address Misalignment");

		INSERT_ExceptionSignature(table, INST_ACC_FAULT, "Instruction Access Fault");

		INSERT_ExceptionSignature(table, INST_ILLEGAL, "Illegal Instruction");

		INSERT_ExceptionSignature(table, BREAKPOINT, "BREAKPOINT");

		INSERT_ExceptionSignature(table, LOAD_ADDR_MIS, "Load Address Misalignment");

		INSERT_ExceptionSignature(table, LOAD_ACC_FAULT, "Load Access Fault");

		INSERT_ExceptionSignature(table, STORE_ADDR_MIS, "Store/AMO Address Misalignment");

		INSERT_ExceptionSignature(table, STORE_ACC_FAULT, "Store/AMO Access Fault");

		INSERT_ExceptionSignature(table, ENV_CALL_U, "Environmental Call from U-mode");

		INSERT_ExceptionSignature(table, ENV_CALL_S, "Environmental Call from S-mode");

		INSERT_ExceptionSignature(table, ENV_CALL_M, "Environmental Call from M-mode");

		INSERT_ExceptionSignature(table, INST_PAGE_FAULT, "Inst Page Fault");

		INSERT_ExceptionSignature(table, LOAD_PAGE_FAULT, "Load Page Fault");

		INSERT_ExceptionSignature(table, STORE_PAGE_FAULT, "Store/AMO Page Fault");



	}

}



#endif // EXCP_TABLE_AFTAB_HPP
