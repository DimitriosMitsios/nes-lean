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
/-- The sound frame sequencer clocks the sound units at the documented cycles in both its 4-step
    and 5-step modes, repeats exactly, raises and clears its interrupt as documented, and
    restarts promptly when the mode register is written. -/
theorem frame_sequencer : NesSpec.frame_sequencer := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Sound.lean:36-46"
section
namespace NesProofs
/-- Mixing the channels follows the documented formula: turning any channel up never makes the
    output quieter, and the emulator's mixing tables match the exact formula to within half a
    16-bit step for the tone channels and 0.013 for the others. -/
theorem mixing : NesSpec.mixing := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Sound.lean:11-17"
section
namespace NesProofs
/-- The sample (DMC) channel reads its sample as on the real chip: it reads exactly the
    programmed number of bytes, wraps its address from $FFFF to $8000, restarts or stops (with
    an optional interrupt) at the end, and pauses the processor for 2 to 4 cycles for each byte
    fetched, depending on what the processor is doing, as documented. -/
theorem sample_channel : NesSpec.sample_channel := sorry
end NesProofs
end
