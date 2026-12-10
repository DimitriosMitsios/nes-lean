import Challenge.Definitions.CODE.Nes.Cpu.Micro
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Core
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Prefix
import Challenge.Definitions.SPEC.NesSpec.SECONDARY_SPECS.CycleAccurateProcessor

-- statement from "PROOF/NesProofs/Specs/SecondaryCycleAccurateProcessor.lean:8-9"
section
namespace NesProofs
/-- For every addressing mode, the cycle-by-cycle CPU model runs the operand-fetch phase in the
    documented number of cycles without changing memory, advances PC past the operand and
    produces the same address and page-crossing flag as the instruction-level model. -/
theorem prefix_spec : NesSpec.prefix_spec := sorry
end NesProofs
end
