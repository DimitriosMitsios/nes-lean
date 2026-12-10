import Challenge.Definitions.CODE.Nes.Ppu.Sprites
import Challenge.Definitions.PROOF.NesProofs.Ppu.Shifter

-- statement from "PROOF/NesProofs/Ppu/StaticFrameBg.lean:163-164"
section
namespace Nes
namespace Ppu
namespace Proofs
open Nes.Ppu Nes.Ppu.Bg Nes.Ppu.Loopy
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem run_succ' (f : State → State) (n : Nat) (s : State) : run f (n + 1) s = run f n (f s) := sorry
end Proofs
end Ppu
end Nes
end
