import Challenge.Definitions.CODE.Nes.Ppu.Sprites
import Challenge.Definitions.SPEC.NesSpec.Model.Ppu.Sprites
import Challenge.Definitions.SPEC.NesSpec.SECONDARY_SPECS.Sprites

-- statement from "PROOF/NesProofs/Specs/SecondarySprites.lean:8-9"
section
namespace NesProofs
/-- During sprite evaluation, starting at dot 0 with a 32-byte secondary sprite memory, the
    first k dots (k up to 64) change only the dot counter and secondary sprite memory, which
    stays 32 bytes long with its first k/2 bytes set to $FF. -/
theorem clear_phase : NesSpec.clear_phase := sorry
end NesProofs
end
