import Challenge.Definitions.CODE.Nes.Cpu.Alu
import Challenge.Definitions.CODE.Nes.Cpu.Decode
import Challenge.Definitions.CODE.Nes.Cpu.Isa
import Challenge.Definitions.CODE.Nes.Cpu.Micro
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Conformance
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Decode
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Classes
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Core
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Prefix
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Stack
import Challenge.Definitions.SPEC.NesSpec.SPECS_FOR_HUMANS.Correctness.Processor

-- statement from "PROOF/NesProofs/Specs/Processor.lean:97-106"
section
namespace NesProofs
/-- Addresses are computed as on the real chip: zero-page addresses and pointers wrap within the
    first 256 bytes, indexed addresses report page crossings correctly, branches jump forward or
    backward by their offset, and the program counter wraps from $FFFF to $0000. In the
    instruction-level model, executing an instruction takes the table's cycle count plus the
    documented extra cycles for page crossings and taken branches. -/
theorem addressing_and_cycles : NesSpec.addressing_and_cycles := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Processor.lean:68-76"
section
namespace NesProofs
/-- The reference definitions of the processor's arithmetic are right: addition with carry gives
    the true sum modulo 256 and sets the carry, overflow, zero and negative flags exactly as the
    documentation says; subtraction is addition of the inverted number; comparisons set the
    flags from the difference; and shifts and rotates double, halve and undo each other as
    documented. -/
theorem arithmetic_is_correct : NesSpec.arithmetic_is_correct := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Processor.lean:16-32"
section
namespace NesProofs
/-- The emulator runs the processor cycle by cycle. Starting at an instruction boundary with no
    interrupt pending, for every kind of instruction except conditional branches (loads,
    arithmetic, stores, read-modify-write, jumps, subroutine calls and returns, interrupts,
    stack operations, and the instructions that stop the chip), running it cycle by cycle gives
    exactly the same registers, memory and cycle count as the simpler instruction-level model. A
    subroutine call needs one condition: its target's high byte is not stored in one of the two
    stack cells the call overwrites. These per-kind results, together with the same result for
    branches, give it for every instruction. -/
theorem cycle_model_matches_instruction_model : NesSpec.cycle_model_matches_instruction_model := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Processor.lean:78-83"
section
namespace NesProofs
/-- The fast versions of compare, shifts, rotates, bit test, increment and decrement that the
    emulator runs give exactly the same results as their reference definitions, for every input.
    (The same result for addition and subtraction is proved too, but with a tool this
    certificate does not count; see the README.) -/
theorem fast_arithmetic_matches_reference : NesSpec.fast_arithmetic_matches_reference := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Processor.lean:85-90"
section
namespace NesProofs
/-- Every one of the 256 instruction bytes decodes to an instruction; exactly 12 of them stop
    the processor, as on the real chip; for the official instructions the decoding table agrees
    with a second decoder that reads the bit pattern of the byte, which recognises exactly the
    official ones. -/
theorem instruction_decoding : NesSpec.instruction_decoding := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Processor.lean:92-95"
section
namespace NesProofs
/-- For all 256 instruction bytes, the cycle count in the timing table matches the documented
    formula, and the extra cycle for crossing a 256-byte page is charged exactly to the reading
    instructions with an indexed address. -/
theorem instruction_timing_table : NesSpec.instruction_timing_table := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Processor.lean:34-66"
section
namespace NesProofs
/-- 31 recorded test cases from the public SingleStepTests suite (one per instruction type:
    loads, stores, arithmetic, logic, compares, shifts, jumps, calls, stack operations,
    interrupts, flags, transfers, two unofficial instructions and a stopping instruction) give
    exactly the recorded registers, memory and cycle count in the emulator's processor model. -/
theorem reference_test_cases : NesSpec.reference_test_cases := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Processor.lean:108-111"
section
namespace NesProofs
/-- Pushing a byte on the stack and pulling it again gives back the byte and the processor
    state, and changes only that stack cell. PHA followed by PLA restores the processor apart
    from moving past both instructions and setting the zero and negative flags, in 7 cycles
    (provided the PLA instruction itself is not stored in the stack cell written). -/
theorem stack_push_pull : NesSpec.stack_push_pull := sorry
end NesProofs
end
