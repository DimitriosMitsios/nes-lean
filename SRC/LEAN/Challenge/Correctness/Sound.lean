import Challenge.Definitions.CODE.Nes.Apu.Dmc
import Challenge.Definitions.CODE.Nes.Apu.FrameCounter
import Challenge.Definitions.CODE.Nes.Apu.Mixer
import Challenge.Definitions.CODE.Nes.Apu.Units
import Challenge.Definitions.SPEC.NesSpec.Model.Apu.Dmc
import Challenge.Definitions.SPEC.NesSpec.Model.Apu.FrameCounter
import Challenge.Definitions.SPEC.NesSpec.Model.Apu.Mixer
import Challenge.Definitions.SPEC.NesSpec.SPECS_FOR_HUMANS.Correctness.Sound

-- statement from "PROOF/NesProofs/Specs/Sound.lean:19-24"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem frame_sequencer : NesSpec.frame_sequencer := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Sound.lean:36-46"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem mixing : NesSpec.mixing := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Sound.lean:11-17"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem sample_channel : NesSpec.sample_channel := sorry
end NesProofs
end
