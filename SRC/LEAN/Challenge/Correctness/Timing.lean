import Challenge.Definitions.CODE.Nes.Ppu.Timing

-- statement from "PROOF/NesProofs/Ppu/Timing.lean:139-144"
section
namespace Nes
namespace Ppu
namespace Proofs
open Nes.Ppu Nes.Ppu.State
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem ticks_rendering (k : Nat) (s : State) :
    (ticks k s).mask = s.mask ∧ (ticks k s).ctrl = s.ctrl := sorry
end Proofs
end Ppu
end Nes
end
