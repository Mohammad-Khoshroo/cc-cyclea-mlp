#ifndef INTR_TABLE_AFTAB_HPP
#define INTR_TABLE_AFTAB_HPP

#include <systemc.h>
#include <string>

using namespace sc_dt;

using addr32_t = sc_lv<32>;
using data32_t = sc_lv<32>;

namespace AFTAB {

    // AFTAB Exception Code of Interrupts = int (InterruptType)
    enum InterruptType {

        USER_SW = 0,
        MACHINE_SW = 3,
        USER_TIMER = 4,
        MACHINE_TIMER = 7,
        USER_EXT = 8,
        MACHINE_EXT = 11,

        INTERRUPT_LAST  // it's just for save the number of instructions
                        // not important

    };

    struct InterruptSignature {

        std::string name;
        // data32_t MTVAL;

    };

    using InterruptTABLE = std::unordered_map<InterruptType, InterruptSignature>;

    inline void INSERT_InterruptSignature(
        InterruptTABLE& table,
        InterruptType type,
        std::string Interrupt_Name)
    {
        table[type].name = Interrupt_Name;
    }

    inline void  setIntrTABLE(InterruptTABLE& table) {

        INSERT_InterruptSignature(table, USER_SW, "User Software Interrupt");

        INSERT_InterruptSignature(table, MACHINE_SW, "Machine Software Interrupt");

        INSERT_InterruptSignature(table, USER_TIMER, "User Timer Interrupt");

        INSERT_InterruptSignature(table, MACHINE_TIMER, "Machine Timer Interrupt");

        INSERT_InterruptSignature(table, USER_EXT, "User External Interrupt");

        INSERT_InterruptSignature(table, MACHINE_EXT, "Machine External Interrupt");

    }
}

#endif // INTR_TABLE_AFTAB_HPP