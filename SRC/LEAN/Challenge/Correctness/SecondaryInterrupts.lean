import Challenge.Definitions.CODE.Nes.Cpu.Core
import Challenge.Definitions.CODE.Nes.Cpu.Micro
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Interrupts
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.InterruptsHijack
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.InterruptsLatency
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Classes
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Core
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Prefix
import Challenge.Definitions.SPEC.NesSpec.SECONDARY_SPECS.Interrupts

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:10-11"
section
namespace NesProofs
/-- Entering an interrupt leaves bit 4 (B) of the status register unchanged and sets the I flag;
    the pushed status copy has B = 1 for BRK and, for NMI/IRQ, B equal to the register's bit 4. -/
theorem T_CPU_7_B_only_pushed : NesSpec.T_CPU_7_B_only_pushed := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:13-14"
section
namespace NesProofs
/-- In the cycle-accurate CPU model, a BRK (opcode 0) started at an instruction boundary with no
    interrupt sequence pending takes exactly 7 cycles, pushes PC + 2 and the status with B set,
    lowers SP by 3, sets I and jumps through the BRK vector ($FFFE, or $FFFA if hijacked). -/
theorem T_CPU_7_brk : NesSpec.T_CPU_7_brk := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:16-17"
section
namespace NesProofs
/-- In the cycle-accurate CPU model, once an NMI or IRQ sequence is requested at an instruction
    boundary (lines held fixed, pushes enabled), it takes exactly 7 cycles to push PC and status
    (bit 5 set), lower SP by 3, set I and load PC from that interrupt's vector. -/
theorem T_CPU_7_entry : NesSpec.T_CPU_7_entry := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:19-20"
section
namespace NesProofs
/-- In the cycle-accurate CPU model, a BRK started with an NMI already pending (or an NMI edge
    in its first cycle) still takes 7 cycles and pushes PC + 2 and the status with B set, but
    jumps through the NMI vector at $FFFA. -/
theorem T_CPU_7_hijack : NesSpec.T_CPU_7_hijack := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:22-23"
section
namespace NesProofs
/-- If the NMI line rises in cycle 2, 3 or 4 of a BRK (inactive before), the CPU model ends
    after 7 cycles having pushed PC + 2 and status with B set and jumped via $FFFA, consumes the
    NMI, and requests no further NMI while the line stays asserted. -/
theorem T_CPU_7_hijack_mid : NesSpec.T_CPU_7_hijack_mid := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:25-26"
section
namespace NesProofs
/-- In the cycle-accurate CPU model, if the IRQ poll latch is clear, the I flag is set (at
    instruction start, now and after this cycle's micro-step) and no IRQ sequence is running,
    then after one cycle the same holds: a masked IRQ is not started. -/
theorem T_CPU_7_irq_masked_core : NesSpec.T_CPU_7_irq_masked_core := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:28-29"
section
namespace NesProofs
/-- From an instruction boundary (not halted, not a JAM opcode, no reset), with an NMI edge
    latched or arriving in the first cycle and interrupt lines held fixed, the CPU model
    reaches, within 7 to 15 cycles, a boundary with I set and PC loaded from the NMI vector
    $FFFA. -/
theorem T_CPU_7_nmi_latency : NesSpec.T_CPU_7_nmi_latency := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:31-32"
section
namespace NesProofs
/-- If the NMI line rises during an instruction (starting from idle interrupt detectors, no
    reset, and no JAM opcode fetched in the window), then within the rest of that instruction
    plus 15 cycles the CPU model is at a boundary with I set and PC loaded from $FFFA. -/
theorem T_CPU_7_nmi_latency_edge : NesSpec.T_CPU_7_nmi_latency_edge := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:34-35"
section
namespace NesProofs
/-- From the middle of an ordinary instruction, with lines held fixed, no reset, an NMI edge
    latched or arriving next cycle, and no JAM opcode fetched at its end, the CPU model reaches
    within the rest of the instruction plus 15 cycles a boundary with I set and PC from $FFFA. -/
theorem T_CPU_7_nmi_latency_mid : NesSpec.T_CPU_7_nmi_latency_mid := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:37-38"
section
namespace NesProofs
/-- At an instruction boundary executing an ordinary instruction (not BRK, not JAM), with an NMI
    edge latched or arriving in the fetch cycle, no reset and lines held fixed, after 2 to 8
    cycles the CPU model is at the next boundary with the NMI sequence requested. -/
theorem T_CPU_7_nmi_taken : NesSpec.T_CPU_7_nmi_taken := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:40-41"
section
namespace NesProofs
/-- While the NMI line stays asserted at every cycle, a CPU core with no NMI edge latched, no
    NMI poll latched and no NMI sequence requested stays in that state for any number of cycles,
    so no new NMI is taken. -/
theorem hj_quiet_run : NesSpec.hj_quiet_run := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:43-44"
section
namespace NesProofs
/-- Running the processor model for a + b cycles equals running it for a cycles and then b more
    cycles with the rest of the interrupt-line schedule. -/
theorem runSched_add : NesSpec.runSched_add := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:46-47"
section
namespace NesProofs
/-- Running the processor model with an interrupt-line schedule that never changes is the same
    as running it with those fixed lines. -/
theorem runSched_const : NesSpec.runSched_const := sorry
end NesProofs
end
