#ifndef INTERRUPT_AFTAB_HPP
#define INTERRUPT_AFTAB_HPP

#include "iss.hpp"

namespace AFTAB {
 
    using namespace sc_dt;

    using addr32_t = sc_lv<32>;
    using data32_t = sc_lv<32>;

    inline void ISS::handleInterrupt(AFTAB::InterruptType type)
    {

        AFTAB::InterruptSignature Interrupt = IntrTable[type];

        cout << "					*** Interrupt " << Interrupt.name << " is being handled * **" << endl;
        cout << "------------------------------------------------------------------------------------------------------------------------" << endl;

        int XPIE = 4;   // 4 or 7 based on privilegeMode
        int XIE = 0;    // 0 or 3 based on privilegeMode


        // Check DELEGATION
        AFTAB::PrivilegeMode delegationMode = MACHINE;        // Default = M-mode
        if (CSR[MIDELEG].value[type].to_bool())
            delegationMode = USER;

        AFTAB::CSR_Address XCAUSE = LastCSR, XEPC = LastCSR, XTVEC;
        if (delegationMode == MACHINE) {
            XCAUSE = MCAUSE;
            XTVEC = MTVEC;
            XEPC = MEPC;
            XPIE = 7;
            XIE = 3;
        }
        else if (delegationMode == USER) {
            XCAUSE = UCAUSE;
            XEPC = UEPC;
            XTVEC = UTVEC;
            XPIE = 4;
            XIE = 0;
        }


        // Update UIP CSR because Interrupts are only written in MIP CSR. 
        CSR[UIP].value = CSR[MIP].value;

        // Update XCAUSE
        CSR[XCAUSE].value = ("1", (sc_lv<31>) type);

        // Updating XPEC
        CSR[XEPC].value = PCregister;


        // TVEC
        if (CSR[XTVEC].value.range(1, 0) == "00")
            PCregister = CSR[XTVEC].value;
        else if (CSR[XTVEC].value.range(1, 0) == "01")
            PCregister = CSR[XTVEC].value.range(31, 2).to_uint() + (CSR[XCAUSE].value[31], (CSR[XCAUSE].value.range(4, 0) << 2)).to_uint();




        CSR[MSTATUS].value[XPIE] = CSR[MSTATUS].value[XIE];
        CSR[MSTATUS].value[XIE] = 0;
        CSR[USTATUS].value = CSR[MSTATUS].value;

        // CSR[MTVAL].value = 0; // needed to get updated ???



        CSR[MSTATUS].value.range(12, 11) = currPrivilegeMode; // MPP
        // Update privilege mode
        currPrivilegeMode = delegationMode;




        interruptRaise = SC_LOGIC_0; // Correct place ???

        cout << "                             ### Interrupt Handling finished at cycle: " <<
            sc_time_stamp().to_double() / 5 / 1000 << " ###" << endl;
    }


    void ISS::pendingInterrupt()
    {
        while (true) {

            wait();

            // Store Interrupts in MIP CSR every cycle
            if (interruptRaise == SC_LOGIC_0) {
                CSR[MIP].value = (reservedInterruptSignals.read(), "0000", interruptSignals.read()[5], "00",
                    interruptSignals.read()[4], interruptSignals.read()[3], "00", interruptSignals.read()[2],
                    interruptSignals.read()[1], "00", interruptSignals.read()[0]);

            }
            if (interruptSignals.read()[5] == "1" || interruptSignals.read()[1] == "1") {
            cout << "[DEBUG pendingInterrupt] "
                 << "interruptSignals=" << interruptSignals.read() 
                 << " MIP[11]=" << CSR[MIP].value[11]
                 << " MIE[11]=" << CSR[MIE].value[11]
                 << " MSTATUS[3]=" << CSR[MSTATUS].value[3]
                 << " currPriv=" << currPrivilegeMode
                 << " interruptRaise=" << interruptRaise
                 << endl;
        }

            // Issuing Interrupts based on their priority
            if ((currPrivilegeMode == USER || (currPrivilegeMode == MACHINE && CSR[MSTATUS].value[3] == "1"))
                && (CSR[MIP].value[11] == "1" && CSR[MIE].value[11] == "1")
                )
            {
                interruptRaise = SC_LOGIC_1;
                IntrType = MACHINE_EXT;
            }

            else if ((currPrivilegeMode == USER || (currPrivilegeMode == MACHINE && CSR[MSTATUS].value[3] == "1"))
                && (CSR[MIP].value[3] == "1" && CSR[MIE].value[3] == "1")
                )
            {
                interruptRaise = SC_LOGIC_1;
                IntrType = MACHINE_SW;
            }

            else if ((currPrivilegeMode == USER || (currPrivilegeMode == MACHINE && CSR[MSTATUS].value[3] == "1"))
                && (CSR[MIP].value[7] == "1" && CSR[MIE].value[7] == "1")
                )
            {
                interruptRaise = SC_LOGIC_1;
                IntrType = MACHINE_TIMER;
            }
            else if ((currPrivilegeMode == USER && CSR[MSTATUS].value[0] == "1")
                && (CSR[MIP].value[8] == "1" && CSR[MIE].value[8] == "1")
                )
            {
                interruptRaise = SC_LOGIC_1;
                IntrType = USER_EXT;
            }
            else if ((currPrivilegeMode == USER && CSR[MSTATUS].value[0] == "1")
                && (CSR[MIP].value[0] == "1" && CSR[MIE].value[0] == "1")
                )
            {
                interruptRaise = SC_LOGIC_1;
                IntrType = USER_SW;
            }
            else if ((currPrivilegeMode == USER && CSR[MSTATUS].value[0] == "1")
                && (CSR[MIP].value[4] == "1" && CSR[MIE].value[4] == "1")
                )
            {
                interruptRaise = SC_LOGIC_1;
                IntrType = USER_TIMER;
            }
            else if (((CSR[MIP].value.range(31, 16) & CSR[MIE].value.range(31, 16)).to_uint() > 0)
                && (CSR[MSTATUS].value[3] == "1")
                )
            {
                interruptRaise = SC_LOGIC_1;
                IntrType = MACHINE_EXT;
            }


            interruptProcessing = interruptRaise; // ???
            wait(SC_ZERO_TIME);
        }
    }

}

#endif // INTERRUPT_AFTAB_HPP