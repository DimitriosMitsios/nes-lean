import Challenge.Definitions.CODE_Nes_Ppu_Sprites
import Challenge.Definitions.PROOF_NesProofs_Ppu_Shifter

-- statement from "PROOF/NesProofs/Ppu/StaticFrameBg.lean:163-164"
section
namespace Nes
namespace Ppu
namespace Proofs
open Nes.Ppu Nes.Ppu.Bg Nes.Ppu.Loopy
/-- Applying a PPU state update n + 1 times equals applying it once and then n more times. -/
theorem run_succ' (f : State → State) (n : Nat) (s : State) : run f (n + 1) s = run f n (f s) := sorry
end Proofs
end Ppu
end Nes
end
