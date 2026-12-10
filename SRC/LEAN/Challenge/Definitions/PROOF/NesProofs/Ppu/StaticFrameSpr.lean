import Challenge.Definitions.CODE.Nes.Ppu.Registers
import Challenge.Definitions.CODE.Nes.Ppu.Sprites
import Challenge.Definitions.CODE.Nes.Ppu.Step
import Challenge.Definitions.CODE.Nes.Ppu.Timing
import Challenge.Definitions.PROOF.NesProofs.Ppu.Shifter
import Challenge.Definitions.SPEC.NesSpec.Model.Ppu.Sprites

-- copied from "PROOF/NesProofs/Ppu/StaticFrameSpr.lean:420-434"
section
namespace Nes
namespace Ppu
namespace Proofs
namespace StaticSpr
open Nes.Ppu Nes.Ppu.Sprites Nes.Ppu.Proofs Nes.Ppu.Proofs.SpriteEval
/-- The fields the sprite fetch reads or writes, other than `dot`. -/
structure SprEq (a b : State) : Prop where
  scanline : b.scanline = a.scanline
  ctrl : b.ctrl = a.ctrl
  secOam : b.secOam = a.secOam
  evalSec : b.evalSec = a.evalSec
  spr0Next : b.spr0Next = a.spr0Next
  mask : b.mask = a.mask
  oam : b.oam = a.oam
  sprCount : b.sprCount = a.sprCount
  spr0Line : b.spr0Line = a.spr0Line
  sprAttr : b.sprAttr = a.sprAttr
  sprX : b.sprX = a.sprX
  sprPatLo : b.sprPatLo = a.sprPatLo
  sprPatHi : b.sprPatHi = a.sprPatHi
end StaticSpr
end Proofs
end Ppu
end Nes
end

-- copied from "PROOF/NesProofs/Ppu/StaticFrameSpr.lean:630-642"
section
namespace Nes
namespace Ppu
namespace Proofs
namespace StaticSpr
open Nes.Ppu Nes.Ppu.Sprites Nes.Ppu.Proofs Nes.Ppu.Proofs.SpriteEval
/-- Low-plane pattern address of a sprite with top byte `y`, tile `tile`, attribute `attr` for
the line after `L` (`ctrl` gives the height and the 8×8 table): the body of `patAddr`. -/
def sprAddr (c : UInt8) (L : UInt16) (y tile attr : UInt8) : UInt16 :=
  let tile := tile.toUInt16
  let h : UInt16 := if c &&& 0x20 != 0 then 16 else 8
  let row : UInt16 := (L - y.toUInt16) &&& (h - 1)
  let row : UInt16 := if attr &&& 0x80 != 0 then h - 1 - row else row
  if c &&& 0x20 != 0 then
    let bank : UInt16 := (tile &&& (1 : UInt16)) <<< (12 : UInt16)
    let t2 : UInt16 := (tile &&& (0xFE : UInt16)) + (row >>> (3 : UInt16))
    bank + (t2 <<< 4) + (row &&& 7)
  else
    (if c &&& 0x08 != 0 then (0x1000 : UInt16) else 0) + (tile <<< 4) + row
end StaticSpr
end Proofs
end Ppu
end Nes
end
