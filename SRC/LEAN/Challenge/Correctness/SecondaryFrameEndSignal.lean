import Challenge.Definitions.CODE.Nes.Ppu.Registers
import Challenge.Definitions.CODE.Nes.Ppu.Timing
import Challenge.Definitions.SPEC.NesSpec.SECONDARY_SPECS.FrameEndSignal

-- statement from "PROOF/NesProofs/Specs/SecondaryFrameEndSignal.lean:8-9"
section
namespace NesProofs
/-- Writing a value with bit 7 set (end-of-frame interrupt enabled) to the PPU control register
    while the vertical-blank flag is set turns the PPU's NMI output on immediately. -/
theorem T_PPU_5_retrigger : NesSpec.T_PPU_5_retrigger := sorry
end NesProofs
end
