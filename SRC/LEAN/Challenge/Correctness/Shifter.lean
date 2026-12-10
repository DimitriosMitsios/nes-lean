import Challenge.Definitions.CODE.Nes.Ppu.Registers
import Challenge.Definitions.CODE.Nes.Ppu.Step
import Challenge.Definitions.PROOF.NesProofs.Ppu.Shifter

-- statement from "PROOF/NesProofs/Ppu/Shifter.lean:67-67"
section
namespace Nes
namespace Ppu
namespace Proofs
open Nes.Ppu Nes.Ppu.Bg Nes.Ppu.Loopy
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem ptAddr_eq (s : State) (hi : Bool) : ptAddr s hi = ptAddrOf s.ctrl s.bgNextTile s.v hi := sorry
end Proofs
end Ppu
end Nes
end
