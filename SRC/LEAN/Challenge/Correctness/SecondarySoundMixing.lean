import Challenge.Definitions.CODE_Nes_Apu_Mixer
import Challenge.Definitions.SPEC_NesSpec_Model_Apu_Mixer
import Challenge.Definitions.SPEC_NesSpec_SECONDARY_SPECS_SoundMixing

-- statement from "PROOF/NesProofs/Specs/SecondarySoundMixing.lean:8-9"
section
namespace NesProofs
/-- With every sound channel at its maximum level (pulses, triangle and noise at 15, DMC at 127), the mixer output equals 591703959257554691 / 591704343376070600, which is at most 1. -/
theorem T_APU_2_max : NesSpec.T_APU_2_max := sorry
end NesProofs
end
