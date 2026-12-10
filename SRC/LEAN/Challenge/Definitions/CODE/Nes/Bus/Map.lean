import Challenge.Definitions.CODE.Nes.Cart.Mirroring

-- copied from "CODE/Nes/Bus/Map.lean:76-77"
section
namespace Nes
namespace Bus
/-- `$0000–$1FFF`. -/
@[inline] def isRam (a : UInt16) : Bool := a < 0x2000
end Bus
end Nes
end

-- copied from "CODE/Nes/Bus/Map.lean:78-79"
section
namespace Nes
namespace Bus
/-- `$2000–$3FFF`. -/
@[inline] def isPpuReg (a : UInt16) : Bool := 0x2000 ≤ a && a < 0x4000
end Bus
end Nes
end

-- copied from "CODE/Nes/Bus/Map.lean:80-81"
section
namespace Nes
namespace Bus
/-- `$4000–$4017`. -/
@[inline] def isApuIo (a : UInt16) : Bool := 0x4000 ≤ a && a < 0x4018
end Bus
end Nes
end

-- copied from "CODE/Nes/Bus/Map.lean:82-83"
section
namespace Nes
namespace Bus
/-- `$4018–$FFFF`. -/
@[inline] def isCart (a : UInt16) : Bool := 0x4018 ≤ a
end Bus
end Nes
end

-- copied from "CODE/Nes/Bus/Map.lean:85-86"
section
namespace Nes
namespace Bus
/-- RAM cell of a RAM-range address (raw). -/
@[inline] def ramOffset (a : UInt16) : UInt16 := a &&& 0x7FF
end Bus
end Nes
end

-- copied from "CODE/Nes/Bus/Map.lean:87-88"
section
namespace Nes
namespace Bus
/-- PPU register number of a PPU-register-range address (raw). -/
@[inline] def ppuRegOffset (a : UInt16) : UInt16 := a &&& 0x7
end Bus
end Nes
end

-- copied from "CODE/Nes/Bus/Map.lean:142-143"
section
namespace Nes
namespace Bus
/-- Offset inside a 1 KiB nametable (`a mod $400`). -/
@[inline] def ntOffset (a : UInt16) : UInt16 := a &&& 0x3FF
end Bus
end Nes
end

-- copied from "CODE/Nes/Bus/Map.lean:144-145"
section
namespace Nes
namespace Bus
/-- Logical nametable number 0–3 (`(a / $400) mod 4`). -/
@[inline] def ntTable (a : UInt16) : UInt16 := (a >>> 10) &&& 0x3
end Bus
end Nes
end

-- copied from "CODE/Nes/Bus/Map.lean:147-153"
section
namespace Nes
namespace Bus
/-- The lowest logical table sharing table `t`'s CIRAM page under mirroring `m`. -/
@[inline] def canonTable : Mirroring → UInt16 → UInt16
  | .horizontal, t => t &&& 0x2
  | .vertical, t => t &&& 0x1
  | .singleLow, _ => 0
  | .singleHigh, _ => 0
  | .fourScreen, t => t
end Bus
end Nes
end

-- copied from "CODE/Nes/Bus/Map.lean:155-158"
section
namespace Nes
namespace Bus
/-- Canonical nametable address: same offset, lowest logical table on the same CIRAM page.
Always lands in `$2000–$2FFF`. -/
@[inline] def ntCanonical (m : Mirroring) (a : UInt16) : UInt16 :=
  0x2000 + canonTable m (ntTable a) * 0x400 + ntOffset a
end Bus
end Nes
end
