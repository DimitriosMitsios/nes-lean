import Challenge.Definitions.CODE_Nes_Ppu_Types

-- copied from "CODE/Nes/Ppu/Registers.lean:40-44"
section
namespace Nes
namespace Ppu
/-- A VRAM write requested by a `$2007` write: 14-bit PPU address and data. -/
structure VramWrite where
  addr : UInt16
  data : UInt8
  deriving Repr, DecidableEq, Inhabited
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Registers.lean:48-51"
section
namespace Nes
namespace Ppu
namespace State
/-- `$2000` PPUCTRL write. -/
@[inline] def writeCtrl (s : State) (d : UInt8) : State :=
  { s with ctrl := d, t := (s.t &&& ~~~(0x0C00 : UInt16)) ||| ((d.toUInt16 &&& 0x03) <<< 10),
           nmiOut := d &&& 0x80 != 0 && s.vblank }
end State
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Registers.lean:53-54"
section
namespace Nes
namespace Ppu
namespace State
/-- `$2001` PPUMASK write. -/
@[inline] def writeMask (s : State) (d : UInt8) : State := { s with mask := d }
end State
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Registers.lean:56-57"
section
namespace Nes
namespace Ppu
namespace State
/-- `$2003` OAMADDR write. -/
@[inline] def writeOamAddr (s : State) (d : UInt8) : State := { s with oamAddr := d }
end State
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Registers.lean:59-61"
section
namespace Nes
namespace Ppu
namespace State
/-- `$2004` OAMDATA write. -/
@[inline] def writeOamData (s : State) (d : UInt8) : State :=
  { s with oam := s.oam.set! s.oamAddr.toNat d, oamAddr := s.oamAddr + 1 }
end State
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Registers.lean:63-69"
section
namespace Nes
namespace Ppu
namespace State
/-- `$2005` PPUSCROLL write (two-write sequence through `w`). -/
@[inline] def writeScroll (s : State) (d : UInt8) : State :=
  if !s.w then
    { s with t := (s.t &&& ~~~(0x001F : UInt16)) ||| (d >>> 3).toUInt16, x := d &&& 0x07, w := true }
  else
    { s with t := (s.t &&& ~~~(0x73E0 : UInt16)) ||| ((d.toUInt16 &&& 0x07) <<< 12) |||
                  ((d.toUInt16 &&& 0xF8) <<< 2), w := false }
end State
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Registers.lean:71-77"
section
namespace Nes
namespace Ppu
namespace State
/-- `$2006` PPUADDR write (two-write sequence through `w`). -/
@[inline] def writeAddr (s : State) (d : UInt8) : State :=
  if !s.w then
    { s with t := (s.t &&& (0x00FF : UInt16)) ||| ((d.toUInt16 &&& 0x3F) <<< 8), w := true }
  else
    let t := (s.t &&& (0xFF00 : UInt16)) ||| d.toUInt16
    { s with t := t, v := t, w := false }
end State
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Registers.lean:79-80"
section
namespace Nes
namespace Ppu
namespace State
/-- The VRAM address `v` puts on the PPU bus (14 bits). -/
@[inline] def vramAddr (s : State) : UInt16 := s.v &&& 0x3FFF
end State
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Registers.lean:82-85"
section
namespace Nes
namespace Ppu
namespace State
/-- Post-access `$2007` address increment (1 or 32 by `ctrl` bit 2). Outside rendering only;
the during-rendering glitch (coarse X and Y increment) belongs to the timing item. -/
@[inline] def incAddr (s : State) : State :=
  { s with v := (s.v + (if s.vramInc32 then 32 else 1)) &&& 0x7FFF }
end State
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Registers.lean:87-89"
section
namespace Nes
namespace Ppu
namespace State
/-- `$2007` PPUDATA write: the VRAM write to perform, and the incremented state. -/
@[inline] def writeData (s : State) (d : UInt8) : State × VramWrite :=
  (s.incAddr, ⟨s.vramAddr, d⟩)
end State
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Registers.lean:91-96"
section
namespace Nes
namespace Ppu
namespace State
/-- `$2002` PPUSTATUS read (with the vblank-race suppression at `(241, 0)`). -/
@[inline] def readStatus (s : State) : State × UInt8 :=
  let r := (s.status &&& 0xE0) ||| (s.ioLatch &&& 0x1F)
  let sup := s.suppressVbl || (s.dot == 0 && s.scanline == 241)
  ({ s with status := s.status &&& 0x7F, w := false, nmiOut := false, ioLatch := r,
            suppressVbl := sup }, r)
end State
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Registers.lean:104-115"
section
namespace Nes
namespace Ppu
namespace State
/-- CPU write to `$2000 + (addr & 7)`; a `$2007` write yields the VRAM write to perform. -/
def cpuWrite (s : State) (addr : UInt16) (d : UInt8) : State × Option VramWrite :=
  let s := { s with ioLatch := d }
  match (addr &&& 7).toNat with
  | 0 => (s.writeCtrl d, none)
  | 1 => (s.writeMask d, none)
  | 3 => (s.writeOamAddr d, none)
  | 4 => (s.writeOamData d, none)
  | 5 => (s.writeScroll d, none)
  | 6 => (s.writeAddr d, none)
  | 7 => let (s, wr) := s.writeData d; (s, some wr)
  | _ => (s, none)
end State
end Ppu
end Nes
end
