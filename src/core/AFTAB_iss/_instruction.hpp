#ifndef  INSTRUCTION_AFTAB_HPP
#define  INSTRUCTION_AFTAB_HPP

#include "iss.hpp"

namespace AFTAB {

	inline void ISS::ExecuteInstruction(AFTAB::InstructionType type, data32_t& Inst) { (this->*MorphFuncs[type])(Inst); }

	inline AFTAB::InstructionSignature ISS::DecodeInstruction(data32_t inst)
	{
		bool found = false;
		for (int i = 0; i < static_cast<int>(AFTAB::InstructionType::INST_NUM); ++i) {

			AFTAB::InstructionType type = static_cast<AFTAB::InstructionType>(i);

			if ((inst & InstTable[type].pattern) == InstTable[type].matchvalue) {
				found = true;
				return InstTable[type];
			}
			found = false;

		}
		if (found == false) {
			exceptionRaise = SC_LOGIC_1;
			ExcpType = INST_ILLEGAL;
			ExcpTable[ExcpType].TVAL = inst;
			cout << "Inst Not Found";
		}
		
		return InstTable[INST_NUM];

	}

}

#endif // INSTRUCTION_AFTAB_HPP