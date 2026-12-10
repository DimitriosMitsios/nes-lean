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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem addressing_and_cycles : NesSpec.addressing_and_cycles := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Processor.lean:68-76"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem arithmetic_is_correct : NesSpec.arithmetic_is_correct := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Processor.lean:16-32"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem cycle_model_matches_instruction_model : NesSpec.cycle_model_matches_instruction_model := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Processor.lean:78-83"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem fast_arithmetic_matches_reference : NesSpec.fast_arithmetic_matches_reference := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Processor.lean:85-90"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem instruction_decoding : NesSpec.instruction_decoding := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Processor.lean:92-95"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem instruction_timing_table : NesSpec.instruction_timing_table := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Processor.lean:34-66"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem reference_test_cases : NesSpec.reference_test_cases := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Processor.lean:108-111"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem stack_push_pull : NesSpec.stack_push_pull := sorry
end NesProofs
end
