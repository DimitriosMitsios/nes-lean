import Challenge.Definitions.CODE_Nes_Cpu_Micro
import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_Refinement_Core
import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_Refinement_Prefix
import Challenge.Definitions.SPEC_NesSpec_SECONDARY_SPECS_CycleAccurateProcessor

-- statement from "PROOF/NesProofs/Specs/SecondaryCycleAccurateProcessor.lean:8-9"
section
namespace NesProofs
/-- For every addressing mode, the cycle-by-cycle CPU model runs the operand-fetch phase in the documented number of cycles without changing memory, advances PC past the operand and produces the same address and page-crossing flag as the instruction-level model. -/
theorem prefix_spec : NesSpec.prefix_spec := sorry
end NesProofs
end
