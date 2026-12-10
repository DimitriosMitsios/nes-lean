import Challenge.Definitions.CODE.Nes.Ppu.Timing

-- statement from "PROOF/NesProofs/Ppu/Timing.lean:139-144"
section
namespace Nes
namespace Ppu
namespace Proofs
open Nes.Ppu Nes.Ppu.State
/-- Advancing the PPU model by any number of dots leaves its mask and control registers
    unchanged. -/
theorem ticks_rendering (k : Nat) (s : State) :
    (ticks k s).mask = s.mask ∧ (ticks k s).ctrl = s.ctrl := sorry
end Proofs
end Ppu
end Nes
end
