#ifndef FUNCS_AFTAB_HPP
#define FUNCS_AFTAB_HPP 

#include "iss.hpp"

namespace AFTAB {

	inline int32_t sign_extend(uint32_t value, int bits) {
		uint32_t mask = 1u << (bits - 1);
		return (int32_t)((value ^ mask) - mask);
	}
	void ISS::Decode_Dispatch() {

		InstructionSignature Instr_info;
		PCregister = PC_INIT;
		data32_t Inst;

		currPrivilegeMode = MACHINE;

		// Initialization
		MST.RegFile[2] = 200;

		// CSRs are set to their reset values.
		// CSR[MIP].value[11] = 1;
		// CSR[MIE].value[11] = 1;

		this->write = SC_LOGIC_0;

		exceptionRaise = SC_LOGIC_0;
		interruptRaise = SC_LOGIC_0;

		// Main Program
		wait(SC_ZERO_TIME);

		while (true) {


			cout << "                                             ### PC = " << PCregister.to_uint() << " Cycle : " <<
				sc_time_stamp().to_double() / 5 / 1000 << " & Time: " << sc_time_stamp().to_double() / 1000 << "###" << endl;

			WaitForCycles(AFTAB::Timing::FETCH);


			checkAddrMisalignment(PCregister, INST_ADDR_MIS);

			//** Exceptions are prioritized over interrupts in execution
			if (exceptionRaise == SC_LOGIC_1)
				handleException(ExcpType);
			else if (interruptRaise == SC_LOGIC_1)
				handleInterrupt(IntrType);

			else {

				Fetch();
				Instr_info = DecodeInstruction(Inst);
				WaitForCycles(AFTAB::Timing::DECODE);
				InstType = Instr_info.type;


				cout << "\n\n	Instruction: " << Inst << "			Instruction Started at cycle: " <<
					sc_time_stamp().to_double() / 5 / 1000 << endl;

				if (exceptionRaise == SC_LOGIC_1) continue;

				ExecuteInstruction(InstType, Inst);

				// MRET = 0x30200073
				// Check: opcode=0x73 AND funct3=0 AND rs1=0 AND rd=0 AND csr=0x302
				bool is_mret = (Inst.range(6, 0).to_uint() == 0x73) &&    // SYSTEM
					(Inst.range(14, 12).to_uint() == 0) &&      // funct3 = 0
					(Inst.range(19, 15).to_uint() == 0) &&      // rs1 = 0
					(Inst.range(11, 7).to_uint() == 0) &&       // rd = 0
					(Inst.range(31, 20).to_uint() == 0x302);    // MRET encoding

				if ((Inst.range(6, 0).to_uint() != 0x63) &&   // B-type
					(Inst.range(6, 0).to_uint() != 0x6F) &&   // JAL
					(Inst.range(6, 0).to_uint() != 0x67) &&   // JALR
					!is_mret                                   // MRET only
					)
					PCregister = PCregister.to_uint() + 4;

				cout << "                             ### Inst finished at cycle: " <<
					sc_time_stamp().to_double() / 5 / 1000 << " ###" << endl;

			}
		}
	}

	// inline data8_t ISS::Fetch1Byte() {

	// 	data8_t data;

	// 	while (this->ready.read() != SC_LOGIC_1) {
	// 		this->read = SC_LOGIC_1;
	// 		this->address = PCregister;
	// 		wait();
	// 	}

	// 	this->read = SC_LOGIC_0;
	// 	data = this->input.read();
	// 	wait();
	// 	PCregister = PCregister.to_uint() + 1;
	// 	return data;
	// }

	// inline data8_t ISS::Fetch1Byte() {
	// 	data8_t data;

	// 	this->read.write(SC_LOGIC_1);
	// 	this->address.write(PCregister);

	// 	while (this->ready.read() != SC_LOGIC_1) {
	// 		wait();
	// 	}

	// 	data = this->input.read();

	// 	this->read.write(SC_LOGIC_0);

	// 	while (this->ready.read() == SC_LOGIC_1) {
	// 		wait();
	// 	}

	// 	PCregister = PCregister.to_uint() + 1;

	// 	return data;
	// }


	inline data8_t ISS::Fetch1Byte() {
		data8_t data;

		this->address.write(PCregister);
		this->read.write(SC_LOGIC_1);

		do {
			wait();
		} while (this->ready.read() != SC_LOGIC_1);

		data = this->input.read();

		this->read.write(SC_LOGIC_0);

		while (this->ready.read() == SC_LOGIC_1) {
			wait();
		}

		wait();

		PCregister = PCregister.to_uint() + 1;
		return data;
	}

	inline data8_t ISS::Read1Byte(addr32_t addr) {
		data8_t data;

		this->address.write(addr);
		this->read.write(SC_LOGIC_1);

		do {
			wait();
		} while (this->ready.read() != SC_LOGIC_1);

		data = this->input.read();

		this->read.write(SC_LOGIC_0);

		while (this->ready.read() == SC_LOGIC_1) {
			wait();
		}

		wait();

		return data;
	}

	// inline data8_t ISS::Read1Byte(addr32_t addr) {

	// 	data8_t data;

	// 	this->read.write(SC_LOGIC_1);
	// 	this->address = addr;

	// 	wait(SC_ZERO_TIME);
	// 	wait(SC_ZERO_TIME);

	// 	while (this->ready.read() != SC_LOGIC_1) wait();

	// 	data = this->input.read();

	// 	wait();

	// 	return data;

	// }

	// inline void ISS::Write1Byte(data8_t data2write, addr32_t addr) {

	// 	this->address = addr;
	// 	wait(SC_ZERO_TIME);
	// 	wait(SC_ZERO_TIME);
	// 	this->out = data2write;

	// 	while (this->ready.read() != SC_LOGIC_1) wait();

	// 	wait();

	// 	this->out.write("Z");
	// }

	// inline void ISS::Write1Byte(data8_t data2write, addr32_t addr) {
	// 	this->address.write(addr);
	// 	this->out.write(data2write);
	// 	this->write.write(SC_LOGIC_1);   // Assert write request

	// 	do { wait(); } while (this->ready.read() != SC_LOGIC_1);

	// 	this->write.write(SC_LOGIC_0);   // De-assert after acknowledgment

	// 	while (this->ready.read() == SC_LOGIC_1) { wait(); }

	// 	wait();

	// 	this->out.write("Z");   // Optional: release bus
	// }

	inline void ISS::Write1Byte(data8_t data2write, addr32_t addr) {

		this->address.write(addr);
		this->out.write(data2write);
		this->write.write(SC_LOGIC_1);

		do {
			wait();
		} while (this->ready.read() != SC_LOGIC_1);

		this->write.write(SC_LOGIC_0);

		while (this->ready.read() == SC_LOGIC_1) {
			wait();
		}

		wait();
		this->out.write("Z");
	}

	inline void ISS::WaitForCycles(AFTAB::Timing N)
	{
		for (int i = 0; i < N; i++) {
			wait();
		}
	}
}

#endif // FUNCS_AFTAB_HPP