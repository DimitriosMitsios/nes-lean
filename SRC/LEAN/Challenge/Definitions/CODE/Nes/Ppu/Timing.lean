import Challenge.Definitions.CODE.Nes.Ppu.Types

-- copied from "CODE/Nes/Ppu/Timing.lean:58-59"
section
namespace Nes
namespace Ppu
/-- Dots per scanline. -/
def dotsPerLine : Nat := 341
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Timing.lean:60-61"
section
namespace Nes
namespace Ppu
/-- Scanlines per frame. -/
def linesPerFrame : Nat := 262
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Timing.lean:66-67"
section
namespace Nes
namespace Ppu
/-- Dots in a full frame (even frames, or rendering disabled). -/
def dotsPerFrame : Nat := dotsPerLine * linesPerFrame
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Timing.lean:71-72"
section
namespace Nes
namespace Ppu
namespace State
/-- NMI output line as seen by the CPU (`true` = asserted). The CPU latches a rising edge. -/
@[inline] def nmiLine (s : State) : Bool := s.nmiOut
end State
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Timing.lean:74-83"
section
namespace Nes
namespace Ppu
namespace State
/-- Advance `(scanline, dot, frameOdd)` by one PPU clock, with the odd-frame skip. (Out of
line: compiled on its own the common `dot + 1` update is in place; inlined into `Ppu.dot` it
landed in a join point and allocated a fresh `State` per dot.) -/
@[noinline] def advance (s : State) : State :=
  if s.dot == 339 && s.scanline == 261 && s.frameOdd && s.renderLatch then
    { s with dot := 0, scanline := 0, frameOdd := !s.frameOdd }
  else if s.dot == 340 then
    if s.scanline == 261 then { s with dot := 0, scanline := 0, frameOdd := !s.frameOdd }
    else { s with dot := 0, scanline := s.scanline + 1 }
  else { s with dot := s.dot + 1 }
end State
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Timing.lean:85-97"
section
namespace Nes
namespace Ppu
namespace State
/-- Timing events of the dot `(scanline, dot)` just reached. -/
@[inline] def dotEvents (s : State) : State :=
  if s.dot == 1 then
    if s.scanline == 241 then
      if s.suppressVbl then
        { s with suppressVbl := false, frameReady := true, emphasis := s.mask >>> 5 }
      else
        { s with status := s.status ||| 0x80, nmiOut := s.nmiEnable, suppressVbl := false,
                 frameReady := true, emphasis := s.mask >>> 5 }
    else if s.scanline == 261 then
      { s with status := s.status &&& 0x1F, nmiOut := false }
    else s
  else s
end State
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Timing.lean:99-104"
section
namespace Nes
namespace Ppu
namespace State
/-- One PPU clock of timing. `Nes.Ppu.Step` composes the rendering work between the two halves:
`dotEvents (render (advance s))`, where `render` runs the background / sprite per-dot
functions for the new `(scanline, dot)` (note the odd-frame skip means `(261, 340)` is never
executed on such frames). -/
@[inline] def tick (s : State) : State :=
  dotEvents (advance s)
end State
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Timing.lean:106-109"
section
namespace Nes
namespace Ppu
namespace State
/-- `tick` applied `n` times (spec / proof helper; not for the hot path). -/
def ticks : Nat → State → State
  | 0, s => s
  | n + 1, s => ticks n (tick s)
end State
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Timing.lean:113-114"
section
namespace Nes
namespace Ppu
/-- CPU cycles per frame of `dotsPerFrame` dots (3 dots per CPU cycle on NTSC): `29780 + 2/3`. -/
def cpuCyclesPerFrame : Rat := (dotsPerFrame : Rat) / 3
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Timing.lean:116-117"
section
namespace Nes
namespace Ppu
/-- NTSC PPU clock in Hz: master clock `236.25 MHz / 11` divided by 4. -/
def ppuHz : Rat := 236250000 / 44
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Timing.lean:119-120"
section
namespace Nes
namespace Ppu
/-- Average NTSC frame rate with rendering enabled (frames alternate 89342 / 89341 dots). -/
def frameRate : Rat := ppuHz / (178683 / 2)
end Ppu
end Nes
end
