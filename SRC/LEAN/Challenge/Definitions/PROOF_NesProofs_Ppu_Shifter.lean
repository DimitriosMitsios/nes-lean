import Challenge.Definitions.CODE_Nes_Ppu_Registers
import Challenge.Definitions.CODE_Nes_Ppu_Step

-- copied from "PROOF/NesProofs/Ppu/Shifter.lean:55-58"
section
namespace Nes
namespace Ppu
namespace Proofs
open Nes.Ppu Nes.Ppu.Bg Nes.Ppu.Loopy
/-- Pattern address of plane `hi` of tile `tile` at fine Y of `v` (ctrl bit 4 = table). -/
@[inline] def ptAddrOf (ctrl tile : UInt8) (v : UInt16) (hi : Bool) : UInt16 :=
  let tbl : UInt16 := if ctrl &&& 0x10 != 0 then 0x1000 else 0
  tbl ||| (tile.toUInt16 <<< 4) ||| (if hi then (0x08 : UInt16) else 0) ||| ((v >>> 12) &&& 0x07)
end Proofs
end Ppu
end Nes
end

-- copied from "PROOF/NesProofs/Ppu/Shifter.lean:407-410"
section
namespace Nes
namespace Ppu
namespace Proofs
open Nes.Ppu Nes.Ppu.Bg Nes.Ppu.Loopy
/-- `f` applied `n` times. -/
def run (f : State → State) : Nat → State → State
  | 0, s => s
  | n + 1, s => f (run f n s)
end Proofs
end Ppu
end Nes
end
