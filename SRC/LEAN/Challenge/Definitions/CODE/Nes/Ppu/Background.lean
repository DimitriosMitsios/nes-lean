import Challenge.Definitions.CODE.Nes.Ppu.Types

-- copied from "CODE/Nes/Ppu/Background.lean:50-51"
section
namespace Nes
namespace Ppu
namespace Bg
/-- Nametable byte address for loopy `v`: `$2000 | (v & $0FFF)`. -/
@[inline] def ntAddr (v : UInt16) : UInt16 := 0x2000 ||| (v &&& 0x0FFF)
end Bg
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Background.lean:53-59"
section
namespace Nes
namespace Ppu
namespace Bg
/-- Attribute byte address for loopy `v`:
`$23C0 | (v & $0C00) | ((v >> 4) & $38) | ((v >> 2) & $07)`. -/
@[inline] def atAddr (v : UInt16) : UInt16 :=
  let nt : UInt16 := v &&& 0x0C00
  let cy : UInt16 := (v >>> 4) &&& 0x38
  let cx : UInt16 := (v >>> 2) &&& 0x07
  0x23C0 ||| nt ||| cy ||| cx
end Bg
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Background.lean:61-66"
section
namespace Nes
namespace Ppu
namespace Bg
/-- The tile's 2-bit palette from its attribute byte: quadrant chosen by coarse Y bit 1 and
coarse X bit 1 of `v`. -/
@[inline] def atSelect (v : UInt16) (b : UInt8) : UInt8 :=
  let y : UInt16 := (v >>> 4) &&& 0x04
  let sh : UInt16 := y ||| (v &&& 0x02)
  (b >>> sh.toUInt8) &&& 0x03
end Bg
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Background.lean:68-74"
section
namespace Nes
namespace Ppu
namespace Bg
/-- Pattern address: background table (`ctrl` bit 4) + tile·16 + fine Y (+8 for the high
plane). -/
@[inline] def ptAddr (s : State) (hi : Bool) : UInt16 :=
  let tbl : UInt16 := if s.bgTable then 0x1000 else 0
  let tile : UInt16 := s.bgNextTile.toUInt16 <<< 4
  let fy : UInt16 := (s.v >>> 12) &&& 0x07
  tbl ||| tile ||| (if hi then 0x08 else 0) ||| fy
end Bg
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Background.lean:89-90"
section
namespace Nes
namespace Ppu
namespace Bg
/-- A line on which the background pipeline runs: visible (0–239) or pre-render (261). -/
@[inline] def activeLine (sl : UInt16) : Bool := sl < 240 || sl == 261
end Bg
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Background.lean:92-93"
section
namespace Nes
namespace Ppu
namespace Bg
/-- Dots of the regular 8-dot fetch cadence: 1–256 and 321–336. -/
@[inline] def fetchDot (d : UInt16) : Bool := (1 ≤ d && d ≤ 256) || (321 ≤ d && d ≤ 336)
end Bg
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Background.lean:99-111"
section
namespace Nes
namespace Ppu
open Bg
/-- The address the PPU drives for background fetches on the current dot (evaluate on the state
*before* `bgDot`). On dots 1–256 / 321–336 it is the address of the 2-dot fetch in progress
(NT, AT, PT low, PT high by phase); on dots 337–340 and 0 the nametable address. Dots 257–320
belong to the sprite fetches (the integrator uses the sprite address there), and when rendering
is off the bus holds `v` — both are the integrator's choice. -/
@[inline] def ppuAddrBg (s : State) : UInt16 :=
  let d := s.dot
  if fetchDot d then
    let p := (d - 1) &&& 7
    if p < 2 then ntAddr s.v
    else if p < 4 then atAddr s.v
    else ptAddr s (p ≥ 6)
  else ntAddr s.v
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Background.lean:115-131"
section
namespace Nes
namespace Ppu
open Bg
namespace Bg
/-- The four background shifters after this dot's shift (dots 2–257, 322–337) and reload (dots
9, 17, …, 257, 329, 337: phase 0, after the shift), packed `patLo ||| patHi << 16 |||
attrLo << 32 ||| attrHi << 48` (out of line and scalar-valued: see `bgDot`). -/
@[noinline] def shifters (s : State) : UInt64 :=
  let d := s.dot
  let p := (d - 1) &&& 7
  let sh := (2 ≤ d && d ≤ 257) || (322 ≤ d && d ≤ 337)
  let pl := if sh then s.bgPatLo <<< 1 else s.bgPatLo
  let ph := if sh then s.bgPatHi <<< 1 else s.bgPatHi
  let al := if sh then s.bgAttrLo <<< 1 else s.bgAttrLo
  let ah := if sh then s.bgAttrHi <<< 1 else s.bgAttrHi
  let rl := p == 0 && ((9 ≤ d && d ≤ 257) || d == 329 || d == 337)
  let pl := if rl then (pl &&& 0xFF00) ||| s.bgNextLo.toUInt16 else pl
  let ph := if rl then (ph &&& 0xFF00) ||| s.bgNextHi.toUInt16 else ph
  let al := if rl then (al &&& 0xFF00) ||| (if s.bgNextAttr &&& 1 != 0 then 0xFF else 0) else al
  let ah := if rl then (ah &&& 0xFF00) ||| (if s.bgNextAttr &&& 2 != 0 then 0xFF else 0) else ah
  pl.toUInt64 ||| (ph.toUInt64 <<< 16) ||| (al.toUInt64 <<< 32) ||| (ah.toUInt64 <<< 48)
end Bg
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Background.lean:133-158"
section
namespace Nes
namespace Ppu
open Bg
namespace Bg
/-- The fetch latches after this dot's fetch (first dot of each 2-dot slot; dots 337/339 are
nametable fetches) and `v` after this dot's loopy updates, packed `nextTile ||| nextAttr << 8 |||
nextLo << 16 ||| nextHi << 24 ||| v << 32`. The fetch address `ppuAddrBg s` only depends on
fields the shift/reload leave alone, and the fetch leaves `v`/`t` alone, so all three read `s`. -/
@[specialize, noinline] def fetchV (rd : UInt16 → UInt8) (s : State) : UInt64 :=
  let d := s.dot
  let p := (d - 1) &&& 7
  let base : UInt32 := s.bgNextTile.toUInt32 ||| (s.bgNextAttr.toUInt32 <<< 8) |||
    (s.bgNextLo.toUInt32 <<< 16) ||| (s.bgNextHi.toUInt32 <<< 24)
  let nx : UInt32 :=
    if fetchDot d then
      if p == 0 then (base &&& (0xFFFFFF00 : UInt32)) ||| (rd (ppuAddrBg s)).toUInt32
      else if p == 2 then
        (base &&& (0xFFFF00FF : UInt32)) ||| ((atSelect s.v (rd (ppuAddrBg s))).toUInt32 <<< 8)
      else if p == 4 then (base &&& (0xFF00FFFF : UInt32)) ||| ((rd (ppuAddrBg s)).toUInt32 <<< 16)
      else if p == 6 then (base &&& (0x00FFFFFF : UInt32)) ||| ((rd (ppuAddrBg s)).toUInt32 <<< 24)
      else base
    else if d == 337 || d == 339 then
      (base &&& (0xFFFFFF00 : UInt32)) ||| (rd (ppuAddrBg s)).toUInt32
    else base
  let v := s.v
  let v := if fetchDot d && p == 7 then Loopy.incX v else v
  let v := if d == 256 then Loopy.incY v else v
  let v := if d == 257 then Loopy.copyX v s.t else v
  let v := if s.scanline == 261 && 280 ≤ d && d ≤ 304 then Loopy.copyY v s.t else v
  nx.toUInt64 ||| (v.toUInt64 <<< 32)
end Bg
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Background.lean:162-180"
section
namespace Nes
namespace Ppu
open Bg
/-- Background work for the current `(scanline, dot)`, before the timing tick (see the module
ordering contract). `rd` reads PPU address space (`$0000`–`$3FFF`). In order: shift (dots 2–257,
322–337), reload (phase 0 of dots 9–257, 329, 337), fetch (`Bg.fetchV`), loopy updates (coarse X
at phase 7 of fetch dots, Y at 256, copy X at 257, copy Y on pre-render 280–304).

Performance shape: the branchy work is computed as packed scalars by out-of-line helpers
(`Bg.shifters`, `Bg.fetchV`) and the state is updated once, on a straight-line path, so the
compiler updates `s` in place (an update after branches lands in a join point, where Lean's
reset/reuse does not look, and allocated a fresh `State` per dot). -/
@[specialize] def bgDot (rd : UInt16 → UInt8) (s : State) : State :=
  if !(s.rendering && activeLine s.scanline) then s
  else
    let sh := Bg.shifters s
    let nx := Bg.fetchV rd s
    { s with bgPatLo := sh.toUInt16, bgPatHi := (sh >>> 16).toUInt16,
             bgAttrLo := (sh >>> 32).toUInt16, bgAttrHi := (sh >>> 48).toUInt16,
             bgNextTile := nx.toUInt8, bgNextAttr := (nx >>> 8).toUInt8,
             bgNextLo := (nx >>> 16).toUInt8, bgNextHi := (nx >>> 24).toUInt8,
             v := (nx >>> 32).toUInt16 }
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Background.lean:182-191"
section
namespace Nes
namespace Ppu
open Bg
/-- Unmasked background pixel: `attr·4 + pattern` at shifter bit `15 - x` (0 if the pattern bits
are 0). -/
@[inline] def bgPixelRaw (s : State) : UInt8 :=
  let sh : UInt16 := 15 - (s.x &&& 7).toUInt16
  let p0 := ((s.bgPatLo >>> sh) &&& 1).toUInt8
  let p1 := ((s.bgPatHi >>> sh) &&& 1).toUInt8
  let a0 := ((s.bgAttrLo >>> sh) &&& 1).toUInt8
  let a1 := ((s.bgAttrHi >>> sh) &&& 1).toUInt8
  let pat := (p1 <<< 1) ||| p0
  if pat == 0 then 0 else (a1 <<< 3) ||| (a0 <<< 2) ||| pat
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Background.lean:193-196"
section
namespace Nes
namespace Ppu
open Bg
/-- Background pixel for screen column `dot - 1` (call after `bgDot` on the same dot): the 4-bit
palette index, 0 = transparent; honours `showBg` and the left-8-pixel `bgLeft` mask. -/
@[inline] def bgPixel (s : State) : UInt8 :=
  if !s.showBg || (!s.bgLeft && s.dot ≤ 8) then 0 else bgPixelRaw s
end Ppu
end Nes
end
