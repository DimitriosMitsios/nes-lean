import Challenge.Definitions.CODE_Nes_Cart_Mirroring

-- copied from "CODE/Nes/Cart/Ines.lean:47-85"
section
namespace Nes
namespace Cart
/-- The iNES / NES 2.0 header, fields at their encoded widths. -/
structure Header where
  /-- PRG-ROM size field in 16 KiB units (8 bits for iNES 1.0, 12 bits for NES 2.0). When
  the NES 2.0 high nibble is `$F` the low byte is an exponent-multiplier (see
  `Header.prgRomSize`). -/
  prgBanks : UInt16
  /-- CHR-ROM size field in 8 KiB units; `0` means the board has CHR-RAM. -/
  chrBanks : UInt16
  /-- Mapper number (8 bits for iNES 1.0, 12 bits for NES 2.0). -/
  mapper : UInt16
  /-- NES 2.0 submapper (4 bits). -/
  submapper : UInt8
  /-- Hard-wired nametable mirroring: `horizontal`, `vertical` or `fourScreen`. -/
  mirroring : Mirroring
  /-- Battery-backed PRG-RAM (or other non-volatile memory). -/
  battery : Bool
  /-- A 512-byte trainer precedes PRG-ROM in the file. -/
  trainer : Bool
  /-- Console type (byte 7 bits 1–0): 0 NES, 1 Vs. System, 2 PlayChoice-10, 3 extended. -/
  consoleType : UInt8
  /-- The header is NES 2.0 (byte 7 bits 3–2 = `10`). -/
  nes2 : Bool
  /-- NES 2.0 PRG-RAM shift count (size = 64 <<< n, or 0). -/
  prgRamShift : UInt8
  /-- NES 2.0 PRG-NVRAM shift count. -/
  prgNvramShift : UInt8
  /-- NES 2.0 CHR-RAM shift count. -/
  chrRamShift : UInt8
  /-- NES 2.0 CHR-NVRAM shift count. -/
  chrNvramShift : UInt8
  /-- NES 2.0 CPU/PPU timing: 0 NTSC, 1 PAL, 2 multi-region, 3 Dendy. -/
  timing : UInt8
  /-- NES 2.0 byte 13 (Vs. PPU/hardware type, or extended console type). -/
  systemType : UInt8
  /-- NES 2.0 number of miscellaneous ROMs (2 bits). -/
  miscRoms : UInt8
  /-- NES 2.0 default expansion device (6 bits). -/
  expansion : UInt8
  deriving DecidableEq, Repr, Inhabited
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Ines.lean:120-126"
section
namespace Nes
namespace Cart
namespace Header
/-- Byte 6 from its fields. -/
@[inline] def byte6 (h : Header) : UInt8 :=
  ((h.mapper &&& 0xF).toUInt8 <<< 4)
    ||| (if h.mirroring = .fourScreen then 8 else 0)
    ||| (if h.trainer then 4 else 0)
    ||| (if h.battery then 2 else 0)
    ||| (if h.mirroring = .vertical then 1 else 0)
end Header
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Ines.lean:128-130"
section
namespace Nes
namespace Cart
namespace Header
/-- Byte 7 from its fields. -/
@[inline] def byte7 (h : Header) : UInt8 :=
  (((h.mapper >>> 4) &&& 0xF).toUInt8 <<< 4) ||| (if h.nes2 then 8 else 0) ||| h.consoleType
end Header
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Ines.lean:132-141"
section
namespace Nes
namespace Cart
namespace Header
/-- The 16-byte header as an array. NES 2.0 bytes are computed from the (zero, for iNES 1.0)
NES 2.0 fields, so an iNES 1.0 header serializes with zeros in bytes 8–15. -/
def toBytes (h : Header) : Array UInt8 :=
  #[0x4E, 0x45, 0x53, 0x1A,
    h.prgBanks.toUInt8, h.chrBanks.toUInt8, h.byte6, h.byte7,
    ((h.mapper >>> 8) &&& 0xF).toUInt8 ||| (h.submapper <<< 4),
    ((h.prgBanks >>> 8) &&& 0xF).toUInt8 ||| (((h.chrBanks >>> 8) &&& 0xF).toUInt8 <<< 4),
    h.prgRamShift ||| (h.prgNvramShift <<< 4),
    h.chrRamShift ||| (h.chrNvramShift <<< 4),
    h.timing, h.systemType, h.miscRoms, h.expansion]
end Header
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Ines.lean:145-146"
section
namespace Nes
namespace Cart
/-- Serialize a header to its 16-byte iNES encoding. -/
def serialize (h : Header) : ByteArray := ⟨h.toBytes⟩
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Ines.lean:148-177"
section
namespace Nes
namespace Cart
/-- Decode a header from bytes 4–15, the magic having been checked. -/
def decode (b4 b5 b6 b7 b8 b9 b10 b11 b12 b13 b14 b15 : UInt8) : Header :=
  let mirroring : Mirroring :=
    if b6 &&& 8 != 0 then .fourScreen else if b6 &&& 1 != 0 then .vertical else .horizontal
  let base : Header :=
    { prgBanks := b4.toUInt16, chrBanks := b5.toUInt16, mapper := (b6 >>> 4).toUInt16,
      submapper := 0, mirroring, battery := b6 &&& 2 != 0, trainer := b6 &&& 4 != 0,
      consoleType := 0, nes2 := false, prgRamShift := 0, prgNvramShift := 0,
      chrRamShift := 0, chrNvramShift := 0, timing := 0, systemType := 0, miscRoms := 0,
      expansion := 0 }
  if b7 &&& 0x0C == 0x08 then
    { base with
      prgBanks := b4.toUInt16 ||| ((b9 &&& 0xF).toUInt16 <<< 8)
      chrBanks := b5.toUInt16 ||| ((b9 >>> 4).toUInt16 <<< 8)
      mapper := (b6 >>> 4).toUInt16 ||| ((b7 >>> 4).toUInt16 <<< 4)
        ||| ((b8 &&& 0xF).toUInt16 <<< 8)
      submapper := b8 >>> 4
      consoleType := b7 &&& 3
      nes2 := true
      prgRamShift := b10 &&& 0xF, prgNvramShift := b10 >>> 4
      chrRamShift := b11 &&& 0xF, chrNvramShift := b11 >>> 4
      timing := b12 &&& 3, systemType := b13, miscRoms := b14 &&& 3
      expansion := b15 &&& 0x3F }
  else if b7 &&& 0x0C == 0x04 || b12 != 0 || b13 != 0 || b14 != 0 || b15 != 0 then
    -- archaic iNES: byte 7 (and 8–15) are garbage
    base
  else
    { base with
      mapper := (b6 >>> 4).toUInt16 ||| ((b7 >>> 4).toUInt16 <<< 4)
      consoleType := b7 &&& 3 }
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Ines.lean:179-181"
section
namespace Nes
namespace Cart
/-- `true` iff the first four bytes are `"NES"` `$1A`. -/
@[inline] def magicOk (b0 b1 b2 b3 : UInt8) : Bool :=
  b0 == 0x4E && b1 == 0x45 && b2 == 0x53 && b3 == 0x1A
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Ines.lean:183-190"
section
namespace Nes
namespace Cart
/-- Parse the 16-byte header at the start of `b`; `none` if `b` is shorter than 16 bytes or
does not start with `"NES\x1A"`. -/
def parse (b : ByteArray) : Option Header :=
  if h : 16 ≤ b.size then
    if magicOk b[0] b[1] b[2] b[3] then
      some (decode b[4] b[5] b[6] b[7] b[8] b[9] b[10] b[11] b[12] b[13] b[14] b[15])
    else none
  else none
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Ines.lean:192-200"
section
namespace Nes
namespace Cart
/-- The immutable cartridge image. Mutable cartridge state (mapper registers, PRG-RAM,
CHR-RAM) lives elsewhere (`Nes.Cart.CartState`), so no bus operation can change a `Rom`. -/
structure Rom where
  header : Header
  /-- PRG-ROM bytes (CPU `$8000–$FFFF` via the mapper). -/
  prg : ByteArray
  /-- CHR-ROM bytes (PPU `$0000–$1FFF` via the mapper); empty means 8 KiB CHR-RAM. -/
  chr : ByteArray
  prg_pos : 0 < prg.size
end Cart
end Nes
end
