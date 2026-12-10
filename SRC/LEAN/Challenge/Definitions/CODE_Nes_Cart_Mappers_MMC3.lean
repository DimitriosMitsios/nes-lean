import Challenge.Definitions.CODE_Nes_Cart_Ines

-- copied from "CODE/Nes/Cart/Mappers/MMC3.lean:75-76"
section
namespace Nes
namespace Cart
namespace Mmc3
/-- Minimum number of PPU dots A12 must stay low before a rising edge clocks the counter. -/
def a12Gap : UInt8 := 10
end Mmc3
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Mappers/MMC3.lean:78-101"
section
namespace Nes
namespace Cart
namespace Mmc3
/-- MMC3 register state. -/
structure State where
  /-- `$8000`: bank-register index (bits 0–2), PRG mode (bit 6), CHR inversion (bit 7). -/
  bankSelect : UInt8 := 0
  r0 : UInt8 := 0
  r1 : UInt8 := 0
  r2 : UInt8 := 0
  r3 : UInt8 := 0
  r4 : UInt8 := 0
  r5 : UInt8 := 0
  r6 : UInt8 := 0
  r7 : UInt8 := 0
  /-- `$A000` bit 0: horizontal mirroring. -/
  mirH : Bool := false
  /-- `$A001`: PRG-RAM protect (bit 7 enable, bit 6 write protect). -/
  ramProtect : UInt8 := 0x80
  irqLatch : UInt8 := 0
  irqCounter : UInt8 := 0
  irqReload : Bool := false
  irqEnabled : Bool := false
  irqPending : Bool := false
  /-- Consecutive PPU dots with A12 low (saturating at 255); 0 while A12 is high. -/
  lowDots : UInt8 := 0
  deriving DecidableEq, Repr, Inhabited
end Mmc3
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Mappers/MMC3.lean:106-113"
section
namespace Nes
namespace Cart
namespace Mmc3
/-- PRG bank (8 KiB units) for the CPU window `w` = `(a >> 13) & 3`. -/
@[inline] def prgBank (rom : Rom) (s : State) (w : UInt16) : Nat :=
  let n := rom.prg.size / 8192
  let swap := s.bankSelect &&& 0x40 != 0
  if w == 0 then (if swap then n - 2 else s.r6.toNat)
  else if w == 1 then s.r7.toNat
  else if w == 2 then (if swap then s.r6.toNat else n - 2)
  else n - 1
end Mmc3
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Mappers/MMC3.lean:115-118"
section
namespace Nes
namespace Cart
namespace Mmc3
/-- Offset into PRG-ROM for a CPU address in `$8000–$FFFF`. -/
@[inline] def prgOffset (rom : Rom) (s : State) (addr : UInt16) : Fin rom.prg.size :=
  let bank := prgBank rom s ((addr >>> 13) &&& 3)
  ⟨(bank * 8192 + (addr &&& 0x1FFF).toNat) % rom.prg.size, Nat.mod_lt _ rom.prg_pos⟩
end Mmc3
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Mappers/MMC3.lean:138-148"
section
namespace Nes
namespace Cart
namespace Mmc3
/-- `$8001`: store `v` into the bank register selected by `bankSelect & 7`. -/
@[inline] def setBank (s : State) (v : UInt8) : State :=
  let i := s.bankSelect &&& 7
  if i == 0 then { s with r0 := v }
  else if i == 1 then { s with r1 := v }
  else if i == 2 then { s with r2 := v }
  else if i == 3 then { s with r3 := v }
  else if i == 4 then { s with r4 := v }
  else if i == 5 then { s with r5 := v }
  else if i == 6 then { s with r6 := v }
  else { s with r7 := v }
end Mmc3
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Mappers/MMC3.lean:150-161"
section
namespace Nes
namespace Cart
namespace Mmc3
/-- CPU write to `$4020–$FFFF` (registers at `$8000–$FFFF`, decoded by `addr & $E001`). -/
@[inline] def regWrite (_ : Rom) (s : State) (addr : UInt16) (v : UInt8) : State :=
  if addr < 0x8000 then s else
  let r := addr &&& 0xE001
  if r == 0x8000 then { s with bankSelect := v }
  else if r == 0x8001 then setBank s v
  else if r == 0xA000 then { s with mirH := v &&& 1 != 0 }
  else if r == 0xA001 then { s with ramProtect := v }
  else if r == 0xC000 then { s with irqLatch := v }
  else if r == 0xC001 then { s with irqCounter := 0, irqReload := true }
  else if r == 0xE000 then { s with irqEnabled := false, irqPending := false }
  else { s with irqEnabled := true }
end Mmc3
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Mappers/MMC3.lean:163-167"
section
namespace Nes
namespace Cart
namespace Mmc3
/-- One clock of the IRQ counter ("new"/Sharp behaviour, see the module doc). -/
@[inline] def clock (s : State) : State :=
  let c := if s.irqCounter == 0 || s.irqReload then s.irqLatch else s.irqCounter - 1
  { s with irqCounter := c, irqReload := false,
           irqPending := s.irqPending || (c == 0 && s.irqEnabled) }
end Mmc3
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Mappers/MMC3.lean:169-177"
section
namespace Nes
namespace Cart
namespace Mmc3
/-- The PPU drives A12 to `b` this dot: filtered rising edges clock the IRQ counter. (Out of
line: inlined under the `MapperState` match, `s` looked shared and was reallocated per dot.) -/
@[noinline] def ppuA12 (b : Bool) (s : State) : State :=
  if b then
    if s.lowDots == 0 then s
    else if a12Gap ≤ s.lowDots then clock { s with lowDots := 0 }
    else { s with lowDots := 0 }
  else if s.lowDots == 255 then s
  else { s with lowDots := s.lowDots + 1 }
end Mmc3
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Mappers/MMC3.lean:179-180"
section
namespace Nes
namespace Cart
namespace Mmc3
/-- IRQ line: the pending flag. -/
@[inline] def irq (s : State) : Bool := s.irqPending
end Mmc3
end Cart
end Nes
end
