#ifndef EXCP_AFTAB_HPP
#define EXCP_AFTAB_HPP
#include "iss.hpp"

namespace AFTAB {

	inline void ISS::checkAddrMisalignment(
		addr32_t addr,
		AFTAB::ExceptionType type) {

		if (addr.to_uint() % 4 != 0) {
			WaitForCycles(ONE_C);
			exceptionRaise = SC_LOGIC_1;
			ExcpType = type;
			ExcpTable[ExcpType].TVAL = addr;
		}
	}


	inline void ISS::handleException(AFTAB::ExceptionType type)
	{

		ExceptionSignature Exception = ExcpTable[type];

		cout << "					*** Exception " << Exception.name << " is being handled * **" << endl;
		cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

		int XPIE = 4; // 4 or 7 based on privilegeMode 
		int XIE = 0; // 0 or 3 based on privilegeMode

		AFTAB::PrivilegeMode delegationMode = MACHINE; // Default = M-mode
		if (CSR[MEDELEG].value[type].to_bool())
			delegationMode = USER;

		AFTAB::CSR_Address XCAUSE = LastCSR, XEPC = LastCSR, XTVAL, XTVEC;

		if (delegationMode == MACHINE) {
			XCAUSE = MCAUSE;
			XTVAL = MTVAL;
			XTVEC = MTVEC;
			XEPC = MEPC;
			XPIE = 7;
			XIE = 3;
		}
		else if (delegationMode == USER) {
			XCAUSE = UCAUSE;
			XTVAL = UTVAL;
			XTVEC = UTVEC;
			XEPC = UEPC;
			XPIE = 4;
			XIE = 0;
		}


		// Update XCAUSE
		CSR[XCAUSE].value = ("0", (sc_lv<31>) IntrType);


		CSR[MSTATUS].value[XPIE] = CSR[MSTATUS].value[XIE];
		CSR[MSTATUS].value[XIE] = 0;

		CSR[USTATUS].value = CSR[MSTATUS].value;




		CSR[MSTATUS].value.range(12, 11) = currPrivilegeMode; // MPP
		// Update privilege mode
		currPrivilegeMode = delegationMode;



		CSR[XTVAL].value = Exception.TVAL;

		// Updating XPEC
		CSR[XEPC].value = PCregister;


		// TVEC
		if (CSR[XTVEC].value.range(1, 0) == "00")
			PCregister = CSR[XTVEC].value;
		else if (CSR[XTVEC].value.range(1, 0) == "01")
			PCregister = CSR[XTVEC].value.range(31, 2).to_uint() + (CSR[XCAUSE].value[31], (CSR[XCAUSE].value.range(4, 0) << 2)).to_uint();


		currPrivilegeMode = delegationMode;


		exceptionRaise = SC_LOGIC_0; // Correct place ???

		cout << "                             ### Exception Handling finished at cycle: " <<
			sc_time_stamp().to_double() / 5 / 1000 << " ###" << endl;

	}
}

#endif // # EXCP_AFTAB_HPP