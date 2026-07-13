#ifndef AFTAB_ISS_HPP
#define AFTAB_ISS_HPP

#include "structure.hpp"
#include "include/bus-interface/master/master_module.hpp"
#include "libs/cc-vrapi/cc_vrapi.hpp"

#define    	PC_INIT				0x0000
#define    	PCregister			MST.PC
#define	   	CSR					MST.CSR
#define		IntrTable			MST.IntrTable
#define		InstTable			MST.InstTable
#define		ExcpTable			MST.ExcpTable
#define		MorphFuncs			MST.MorphFuncs

using namespace sc_dt;

namespace AFTAB {

	using addr32_t = sc_lv<32>;
	using data32_t = sc_lv<32>;
	using addr16_t = sc_lv<16>;
	using data16_t = sc_lv<16>;
	using addr8_t = sc_lv<8>;
	using data8_t = sc_lv<8>;

	class ISS : public sc_master_module<32, 8> {

	private:

		MainStruct MST;

		InstructionType InstType;
		ExceptionType ExcpType;
		InterruptType IntrType;

		PrivilegeMode currPrivilegeMode; // MachineMode = 3, UserMode = 0

		sc_logic exceptionRaise;
		sc_logic interruptRaise;

		data32_t dataA;
		data32_t dataB;
		data32_t result;

	public:

		sc_in <sc_lv<6>> interruptSignals;
		sc_in <data16_t> reservedInterruptSignals; // platformInterruptSignals
		sc_out <sc_logic> interruptProcessing;


		SC_HAS_PROCESS(ISS);
		ISS(sc_module_name name, TraceManager* tf) : sc_master_module<32, 8>(name, tf) {

			setMorphTABLE();

			SC_THREAD(Decode_Dispatch);
			this->sensitive << this->clk.pos();

			SC_THREAD(pendingInterrupt);
			this->sensitive << this->clk.pos();

		};

	private: //Funcs

		// ======================
		// Morph Functions Declaration
		// ======================

		inline void setMorphTABLE();

		// R_TYPE
		inline void MORPH_ADD_R(data32_t Instruction);
		inline void MORPH_SUB_R(data32_t Instruction);
		inline void MORPH_SLT_R(data32_t Instruction);
		inline void MORPH_SLTU_R(data32_t Instruction);
		inline void MORPH_MUL_R(data32_t Instruction);
		inline void MORPH_MULH_R(data32_t Instruction);
		inline void MORPH_MULHU_R(data32_t Instruction);
		inline void MORPH_MULHSU_R(data32_t Instruction);
		inline void MORPH_DIV_R(data32_t Instruction);
		inline void MORPH_DIVU_R(data32_t Instruction);
		inline void MORPH_REM_R(data32_t Instruction);
		inline void MORPH_REMU_R(data32_t Instruction);
		inline void MORPH_AND_R(data32_t Instruction);
		inline void MORPH_OR_R(data32_t Instruction);
		inline void MORPH_XOR_R(data32_t Instruction);
		inline void MORPH_SLL_R(data32_t Instruction);
		inline void MORPH_SRL_R(data32_t Instruction);
		inline void MORPH_SRA_R(data32_t Instruction);

		//I_TYPE
		inline void MORPH_ADDI_I(data32_t Instruction);
		inline void MORPH_SLTI_I(data32_t Instruction);
		inline void MORPH_SLTIU_I(data32_t Instruction);
		inline void MORPH_ANDI_I(data32_t Instruction);
		inline void MORPH_ORI_I(data32_t Instruction);
		inline void MORPH_XORI_I(data32_t Instruction);
		inline void MORPH_SLLI_I(data32_t Instruction);
		inline void MORPH_SRAI_I(data32_t Instruction);
		inline void MORPH_SRLI_I(data32_t Instruction);
		inline void MORPH_LW_I(data32_t Instruction);
		inline void MORPH_LB_I(data32_t Instruction);
		inline void MORPH_LBU_I(data32_t Instruction);
		inline void MORPH_LH_I(data32_t Instruction);
		inline void MORPH_LHU_I(data32_t Instruction);
		inline void MORPH_CSRRC_I(data32_t Instruction);
		inline void MORPH_CSRRS_I(data32_t Instruction);
		inline void MORPH_CSRRW_I(data32_t Instruction);
		inline void MORPH_CSRRCI_I(data32_t Instruction);
		inline void MORPH_CSRRSI_I(data32_t Instruction);
		inline void MORPH_CSRRWI_I(data32_t Instruction);
		inline void MORPH_ECALL_I(data32_t Instruction);
		inline void MORPH_MRET_I(data32_t Instruction);

		//S_TYPE
		inline void MORPH_SW_S(data32_t Instruction);
		inline void MORPH_SH_S(data32_t Instruction);
		inline void MORPH_SB_S(data32_t Instruction);

		//B_TYPE
		inline void MORPH_BEQ_B(data32_t Instruction);
		inline void MORPH_BNE_B(data32_t Instruction);
		inline void MORPH_BLT_B(data32_t Instruction);
		inline void MORPH_BGE_B(data32_t Instruction);
		inline void MORPH_BLTU_B(data32_t Instruction);
		inline void MORPH_BGEU_B(data32_t Instruction);

		//J_TYPE
		inline void MORPH_JAL_J(data32_t Instruction);
		inline void MORPH_JALR_J(data32_t Instruction);

		//U_TYPE
		inline void MORPH_LUI_U(data32_t Instruction);
		inline void MORPH_AUIPC_U(data32_t Instruction);


		// ======================
		// Exceptions Declaration
		// ======================

		inline void handleException(AFTAB::ExceptionType type);

		// ======================
		// Interrupts Declaration
		// ======================

		void pendingInterrupt();
		void handleInterrupt(AFTAB::InterruptType type);


		// ======================
		// Instructions Declaration
		// ======================

		inline void ExecuteInstruction(AFTAB::InstructionType type, data32_t& inst);
		inline AFTAB::InstructionSignature DecodeInstruction(data32_t inst);


		// ======================
		// UTILS Declaration
		// ======================

		void Decode_Dispatch();

		inline void checkAddrMisalignment(addr32_t addr, AFTAB::ExceptionType type);

		inline data8_t 	Fetch1Byte();
		inline data8_t 	Read1Byte(addr32_t addr);
		inline void		Write1Byte(data8_t data2write, addr32_t addr);

		inline void WaitForCycles(AFTAB::Timing N);

	};

}
#endif // AFTAB_ISS_HPP
