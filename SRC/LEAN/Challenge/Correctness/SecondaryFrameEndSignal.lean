import Challenge.Definitions.CODE_Nes_Ppu_Registers
import Challenge.Definitions.CODE_Nes_Ppu_Timing
import Challenge.Definitions.SPEC_NesSpec_SECONDARY_SPECS_FrameEndSignal

-- statement from "PROOF/NesProofs/Specs/SecondaryFrameEndSignal.lean:8-9"
section
namespace NesProofs
/-- Writing a value with bit 7 set (end-of-frame interrupt enabled) to the PPU control register while the vertical-blank flag is set turns the PPU's NMI output on immediately. -/
theorem T_PPU_5_retrigger : NesSpec.T_PPU_5_retrigger := sorry
end NesProofs
end
