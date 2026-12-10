import Challenge.Definitions.PROOF.NesProofs.System.Clock
import Challenge.Definitions.SPEC.NesSpec.Model.System.Dma
import Challenge.Definitions.SPEC.NesSpec.SECONDARY_SPECS.SpriteCopy

-- statement from "PROOF/NesProofs/Specs/SecondarySpriteCopy.lean:8-9"
section
namespace NesProofs
/-- A sprite-memory copy started from page p runs for exactly 513 cycles (514 if started on an
    odd cycle), whatever the memory returns, then stops, having copied the 256 bytes of page p
    into sprite memory from the sprite-memory address (wrapping), which ends unchanged. -/
theorem T_SYS_2_machine : NesSpec.T_SYS_2_machine := sorry
end NesProofs
end
