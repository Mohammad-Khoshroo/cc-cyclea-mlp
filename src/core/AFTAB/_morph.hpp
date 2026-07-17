
#ifndef MORPH_AFTAB_HPP
#define MORPH_AFTAB_HPP


#include "iss.hpp"

  inline int32_t sign_extend(uint32_t value, int bits) {
      uint32_t mask = 1u << (bits - 1);
      return (int32_t)((value ^ mask) - mask);
  }

namespace AFTAB {

        
        inline void ISS::setMorphTABLE() {

                //R_TYPE
                MorphFuncs[AFTAB_ADD_R] = &ISS::MORPH_ADD_R;
                MorphFuncs[AFTAB_SUB_R] = &ISS::MORPH_SUB_R;
                MorphFuncs[AFTAB_SLT_R] = &ISS::MORPH_SLT_R;
                MorphFuncs[AFTAB_SLTU_R] = &ISS::MORPH_SLTU_R;
                MorphFuncs[AFTAB_MUL_R] = &ISS::MORPH_MUL_R;
                MorphFuncs[AFTAB_MULH_R] = &ISS::MORPH_MULH_R;
                MorphFuncs[AFTAB_MULHU_R] = &ISS::MORPH_MULHU_R;
                MorphFuncs[AFTAB_MULHSU_R] = &ISS::MORPH_MULHSU_R;
                MorphFuncs[AFTAB_DIV_R] = &ISS::MORPH_DIV_R;
                MorphFuncs[AFTAB_DIVU_R] = &ISS::MORPH_DIVU_R;
                MorphFuncs[AFTAB_REM_R] = &ISS::MORPH_REM_R;
                MorphFuncs[AFTAB_REMU_R] = &ISS::MORPH_REMU_R;
                MorphFuncs[AFTAB_AND_R] = &ISS::MORPH_AND_R;
                MorphFuncs[AFTAB_OR_R] = &ISS::MORPH_OR_R;
                MorphFuncs[AFTAB_XOR_R] = &ISS::MORPH_XOR_R;
                MorphFuncs[AFTAB_SLL_R] = &ISS::MORPH_SLL_R;
                MorphFuncs[AFTAB_SRL_R] = &ISS::MORPH_SRL_R;
                MorphFuncs[AFTAB_SRA_R] = &ISS::MORPH_SRA_R;

                // I_TYPE
                MorphFuncs[AFTAB_ADDI_I] = &ISS::MORPH_ADDI_I;
                MorphFuncs[AFTAB_SLTI_I] = &ISS::MORPH_SLTI_I;
                MorphFuncs[AFTAB_SLTIU_I] = &ISS::MORPH_SLTIU_I;
                MorphFuncs[AFTAB_ANDI_I] = &ISS::MORPH_ANDI_I;
                MorphFuncs[AFTAB_ORI_I] = &ISS::MORPH_ORI_I;
                MorphFuncs[AFTAB_XORI_I] = &ISS::MORPH_XORI_I;
                MorphFuncs[AFTAB_SLLI_I] = &ISS::MORPH_SLLI_I;
                MorphFuncs[AFTAB_SRAI_I] = &ISS::MORPH_SRAI_I;
                MorphFuncs[AFTAB_SRLI_I] = &ISS::MORPH_SRLI_I;
                MorphFuncs[AFTAB_LW_I] = &ISS::MORPH_LW_I;
                MorphFuncs[AFTAB_LB_I] = &ISS::MORPH_LB_I;
                MorphFuncs[AFTAB_LBU_I] = &ISS::MORPH_LBU_I;
                MorphFuncs[AFTAB_LH_I] = &ISS::MORPH_LH_I;
                MorphFuncs[AFTAB_LHU_I] = &ISS::MORPH_LHU_I;

                MorphFuncs[AFTAB_MRET_I] = &ISS::MORPH_MRET_I;
                //MorphFuncs[AFTAB_MRET_I] = &ISS::MORPH_ECALL_I;
                MorphFuncs[AFTAB_ECALL_I] = &ISS::MORPH_ECALL_I; //**//
                MorphFuncs[AFTAB_CSRRS_I] = &ISS::MORPH_CSRRS_I;
                MorphFuncs[AFTAB_CSRRW_I] = &ISS::MORPH_CSRRW_I;
                MorphFuncs[AFTAB_CSRRC_I] = &ISS::MORPH_CSRRC_I;
                MorphFuncs[AFTAB_CSRRCI_I] = &ISS::MORPH_CSRRCI_I;
                MorphFuncs[AFTAB_CSRRSI_I] = &ISS::MORPH_CSRRSI_I;
                MorphFuncs[AFTAB_CSRRWI_I] = &ISS::MORPH_CSRRWI_I;

                // S_TYPE
                MorphFuncs[AFTAB_SW_S] = &ISS::MORPH_SW_S;
                MorphFuncs[AFTAB_SH_S] = &ISS::MORPH_SH_S;
                MorphFuncs[AFTAB_SB_S] = &ISS::MORPH_SB_S;

                // B_TYPE
                MorphFuncs[AFTAB_BEQ_B] = &ISS::MORPH_BEQ_B;
                MorphFuncs[AFTAB_BNE_B] = &ISS::MORPH_BNE_B;
                MorphFuncs[AFTAB_BLT_B] = &ISS::MORPH_BLT_B;
                MorphFuncs[AFTAB_BGE_B] = &ISS::MORPH_BGE_B;
                MorphFuncs[AFTAB_BLTU_B] = &ISS::MORPH_BLTU_B;
                MorphFuncs[AFTAB_BGEU_B] = &ISS::MORPH_BGEU_B;

                // J_TYPE
                MorphFuncs[AFTAB_JAL_J] = &ISS::MORPH_JAL_J;
                MorphFuncs[AFTAB_JALR_J] = &ISS::MORPH_JALR_J;

                // U_TYPE
                MorphFuncs[AFTAB_LUI_U] = &ISS::MORPH_LUI_U;
                MorphFuncs[AFTAB_AUIPC_U] = &ISS::MORPH_AUIPC_U;


        }


        // ============================================================
        // R_TYPE — بدون تغییر (immediate ندارند)
        // ============================================================

        void ISS::MORPH_ADD_R(data32_t Instruction) {
                cout << "                                       *** instruction ADD is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();
                cout << " register1 addr is: " << RegS1 << endl;
                cout << " register2 addr is: " << RegS2 << endl;
                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);
                DO_Addition(dataA, dataB, result);
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }

        void ISS::MORPH_SUB_R(data32_t Instruction) {
                cout << "                                       *** instruction SUB is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();
                cout << " register1 is" << RegS1 << endl;
                cout << " register2 is" << RegS2 << endl;
                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);
                DO_Subtraction(dataA, dataB, result);
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }


        void ISS::MORPH_SLT_R(data32_t Instruction) {
                cout << "                                       *** instruction SLT is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();
                cout << " register1 is" << RegS1 << endl;
                cout << " register2 is" << RegS2 << endl;
                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);
                DO_SetLessThan(dataA, dataB, result);
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }

        void ISS::MORPH_SLTU_R(data32_t Instruction) {
                cout << "                                       *** instruction SLTU is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();
                cout << " register1 is" << RegS1 << endl;
                cout << " register2 is" << RegS2 << endl;
                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);
                DO_SetLessThanUnsigned(dataA, dataB, result);
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }


        void ISS::MORPH_MUL_R(data32_t Instruction) {
                cout << "                                       *** instruction MUL is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();
                cout << " register1 is" << RegS1 << endl;
                cout << " register2 is" << RegS2 << endl;
                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);
                DO_Multiplication_LSB(dataA, dataB, result);
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }


        void ISS::MORPH_MULH_R(data32_t Instruction) {
                cout << "                                       *** instruction MULH is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();
                cout << " register1 is" << RegS1 << endl;
                cout << " register2 is" << RegS2 << endl;
                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);
                DO_Multiplication_MSB(dataA, dataB, result);
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }


        void ISS::MORPH_MULHU_R(data32_t Instruction) {
                cout << "                                       *** instruction MULHU is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();
                cout << " register1 is" << RegS1 << endl;
                cout << " register2 is" << RegS2 << endl;
                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);
                DO_MultiplicationUnsigned_MSB(dataA, dataB, result);
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }


        void ISS::MORPH_MULHSU_R(data32_t Instruction) {
                cout << "                                       *** instruction MULHSU is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();
                cout << " register1 is" << RegS1 << endl;
                cout << " register2 is" << RegS2 << endl;
                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);
                DO_MultiplicationSU_MSB(dataA, dataB, result);
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }

        void ISS::MORPH_DIV_R(data32_t Instruction) {
                cout << "                                       *** instruction DIV is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();
                cout << " register1 is" << RegS1 << endl;
                cout << " register2 is" << RegS2 << endl;
                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);
                DO_DIVISION(dataA, dataB, result);
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }

        void ISS::MORPH_DIVU_R(data32_t Instruction) {
                cout << "                                       *** instruction DIVU is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();
                cout << " register1 is" << RegS1 << endl;
                cout << " register2 is" << RegS2 << endl;
                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);
                DO_DIVISION_Unsigned(dataA, dataB, result);
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }


        void ISS::MORPH_REM_R(data32_t Instruction) {
                cout << "                                       *** instruction REM is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();
                cout << " register1 is" << RegS1 << endl;
                cout << " register2 is" << RegS2 << endl;
                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);
                DO_REMAINDER(dataA, dataB, result);
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }


        void ISS::MORPH_REMU_R(data32_t Instruction) {
                cout << "                                       *** instruction REMU is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();
                cout << " register1 is" << RegS1 << endl;
                cout << " register2 is" << RegS2 << endl;
                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);
                DO_REMAINDER_Unsigned(dataA, dataB, result);
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }


        void ISS::MORPH_AND_R(data32_t Instruction) {
                cout << "                                       *** instruction AND is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();
                cout << " register1 is" << RegS1 << endl;
                cout << " register2 is" << RegS2 << endl;
                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);
                DO_AND(dataA, dataB, result);
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }


        void ISS::MORPH_OR_R(data32_t Instruction) {
                cout << "                                       *** instruction OR is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();
                cout << " register1 is" << RegS1 << endl;
                cout << " register2 is" << RegS2 << endl;
                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);
                DO_OR(dataA, dataB, result);
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }


        void ISS::MORPH_XOR_R(data32_t Instruction) {
                cout << "                                       *** instruction XOR is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();
                cout << " register1 is" << RegS1 << endl;
                cout << " register2 is" << RegS2 << endl;
                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);
                DO_XOR(dataA, dataB, result);
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }


        void ISS::MORPH_SLL_R(data32_t Instruction) {
                cout << "                                       *** instruction SLL is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();
                cout << " register1 is" << RegS1 << endl;
                cout << " register2 is" << RegS2 << endl;
                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);
                DO_SHIFT_LEFT_LOGICAL(dataA, dataB, result);
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }


        void ISS::MORPH_SRL_R(data32_t Instruction) {
                cout << "                                       *** instruction SRL is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();
                cout << " register1 is" << RegS1 << endl;
                cout << " register2 is" << RegS2 << endl;
                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);
                DO_SHIFT_RIGHT_LOGICAL(dataA, dataB, result);
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }


        void ISS::MORPH_SRA_R(data32_t Instruction) {
                cout << "                                       *** instruction SRA is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();
                cout << " register1 is" << RegS1 << endl;
                cout << " register2 is" << RegS2 << endl;
                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);
                DO_SHIFT_RIGHT_ARITHMATIC(dataA, dataB, result);
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }

        //----------------------------------------------------I_TYPE---------------------------------------------------------------
     
        void ISS::MORPH_ADDI_I(data32_t Instruction) {
                cout << "                                       *** instruction ADDI_I is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegD  = Instruction.range(11, 7).to_uint();

                int32_t imm_s = sign_extend(Instruction.range(31, 20).to_uint(), 12);
                data32_t imm_se = (uint32_t)imm_s;

                cout << " register1 addr is: " << RegS1 << endl;
                cout << " imm is: " << imm_s << endl;

                Read1RegOfRF_32(RegS1, dataA);
                DO_Addition(dataA, imm_se, result);
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }

        void ISS::MORPH_SLTI_I(data32_t Instruction) {
                cout << "                                       *** instruction SLTI_I is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegD  = Instruction.range(11, 7).to_uint();

                int32_t imm_s = sign_extend(Instruction.range(31, 20).to_uint(), 12);
                data32_t imm_se = (uint32_t)imm_s;

                cout << " register1 addr is: " << RegS1 << endl;
                cout << " imm is: " << imm_s << endl;

                Read1RegOfRF_32(RegS1, dataA);
                DO_SetLessThan(dataA, imm_se, result);       
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }

        void ISS::MORPH_SLTIU_I(data32_t Instruction) {
                cout << "                                       *** instruction SLTIU_I is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegD  = Instruction.range(11, 7).to_uint();

                int32_t imm_s = sign_extend(Instruction.range(31, 20).to_uint(), 12);
                data32_t imm_se = (uint32_t)imm_s;

                cout << " register1 addr is: " << RegS1 << endl;
                cout << " imm is: " << imm_s << endl;

                Read1RegOfRF_32(RegS1, dataA);
                DO_SetLessThanUnsigned(dataA, imm_se, result); // 🔧
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }

        void ISS::MORPH_ANDI_I(data32_t Instruction) {
                cout << "                                       *** instruction ANDI_I is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegD  = Instruction.range(11, 7).to_uint();

                int32_t imm_s = sign_extend(Instruction.range(31, 20).to_uint(), 12);
                data32_t imm_se = (uint32_t)imm_s;

                cout << " register1 addr is: " << RegS1 << endl;
                cout << " imm is: " << imm_s << endl;

                Read1RegOfRF_32(RegS1, dataA);
                DO_AND(dataA, imm_se, result);               
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }


        void ISS::MORPH_ORI_I(data32_t Instruction) {
                cout << "                                       *** instruction ORI_I is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegD  = Instruction.range(11, 7).to_uint();

                int32_t imm_s = sign_extend(Instruction.range(31, 20).to_uint(), 12);
                data32_t imm_se = (uint32_t)imm_s;

                cout << " register1 addr is: " << RegS1 << endl;
                cout << " imm is: " << imm_s << endl;

                Read1RegOfRF_32(RegS1, dataA);
                DO_OR(dataA, imm_se, result);                
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }


        void ISS::MORPH_XORI_I(data32_t Instruction) {
                cout << "                                       *** instruction XORI_I is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegD  = Instruction.range(11, 7).to_uint();

                int32_t imm_s = sign_extend(Instruction.range(31, 20).to_uint(), 12);
                data32_t imm_se = (uint32_t)imm_s;

                cout << " register1 addr is" << RegS1 << endl;
                cout << " imm is" << imm_s << endl;

                Read1RegOfRF_32(RegS1, dataA);
                DO_XOR(dataA, imm_se, result);               
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }


        void ISS::MORPH_SLLI_I(data32_t Instruction) {
                cout << "                                       *** instruction SLLI_I is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegD  = Instruction.range(11, 7).to_uint();

			   	uint32_t shamt = Instruction.range(24, 20).to_uint();
                data32_t imm_se = shamt;

                cout << " register1 addr is" << RegS1 << endl;
                cout << " shamt is" << shamt << endl;

                Read1RegOfRF_32(RegS1, dataA);
                DO_SHIFT_LEFT_LOGICAL_I(dataA, imm_se, result);
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }


        void ISS::MORPH_SRLI_I(data32_t Instruction) {
                cout << "                                       *** instruction SRLI_I is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegD  = Instruction.range(11, 7).to_uint();

               	uint32_t shamt = Instruction.range(24, 20).to_uint();
                data32_t imm_se = shamt;

                cout << " register1 addr is" << RegS1 << endl;
                cout << " shamt is" << shamt << endl;

                Read1RegOfRF_32(RegS1, dataA);
                DO_SHIFT_RIGHT_LOGICAL_I(dataA, imm_se, result);
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }


        void ISS::MORPH_SRAI_I(data32_t Instruction) {
                cout << "                                       *** instruction SRAI_I is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegD  = Instruction.range(11, 7).to_uint();

                uint32_t shamt = Instruction.range(24, 20).to_uint();
                data32_t imm_se = shamt;

                cout << " register1 addr is" << RegS1 << endl;
                cout << " shamt is" << shamt << endl;

                Read1RegOfRF_32(RegS1, dataA);
                DO_SHIFT_RIGHT_ARITHMATIC_I(dataA, imm_se, result);
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(RegD, result);
        }

        void ISS::MORPH_LW_I(data32_t Instruction) {
                cout << "                                       *** instruction LW is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                data32_t Addr;
                data32_t Data;
                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegD  = Instruction.range(11, 7).to_uint();

                int32_t imm_s = sign_extend(Instruction.range(31, 20).to_uint(), 12);
                data32_t imm_se = (uint32_t)imm_s;

                cout << " register1 addr is: " << RegS1 << endl;
                cout << " imm is: " << imm_s << endl;

                Read1RegOfRF_32(RegS1, dataA);

                WaitForCycles(ADDR_Reg);
                DO_Addition(dataA, imm_se, Addr);            

                checkAddrMisalignment(Addr, LOAD_ADDR_MIS);
                if (exceptionRaise != SC_LOGIC_1) {
                        ReadnByte(4, Addr, Data);
                        WriteReg_32(RegD, Data);
                }
        }

        void ISS::MORPH_LH_I(data32_t Instruction) {
                cout << "                                       *** instruction LH is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                data32_t Addr;
                sc_lv<16> Data;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegD  = Instruction.range(11, 7).to_uint();

                int32_t imm_s = sign_extend(Instruction.range(31, 20).to_uint(), 12);
                data32_t imm_se = (uint32_t)imm_s;

                cout << " register1 addr is: " << RegS1 << endl;
                cout << " imm is: " << imm_s << endl;

                Read1RegOfRF_32(RegS1, dataA);

                WaitForCycles(ADDR_Reg);
                DO_Addition(dataA, imm_se, Addr);            

                ReadnByte(2, Addr, Data);
                cout << " tempdata is: " << Data << endl;

                DO_SIGN_EXTENSION_H(Data, result);

                WriteReg_32(RegD, result);
        }

        void ISS::MORPH_LHU_I(data32_t Instruction) {
                cout << "                                       *** instruction LHU is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                data32_t Addr;
                sc_lv<16> Data;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegD  = Instruction.range(11, 7).to_uint();

                int32_t imm_s = sign_extend(Instruction.range(31, 20).to_uint(), 12);
                data32_t imm_se = (uint32_t)imm_s;

                cout << " register1 addr is: " << RegS1 << endl;
                cout << " imm is: " << imm_s << endl;

                Read1RegOfRF_32(RegS1, dataA);

                WaitForCycles(ADDR_Reg);
                DO_Addition(dataA, imm_se, Addr);            

                ReadnByte(2, Addr, Data);
                cout << " tempdata is: " << Data << endl;

                DO_ZERO_EXTENSION_H(Data, result);

                WriteReg_32(RegD, result);
        }



        void ISS::MORPH_LB_I(data32_t Instruction) {
                cout << "                                       *** instruction LB is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                data32_t Addr;
                sc_lv<8> Data;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegD  = Instruction.range(11, 7).to_uint();

                int32_t imm_s = sign_extend(Instruction.range(31, 20).to_uint(), 12);
                data32_t imm_se = (uint32_t)imm_s;

                cout << " register1 addr is: " << RegS1 << endl;
                cout << " imm is: " << imm_s << endl;

                Read1RegOfRF_32(RegS1, dataA);

                WaitForCycles(ADDR_Reg);
                DO_Addition(dataA, imm_se, Addr);            

                Addr = Addr.to_uint() + 1;
                ReadnByte(1, Addr, Data);
                cout << " tempdata is: " << Data << endl;

                DO_SIGN_EXTENSION_L(Data, result);

                WriteReg_32(RegD, result);
        }

        void ISS::MORPH_LBU_I(data32_t Instruction) {
                cout << "                                       *** instruction LBU is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                data32_t Addr;
                sc_lv<8> Data;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegD  = Instruction.range(11, 7).to_uint();

                int32_t imm_s = sign_extend(Instruction.range(31, 20).to_uint(), 12);
                data32_t imm_se = (uint32_t)imm_s;

                cout << " register1 addr is" << RegS1 << endl;
                cout << " imm is" << imm_s << endl;

                Read1RegOfRF_32(RegS1, dataA);

                WaitForCycles(ADDR_Reg);
                DO_Addition(dataA, imm_se, result);           
                Addr = result;

                Addr = Addr.to_uint() + 1;
                ReadnByte(1, Addr, Data);
                cout << " tempdata is: " << Data << endl;

                DO_ZERO_EXTENSION_L(Data, result);

                WriteReg_32(RegD, result);
        }




        void ISS::MORPH_CSRRW_I(data32_t Instruction) {
                cout << "                                       *** instruction CSRRW_I is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int csr = Instruction.range(31, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();

                cout << " register1 addr is " << RegS1 << endl;
                cout << " CSR addr is " << csr << endl;

                Read1CSR_32(csr, dataB);
                WriteReg_32(RegD, dataB);

                Read1RegOfRF_32(RegS1, dataA);
                WriteCSR_32(csr, dataA);
                if (((csr & 0x00FF) == 0x00) || ((csr & 0x00FF) == 0x0004) || ((csr & 0x00FF) == 0x0044))// mirror CSR = Update UStatus | Uip | Uie
                        WriteCSR_32((csr & 0x00FF), result);

        }

        void ISS::MORPH_CSRRS_I(data32_t Instruction) {
                cout << "                                       *** instruction CSRRS_I is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int csr = Instruction.range(31, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();

                cout << " register1 addr is" << RegS1 << endl;
                cout << " CSR addr is" << csr << endl;

                Read1CSR_32(csr, dataB);
                WriteReg_32(RegD, dataB);

                Read1RegOfRF_32(RegS1, dataA);
                DO_OR(dataA, dataB, result);
                WriteCSR_32(csr, result);
                if (((csr & 0x00FF) == 0x00) || ((csr & 0x00FF) == 0x0004) || ((csr & 0x00FF) == 0x0044)) // mirror CSR = Update UStatus | Uip | Uie
                        WriteCSR_32((csr & 0x00FF), result);
        }

        void ISS::MORPH_CSRRC_I(data32_t Instruction) {
                cout << "                                       *** instruction CSRRC_I is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int csr = Instruction.range(31, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();

                cout << " register1 addr is" << RegS1 << endl;
                cout << " CSR addr is" << csr << endl;

                Read1CSR_32(csr, dataB);
                WriteReg_32(RegD, dataB);

                Read1RegOfRF_32(RegS1, dataA);
                DO_NOT(dataA, result);
                DO_AND(dataB, result, result);
                WriteCSR_32(csr, result);
                if (((csr & 0x00FF) == 0x00) || ((csr & 0x00FF) == 0x0004) || ((csr & 0x00FF) == 0x0044))// mirror CSR = Update UStatus | Uip | Uie
                        WriteCSR_32((csr & 0x00FF), result);
        }

        void ISS::MORPH_CSRRCI_I(data32_t Instruction) {
                cout << "                                       *** instruction CSRRCI_I is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int imm = Instruction.range(19, 15).to_uint();
                int csr = Instruction.range(31, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();

                cout << " imm is" << imm << endl;
                cout << " CSR addr is" << csr << endl;

                Read1CSR_32(csr, dataB);
                WriteReg_32(RegD, dataB);

                DO_NOT(Instruction.range(19, 15), result);
                DO_SIGN_EXTENSION_uimm5(result, result);
                DO_AND(dataB, result, result);
                WriteCSR_32(csr, result);
                if (((csr & 0x00FF) == 0x00) || ((csr & 0x00FF) == 0x0004) || ((csr & 0x00FF) == 0x0044))// mirror CSR = Update UStatus | Uip | Uie
                        WriteCSR_32((csr & 0x00FF), result);

        }


        void ISS::MORPH_CSRRSI_I(data32_t Instruction) {
                cout << "                                       *** instruction CSRRSI_I is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int imm = Instruction.range(19, 15).to_uint();
                int csr = Instruction.range(31, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();

                cout << " imm is" << imm << endl;
                cout << " CSR addr is" << csr << endl;

                Read1CSR_32(csr, dataB);
                WriteReg_32(RegD, dataB);

                DO_OR(dataB, Instruction.range(19, 15), result);
                WriteCSR_32(csr, result);

                if (((csr & 0x00FF) == 0x00) || ((csr & 0x00FF) == 0x0004) || ((csr & 0x00FF) == 0x0044))// mirror CSR = Update UStatus | Uip | Uie
                        WriteCSR_32((csr & 0x00FF), result);
        }

        void ISS::MORPH_CSRRWI_I(data32_t Instruction) {
                cout << "                                       *** instruction CSRRWI_I is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int imm = Instruction.range(19, 15).to_uint();
                int csr = Instruction.range(31, 20).to_uint();
                int RegD = Instruction.range(11, 7).to_uint();

                cout << " imm is" << imm << endl;
                cout << " CSR addr is" << csr << endl;

                Read1CSR_32(csr, dataB);
                WriteReg_32(RegD, dataB);

                WriteCSR_32(csr, Instruction.range(19, 15));
                if (((csr & 0x00FF) == 0x00) || ((csr & 0x00FF) == 0x0004) || ((csr & 0x00FF) == 0x0044))// mirror CSR = Update UStatus | Uip | Uie
                        WriteCSR_32((csr & 0x00FF), Instruction.range(19, 15));
        }


        // ============================================================
        // ============================================================

        inline void ISS::MORPH_SW_S(data32_t Instruction)
        {
                cout << "                                       *** instruction SW is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                data32_t Addr;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();

                sc_lv<12> imm12 = (Instruction.range(31, 25), Instruction.range(11, 7));
                int32_t imm_s = sign_extend(imm12.to_uint(), 12);
                data32_t imm_se = (uint32_t)imm_s;

                cout << " register1 addr is: " << RegS1 << endl;
                cout << " register2 addr is: " << RegS2 << endl;
                cout << " imm is: " << imm_s << endl;

                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);

                WaitForCycles(ADDR_Reg);
                DO_Addition(dataA, imm_se, Addr);            

                checkAddrMisalignment(Addr, STORE_ADDR_MIS);
                if (exceptionRaise != SC_LOGIC_1) {
                        StorenByte(4, Addr, dataB);
                }

        }

        inline void ISS::MORPH_SH_S(data32_t Instruction)
        {
                cout << "                                       *** instruction SH is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                data32_t Addr;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();

                sc_lv<12> imm12 = (Instruction.range(31, 25), Instruction.range(11, 7));
                int32_t imm_s = sign_extend(imm12.to_uint(), 12);
                data32_t imm_se = (uint32_t)imm_s;

                cout << " register1 addr is: " << RegS1 << endl;
                cout << " register2 addr is: " << RegS2 << endl;
                cout << " imm is: " << imm_s << endl;

                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);

                WaitForCycles(ADDR_Reg);
                DO_Addition(dataA, imm_se, Addr);            

                StorenByte(2, Addr, dataB.range(15, 0));
        }

        inline void ISS::MORPH_SB_S(data32_t Instruction)
        {
                cout << "                                       *** instruction SB is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                data32_t Addr;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();

                sc_lv<12> imm12 = (Instruction.range(31, 25), Instruction.range(11, 7));
                int32_t imm_s = sign_extend(imm12.to_uint(), 12);
                data32_t imm_se = (uint32_t)imm_s;

                cout << " register1 addr is: " << RegS1 << endl;
                cout << " register2 addr is: " << RegS2 << endl;
                cout << " imm is: " << imm_s << endl;

                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);

                WaitForCycles(ADDR_Reg);
                DO_Addition(dataA, imm_se, Addr);            

                StorenByte(1, Addr, dataB.range(7, 0));
        }


        // ============================================================
        // ============================================================

        inline void ISS::MORPH_BEQ_B(data32_t Instruction)
        {
                cout << "                                       *** instruction BEQ is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();

                sc_lv<13> imm13 = (Instruction[31], Instruction[7], Instruction.range(30, 25), Instruction.range(11, 8), sc_lv<1>("0"));
                int32_t imm_s = sign_extend(imm13.to_uint(), 13);

                cout << " register1 addr is: " << RegS1 << endl;
                cout << " register2 addr is: " << RegS2 << endl;
                cout << " imm is: " << imm_s << endl;

                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);

                WaitForCycles(Timing::PC_UPDATE);
                if (dataB.to_int() == dataA.to_int())
                        PCregister = (uint32_t)PCregister.to_uint() + (uint32_t)imm_s;
                else
                        PCregister = PCregister.to_uint() + 4;
        }

        inline void ISS::MORPH_BNE_B(data32_t Instruction)
        {
                cout << "                                       *** instruction BNE is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();

                sc_lv<13> imm13 = (Instruction[31], Instruction[7], Instruction.range(30, 25), Instruction.range(11, 8), sc_lv<1>("0"));
                int32_t imm_s = sign_extend(imm13.to_uint(), 13);

                cout << " register1 addr is: " << RegS1 << endl;
                cout << " register2 addr is: " << RegS2 << endl;
                cout << " imm is: " << imm_s << endl;

                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);

                WaitForCycles(Timing::PC_UPDATE);
                if (dataB.to_int() != dataA.to_int())
                        PCregister = (uint32_t)PCregister.to_uint() + (uint32_t)imm_s;
                else
                        PCregister = PCregister.to_uint() + 4;
        }

        inline void ISS::MORPH_BLT_B(data32_t Instruction)
        {
                cout << "                                       *** instruction BLT is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();

                sc_lv<13> imm13 = (Instruction[31], Instruction[7], Instruction.range(30, 25), Instruction.range(11, 8), sc_lv<1>("0"));
                int32_t imm_s = sign_extend(imm13.to_uint(), 13);

                cout << " register1 addr is: " << RegS1 << endl;
                cout << " register2 addr is: " << RegS2 << endl;
                cout << " imm is: " << imm_s << endl;

                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);

                WaitForCycles(Timing::PC_UPDATE);
                if (dataB.to_int() > dataA.to_int())
                        PCregister = (uint32_t)PCregister.to_uint() + (uint32_t)imm_s;
                else
                        PCregister = PCregister.to_uint() + 4;
        }

        inline void ISS::MORPH_BGE_B(data32_t Instruction)
        {
                cout << "                                       *** instruction BGE is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();

                sc_lv<13> imm13 = (Instruction[31], Instruction[7], Instruction.range(30, 25), Instruction.range(11, 8), sc_lv<1>("0"));
                int32_t imm_s = sign_extend(imm13.to_uint(), 13);

                cout << " register1 addr is: " << RegS1 << endl;
                cout << " register2 addr is: " << RegS2 << endl;
                cout << " imm is: " << imm_s << endl;

                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);

                WaitForCycles(Timing::PC_UPDATE);
                if (dataB.to_int() <= dataA.to_int())
                        PCregister = (uint32_t)PCregister.to_uint() + (uint32_t)imm_s;
                else
                        PCregister = PCregister.to_uint() + 4;
        }

        inline void ISS::MORPH_BLTU_B(data32_t Instruction)
        {
                cout << "                                       *** instruction BLTU is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();

                sc_lv<13> imm13 = (Instruction[31], Instruction[7], Instruction.range(30, 25), Instruction.range(11, 8), sc_lv<1>("0"));
                int32_t imm_s = sign_extend(imm13.to_uint(), 13);

                cout << " register1 addr is: " << RegS1 << endl;
                cout << " register2 addr is: " << RegS2 << endl;
                cout << " imm is: " << imm_s << endl;

                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);

                WaitForCycles(Timing::PC_UPDATE);
                if (dataB.to_uint() > dataA.to_uint())
                        PCregister = (uint32_t)PCregister.to_uint() + (uint32_t)imm_s;
                else
                        PCregister = PCregister.to_uint() + 4;
        }

        inline void ISS::MORPH_BGEU_B(data32_t Instruction)
        {
                cout << "                                       *** instruction BGEU is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int RegS1 = Instruction.range(19, 15).to_uint();
                int RegS2 = Instruction.range(24, 20).to_uint();

                sc_lv<13> imm13 = (Instruction[31], Instruction[7], Instruction.range(30, 25), Instruction.range(11, 8), sc_lv<1>("0"));
                int32_t imm_s = sign_extend(imm13.to_uint(), 13);

                cout << " register1 addr is: " << RegS1 << endl;
                cout << " register2 addr is: " << RegS2 << endl;
                cout << " imm is: " << imm_s << endl;

                Read2RegOfRF_32(RegS1, RegS2, dataA, dataB);

                WaitForCycles(Timing::PC_UPDATE);
                if (dataB.to_uint() <= dataA.to_uint())
                        PCregister = (uint32_t)PCregister.to_uint() + (uint32_t)imm_s;
                else
                        PCregister = PCregister.to_uint() + 4;

        }

        inline void ISS::MORPH_JAL_J(data32_t Instruction)
        {
                sc_lv<21> imm20 = (Instruction[31], Instruction.range(19, 12),
                        Instruction[20], Instruction.range(30, 21),
                        sc_lv<1>("0"));

                uint32_t imm_u = imm20.to_uint();
                int32_t imm_s = (imm_u & 0x100000u)
                        ? (int32_t)(imm_u | 0xFFE00000u)
                        : (int32_t)imm_u;

                int Rd = Instruction(11, 7).to_uint();
                cout << " imm is: " << imm_s << endl;

                data32_t PC4 = PCregister.to_uint() + 4;
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(Rd, PC4);

                PCregister = (uint32_t)PCregister.to_uint() + (uint32_t)imm_s;
                cout << "PC for JAL = " << PCregister.to_uint() << endl;
        }

        inline void ISS::MORPH_JALR_J(data32_t Instruction)
        {
                cout << "                                       *** instruction JALR is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                sc_lv<12> imm12 = Instruction.range(31, 20);
                int32_t imm_s = sign_extend(imm12.to_uint(), 12);

                int Rd    = Instruction(11, 7).to_uint();
                int RegS1 = Instruction(19, 15).to_uint();
                cout << " imm is: " << imm_s << endl;

                Read1RegOfRF_32(RegS1, dataA);

                data32_t PC4 = PCregister.to_uint() + 4;
                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(Rd, PC4);

               	uint32_t target = (uint32_t)dataA.to_uint() + (uint32_t)imm_s;
                target &= ~1u;
                PCregister = target;
        }

        inline void ISS::MORPH_LUI_U(data32_t Instruction)
        {

                cout << "                                       *** instruction LUI is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                sc_lv<20> uimm20 = Instruction.range(31, 12);
                int Rd = Instruction(11, 7).to_uint();
                cout << " imm is: " << uimm20.to_uint() << endl;

                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(Rd, (data32_t)(uimm20 << 12));
        }

        inline void ISS::MORPH_AUIPC_U(data32_t Instruction)
        {
                cout << "                                       *** instruction AUIPC is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                sc_lv<20> uimm20 = Instruction.range(31, 12);
                int Rd = Instruction(11, 7).to_uint();
                cout << " imm is: " << uimm20.to_uint() << endl;

                data32_t data2write = PCregister.to_uint() + (uimm20.to_uint() << 12);

                WaitForCycles(Timing::WR_RegFILE);
                WriteReg_32(Rd, data2write);

        }




        void ISS::MORPH_MRET_I(data32_t Instruction) {
                cout << "                                       *** instruction MRET_I is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                int MPIE = 7;
                int MIE = 3;

                // Updating MIE and MIP bits of MSTATUS
                CSR[MSTATUS].value[MIE] = "1";
                CSR[MSTATUS].value[MPIE] = 0;

                // Updating USTATUS
                CSR[USTATUS].value = CSR[MSTATUS].value;



                currPrivilegeMode = (AFTAB::PrivilegeMode)(CSR[MSTATUS].value.range(12, 11).to_uint()); // MPP
                CSR[MSTATUS].value.range(12, 11) = "00"; // Setting MPP to "00" (User Mode)

                PCregister = CSR[MEPC].value;

                //CSR[UIP].value = 0; // ????
                //CSR[MIP].value = 0; // ????
        }


        void ISS::MORPH_ECALL_I(data32_t Instruction) {
                cout << "                                       *** instruction ECALL_I is executing ***" << endl;
                cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

                if (currPrivilegeMode == MACHINE)
                        ExcpType = ENV_CALL_M;
                else if (currPrivilegeMode == USER)
                        ExcpType = ENV_CALL_U;

                exceptionRaise = SC_LOGIC_1;
        }
}
#endif //MORPH_AFTAB_HPP
