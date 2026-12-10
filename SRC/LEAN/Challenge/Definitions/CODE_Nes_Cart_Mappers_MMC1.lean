import Challenge.Definitions.CODE_Nes_Cart_Mappers_NROM

-- copied from "CODE/Nes/Cart/Mappers/MMC1.lean:57-69"
section
namespace Nes
namespace Cart
namespace Mmc1
/-- MMC1 register state. -/
structure State where
  /-- Serial shift register (bits arrive at bit 4 and move right). -/
  shift : UInt8 := 0
  /-- Number of bits shifted in since the last commit/reset (0–4). -/
  count : UInt8 := 0
  control : UInt8 := 0x0C
  chr0 : UInt8 := 0
  chr1 : UInt8 := 0
  prg : UInt8 := 0
  /-- A serial write on this CPU cycle is dropped (0: none). -/
  consecCycle : UInt64 := 0
  deriving DecidableEq, Repr, Inhabited
end Mmc1
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Mappers/MMC1.lean:71-72"
section
namespace Nes
namespace Cart
namespace Mmc1
/-- Internal register selected by a serial-port address: bits 14–13. -/
@[inline] def regIdx (addr : UInt16) : UInt16 := (addr >>> 13) &&& 3
end Mmc1
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Mappers/MMC1.lean:74-76"
section
namespace Nes
namespace Cart
namespace Mmc1
/-- The internal register with index `i` (`0` control, `1` CHR 0, `2` CHR 1, `3` PRG). -/
@[inline] def getReg (s : State) (i : UInt16) : UInt8 :=
  if i == 0 then s.control else if i == 1 then s.chr0 else if i == 2 then s.chr1 else s.prg
end Mmc1
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Mappers/MMC1.lean:78-83"
section
namespace Nes
namespace Cart
namespace Mmc1
/-- Set the internal register with index `i`. -/
@[inline] def setReg (s : State) (i : UInt16) (x : UInt8) : State :=
  if i == 0 then { s with control := x }
  else if i == 1 then { s with chr0 := x }
  else if i == 2 then { s with chr1 := x }
  else { s with prg := x }
end Mmc1
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Mappers/MMC1.lean:85-86"
section
namespace Nes
namespace Cart
namespace Mmc1
/-- PRG mode: control bits 2–3. -/
@[inline] def prgMode (s : State) : UInt8 := (s.control >>> 2) &&& 3
end Mmc1
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Mappers/MMC1.lean:88-94"
section
namespace Nes
namespace Cart
namespace Mmc1
/-- The serial port (no timing): reset on bit 7, else shift in bit 0 and commit on the 5th. -/
@[inline] def serialWrite (s : State) (addr : UInt16) (v : UInt8) : State :=
  if v &&& 0x80 != 0 then { s with shift := 0, count := 0, control := s.control ||| 0x0C }
  else
    let sh := (s.shift >>> 1) ||| ((v &&& 1) <<< 4)
    if s.count < 4 then { s with shift := sh, count := s.count + 1 }
    else setReg { s with shift := 0, count := 0 } (regIdx addr) sh
end Mmc1
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Mappers/MMC1.lean:96-102"
section
namespace Nes
namespace Cart
namespace Mmc1
/-- CPU write to `$4020–$FFFF` on CPU cycle `cyc` (`0`: unknown). -/
@[inline] def regWriteAt (_ : Rom) (s : State) (addr : UInt16) (v : UInt8) (cyc : UInt64) :
    State :=
  if 0x8000 ≤ addr then
    let s' := if cyc != 0 && cyc == s.consecCycle then s else serialWrite s addr v
    { s' with consecCycle := cyc + 1 }
  else s
end Mmc1
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Mappers/MMC1.lean:104-106"
section
namespace Nes
namespace Cart
namespace Mmc1
/-- CPU write to `$4020–$FFFF` without timing information. -/
@[inline] def regWrite (rom : Rom) (s : State) (addr : UInt16) (v : UInt8) : State :=
  regWriteAt rom s addr v 0
end Mmc1
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Mappers/MMC1.lean:108-109"
section
namespace Nes
namespace Cart
namespace Mmc1
/-- Number of 16 KiB PRG banks. -/
@[inline] def banks (rom : Rom) : Nat := rom.prg.size / 16384
end Mmc1
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Mappers/MMC1.lean:111-122"
section
namespace Nes
namespace Cart
namespace Mmc1
/-- Offset into PRG-ROM for a CPU address in `$8000–$FFFF`. -/
@[inline] def prgOffset (rom : Rom) (s : State) (addr : UInt16) : Fin rom.prg.size :=
  let mode := prgMode s
  let bank := (s.prg &&& 0x0F).toNat
  let outer := if rom.prg.size > 0x40000 && s.chr0 &&& 0x10 != 0 then 16 else 0
  let last := if banks rom ≥ 16 then 15 else banks rom - 1
  let hi := 0xC000 ≤ addr
  let b :=
    if mode < 2 then (bank / 2) * 2 + (if hi then 1 else 0)
    else if mode == 2 then (if hi then bank else 0)
    else (if hi then last else bank)
  ⟨((outer + b) * 16384 + (addr &&& 0x3FFF).toNat) % rom.prg.size, Nat.mod_lt _ rom.prg_pos⟩
end Mmc1
end Cart
end Nes
end
