import Challenge.Definitions.CODE.Nes.Bus.Map
import Challenge.Definitions.CODE.Nes.Ppu.Registers
import Challenge.Definitions.CODE.Nes.Ppu.Sprites
import Challenge.Definitions.CODE.Nes.Ppu.Step
import Challenge.Definitions.CODE.Nes.Ppu.Timing
import Challenge.Definitions.SPEC.NesSpec.Model.Ppu.Sprites
import Challenge.Definitions.SPEC.NesSpec.SPECS_FOR_HUMANS.Correctness.Picture

-- statement from "PROOF/NesProofs/Specs/Picture.lean:30-35"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem frame_end_interrupt : NesSpec.frame_end_interrupt := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Picture.lean:12-19"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem frame_timing : NesSpec.frame_timing := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Picture.lean:37-40"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem sprite_selection : NesSpec.sprite_selection := sorry
end NesProofs
end
