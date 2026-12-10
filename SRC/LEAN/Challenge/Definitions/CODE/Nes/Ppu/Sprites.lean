import Challenge.Definitions.CODE.Nes.Ppu.Types

-- copied from "CODE/Nes/Ppu/Sprites.lean:63-64"
section
namespace Nes
namespace Ppu
namespace Sprites
open Nes.Ppu
/-- Sprite with top byte `y` covers line `line` for height `h`. -/
def inRangeSpec (y : UInt8) (line h : Nat) : Bool := y.toNat ≤ line && line < y.toNat + h
end Sprites
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Sprites.lean:66-68"
section
namespace Nes
namespace Ppu
namespace Sprites
open Nes.Ppu
/-- The overflow flag from the hardware's diagonal walk after the 8th hit at index `k`. -/
def overflowSpec (oam : ByteArray) (line h k : Nat) : Bool :=
  (List.range (64 - (k + 1))).any fun j => inRangeSpec (getByte oam (4 * (k + 1 + j) + j % 4)) line h
end Sprites
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Sprites.lean:70-77"
section
namespace Nes
namespace Ppu
namespace Sprites
open Nes.Ppu
/-- Declarative sprite evaluation: the selected OAM indices (first ≤ 8 in-range sprites, in
OAM order) and the sprite-overflow flag as the buggy hardware computes it. -/
def evalSpec (oam : ByteArray) (line h : Nat) : List Nat × Bool :=
  let hits := (List.range 64).filter fun n => inRangeSpec (getByte oam (4 * n)) line h
  let ovf := match hits[7]? with
    | none => false
    | some k => overflowSpec oam line h k
  (hits.take 8, ovf)
end Sprites
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Sprites.lean:81-82"
section
namespace Nes
namespace Ppu
namespace Sprites
open Nes.Ppu
/-- Sprite height: 16 in 8×16 mode, else 8. -/
@[inline] def height (s : State) : UInt16 := if s.sprTall then 16 else 8
end Sprites
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Sprites.lean:84-87"
section
namespace Nes
namespace Ppu
namespace Sprites
open Nes.Ppu
/-- Fast in-range test on the line `line` (0–239). -/
@[inline] def inRange (y : UInt8) (line h : UInt16) : Bool :=
  let y16 := y.toUInt16
  y16 ≤ line && line - y16 < h
end Sprites
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Sprites.lean:89-95"
section
namespace Nes
namespace Ppu
namespace Sprites
open Nes.Ppu
/-- Pack the evaluation registers and one secondary-OAM store (index `i` < 32, value `b`) for
`evalDot`: `n | m << 8 | sec << 16 | latch << 24 | status << 32 | i << 40 | b << 48 |
spr0 << 56`. -/
@[inline] def packEval (n m sec latch status : UInt8) (spr0 : Bool) (i b : UInt8) : UInt64 :=
  n.toUInt64 ||| (m.toUInt64 <<< 8) ||| (sec.toUInt64 <<< 16) ||| (latch.toUInt64 <<< 24) |||
    (status.toUInt64 <<< 32) ||| ((i &&& 0x1F).toUInt64 <<< 40) ||| (b.toUInt64 <<< 48) |||
    ((if spr0 then 1 else 0 : UInt64) <<< 56)
end Sprites
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Sprites.lean:97-119"
section
namespace Nes
namespace Ppu
namespace Sprites
open Nes.Ppu
/-- One even-dot evaluation action on the latched byte (dots 66, 68, …, 256), as `packEval`:
with secondary OAM not full the latched byte is copied to `secOam[evalSec]` (and kept if it is
a hit or a later byte of a hit), else the hardware's overflow walk. Without a store the packed
store rewrites `secOam[0]` with its own value. -/
@[inline] def evalAct (s : State) : UInt64 :=
  let n := s.evalN
  let m := s.evalM
  let b := s.evalLatch
  let keep := packEval n m s.evalSec b s.status s.spr0Next 0 (getByte s.secOam 0)
  if n ≥ 64 then keep else
  let hit := inRange b s.scanline (height s)
  if s.evalSec < 32 then
    if m == 0 && !hit then
      packEval (n + 1) m s.evalSec b s.status s.spr0Next s.evalSec b
    else
      let spr0 := s.spr0Next || (m == 0 && n == 0)
      let m' := m + 1
      if m' == 4 then packEval (n + 1) 0 (s.evalSec + 1) b s.status spr0 s.evalSec b
      else packEval n m' (s.evalSec + 1) b s.status spr0 s.evalSec b
  else if hit then
    packEval 64 m s.evalSec b (s.status ||| 0x20) s.spr0Next 0 (getByte s.secOam 0)
  else
    packEval (n + 1) ((m + 1) &&& 3) s.evalSec b s.status s.spr0Next 0 (getByte s.secOam 0)
end Sprites
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Sprites.lean:121-138"
section
namespace Nes
namespace Ppu
namespace Sprites
open Nes.Ppu
/-- The scalar effect of evaluation dot `dot` (1–256), as `packEval`: dots 2, 4, …, 64 clear
`secOam[dot/2 - 1]` to `$FF`; odd dots from 65 latch `oam[4·evalN + evalM]` (dot 65 first
resets `evalN evalM evalSec spr0Next`); even dots from 66 run `evalAct`. -/
@[noinline] def evalStep (s : State) : UInt64 :=
  let d := s.dot
  if d ≤ 64 then
    if d &&& 1 == 0 then
      packEval s.evalN s.evalM s.evalSec s.evalLatch s.status s.spr0Next (d / 2 - 1).toUInt8 0xFF
    else
      packEval s.evalN s.evalM s.evalSec s.evalLatch s.status s.spr0Next 0 (getByte s.secOam 0)
  else if d &&& 1 == 1 then
    let first := d == 65
    let n := if first then 0 else s.evalN
    let m := if first then 0 else s.evalM
    let sec := if first then 0 else s.evalSec
    let spr0 := if first then false else s.spr0Next
    packEval n m sec (getByte s.oam (4 * n.toNat + m.toNat)) s.status spr0 0 (getByte s.secOam 0)
  else evalAct s
end Sprites
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Sprites.lean:140-152"
section
namespace Nes
namespace Ppu
namespace Sprites
open Nes.Ppu
/-- Sprite evaluation work for the current `dot` (1–256) of a visible line. Call before the
timing tick advances `dot`, only when rendering is enabled. Out of line, with the branchy part in
`evalStep` (packed scalars) and one straight-line update, so the state is updated in place (an
update after branches lands in a join point, where Lean's reset/reuse does not look). -/
@[noinline] def evalDot (s : State) : State :=
  let d := s.dot
  if d == 0 || d > 256 then s
  else
    let r := evalStep s
    { s with secOam := s.secOam.set! ((r >>> 40) &&& 0x1F).toNat (r >>> 48).toUInt8,
             evalN := r.toUInt8, evalM := (r >>> 8).toUInt8, evalSec := (r >>> 16).toUInt8,
             evalLatch := (r >>> 24).toUInt8, status := (r >>> 32).toUInt8,
             spr0Next := (r >>> 56) &&& 1 != 0 }
end Sprites
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Sprites.lean:156-160"
section
namespace Nes
namespace Ppu
namespace Sprites
open Nes.Ppu
/-- Reverse the bits of a byte (horizontal flip). -/
@[inline] def rev8 (b : UInt8) : UInt8 :=
  let b := ((b &&& 0xF0) >>> 4) ||| ((b &&& 0x0F) <<< 4)
  let b := ((b &&& 0xCC) >>> 2) ||| ((b &&& 0x33) <<< 2)
  ((b &&& 0xAA) >>> 1) ||| ((b &&& 0x55) <<< 1)
end Sprites
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Sprites.lean:162-175"
section
namespace Nes
namespace Ppu
namespace Sprites
open Nes.Ppu
/-- Low-plane pattern address of sprite slot `i` (0–7) for the next line, from secondary OAM. -/
@[inline] def patAddr (s : State) (i : Nat) : UInt16 :=
  let y := getByte s.secOam (4 * i)
  let tile := (getByte s.secOam (4 * i + 1)).toUInt16
  let attr := getByte s.secOam (4 * i + 2)
  let h : UInt16 := height s
  let row : UInt16 := (s.scanline - y.toUInt16) &&& (h - 1)
  let row : UInt16 := if attr &&& 0x80 != 0 then h - 1 - row else row
  if s.sprTall then
    let bank : UInt16 := (tile &&& (1 : UInt16)) <<< (12 : UInt16)
    let t2 : UInt16 := (tile &&& (0xFE : UInt16)) + (row >>> (3 : UInt16))
    bank + (t2 <<< 4) + (row &&& 7)
  else
    (if s.sprTable then (0x1000 : UInt16) else 0) + (tile <<< 4) + row
end Sprites
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Sprites.lean:177-188"
section
namespace Nes
namespace Ppu
namespace Sprites
open Nes.Ppu
/-- The PPU bus address during sprite-fetch dot `s.dot` (257–320); A12 = bit 12 is what MMC3
watches. Outside 257–320 returns the garbage-nametable address. -/
@[inline] def ppuAddrSprite (s : State) : UInt16 :=
  let d := s.dot
  let nt := 0x2000 ||| (s.v &&& 0x0FFF)
  if d < 257 || d > 320 then nt else
  let k := d - 257
  let p := k &&& 7
  if p < 4 then nt
  else
    let a := patAddr s (k >>> 3).toNat
    if p < 6 then a else a + 8
end Sprites
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Sprites.lean:190-212"
section
namespace Nes
namespace Ppu
namespace Sprites
open Nes.Ppu
/-- Sprite fetch work for the current `dot` (257–320) on lines 0–239 / 261. `rd` reads the PPU
bus (pattern tables). Call before the timing tick advances `dot`, only when rendering. -/
@[specialize] def fetchDot (rd : UInt16 → UInt8) (s : State) : State :=
  let d := s.dot
  if d < 257 || d > 320 then s else
  let k := d - 257
  let i := (k >>> 3).toNat
  let p := k &&& 7
  if p == 0 then
    let s := if i == 0 then
        if s.scanline < 240 then { s with sprCount := s.evalSec >>> 2, spr0Line := s.spr0Next }
        else { s with sprCount := 0, spr0Line := false }
      else s
    { s with sprAttr := s.sprAttr.set! i (getByte s.secOam (4 * i + 2)),
             sprX := s.sprX.set! i (getByte s.secOam (4 * i + 3)) }
  else if p == 5 || p == 7 then
    let a := patAddr s i
    let b := rd (if p == 5 then a else a + 8)
    let b := if i < s.sprCount.toNat then
        (if getByte s.sprAttr i &&& 0x40 != 0 then rev8 b else b) else 0
    if p == 5 then { s with sprPatLo := s.sprPatLo.set! i b }
    else { s with sprPatHi := s.sprPatHi.set! i b }
  else s
end Sprites
end Ppu
end Nes
end
