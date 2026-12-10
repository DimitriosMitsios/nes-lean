import Challenge.Definitions.CODE_Nes_Ppu_Registers
import Challenge.Definitions.CODE_Nes_Ppu_Step
import Challenge.Definitions.PROOF_NesProofs_Ppu_Shifter

-- statement from "PROOF/NesProofs/Ppu/Shifter.lean:67-67"
section
namespace Nes
namespace Ppu
namespace Proofs
open Nes.Ppu Nes.Ppu.Bg Nes.Ppu.Loopy
/-- The background pattern address the PPU model computes equals the same formula evaluated on the control register, the next tile number and the VRAM address register v (pattern table, tile times 16, plane, fine Y). -/
theorem ptAddr_eq (s : State) (hi : Bool) : ptAddr s hi = ptAddrOf s.ctrl s.bgNextTile s.v hi := sorry
end Proofs
end Ppu
end Nes
end
