import Challenge.Definitions.CODE_Nes_Ppu_Background
import Challenge.Definitions.CODE_Nes_Ppu_Registers
import Challenge.Definitions.CODE_Nes_Ppu_Render
import Challenge.Definitions.CODE_Nes_Ppu_Sprites
import Challenge.Definitions.CODE_Nes_Ppu_Timing

-- copied from "CODE/Nes/Ppu/Step.lean:45-49"
section
namespace Nes
namespace Ppu
open Nes.Ppu.Bg
/-- Address on the PPU bus for the dot `s` is at (state before the background work). -/
@[inline] def busAddr (s : State) : UInt16 :=
  if s.rendering && activeLine s.scanline then
    if 257 ≤ s.dot && s.dot ≤ 320 then Sprites.ppuAddrSprite s else ppuAddrBg s
  else s.vramAddr
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Step.lean:51-61"
section
namespace Nes
namespace Ppu
open Nes.Ppu.Bg
/-- Rendering work of the dot `s` is at (steps 2–6 of the module doc). -/
@[specialize] def render (rd : UInt16 → UInt8) (palRd : UInt8 → UInt8) (s : State) : State :=
  let s := { s with a12 := busAddr s &&& 0x1000 != 0 }
  if s.rendering then
    let s := bgDot rd s
    let bgPx := bgPixel s
    let s := if s.scanline < 240 then Sprites.evalDot s else s
    let s := if activeLine s.scanline then Sprites.fetchDot rd s else s
    Render.pixel palRd bgPx s
  else
    Render.pixel palRd 0 s
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Step.lean:63-66"
section
namespace Nes
namespace Ppu
open Nes.Ppu.Bg
/-- One PPU clock. -/
@[specialize] def dot (rd : UInt16 → UInt8) (palRd : UInt8 → UInt8) (s : State) : State :=
  let s := State.dotEvents (render rd palRd s.advance)
  if s.scanline == 261 && s.dot == 338 then { s with renderLatch := s.rendering } else s
end Ppu
end Nes
end
