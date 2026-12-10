import Challenge.Definitions.CODE_Nes_Ppu_Sprites

-- copied from "SPEC/NesSpec/Model/Ppu/Sprites.lean:7-11"
section
namespace Nes
namespace Ppu
namespace Proofs
namespace SpriteEval
open Nes.Ppu Nes.Ppu.Sprites
/-- `evalFrom d k s` runs evaluation dots `d + 1, …, d + k` (each `evalDot` on the state with
`dot` set to that dot, as `Nes.Ppu.Step` does after `advance`). -/
def evalFrom : Nat → Nat → State → State
  | _, 0, s => s
  | d, k + 1, s => evalFrom (d + 1) k (evalDot { s with dot := (d + 1).toUInt16 })
end SpriteEval
end Proofs
end Ppu
end Nes
end

-- copied from "SPEC/NesSpec/Model/Ppu/Sprites.lean:16-19"
section
namespace Nes
namespace Ppu
namespace Proofs
namespace SpriteEval
open Nes.Ppu Nes.Ppu.Sprites
/-- The whole of evaluation (dots 1–256) as `Nes.Ppu.Step` runs it on a visible line: each dot
sets `dot` and calls `evalDot`. -/
def evalLine (s : State) : State :=
  (List.range 256).foldl (fun t i => evalDot { t with dot := (i + 1).toUInt16 }) s
end SpriteEval
end Proofs
end Ppu
end Nes
end
