-- copied from "CODE/Nes/Bus/Dma.lean:50-58"
section
namespace Nes
namespace Bus
/-- OAM DMA state. -/
structure OamDma where
  /-- Source page (`$pp00–$ppFF`). -/
  page : UInt8 := 0
  /-- CPU cycles still to run (`0` = idle). -/
  left : UInt16 := 0
  /-- The byte read by the last get cycle. -/
  latch : UInt8 := 0
  deriving Repr, DecidableEq, Inhabited
end Bus
end Nes
end

-- copied from "CODE/Nes/Bus/Dma.lean:60-68"
section
namespace Nes
namespace Bus
/-- What the DMA unit does on the bus this cycle. -/
inductive DmaOp where
  /-- Halt / alignment cycle: no bus access. -/
  | idle
  /-- Get: read this CPU address. -/
  | read (a : UInt16)
  /-- Put: write this byte to `$2004`. -/
  | write (v : UInt8)
  deriving Repr, DecidableEq, Inhabited
end Bus
end Nes
end

-- copied from "CODE/Nes/Bus/Dma.lean:72-73"
section
namespace Nes
namespace Bus
namespace OamDma
/-- Cycles of a transfer started by a write on an even / odd CPU cycle. -/
@[inline] def length (odd : Bool) : UInt16 := if odd then 514 else 513
end OamDma
end Bus
end Nes
end

-- copied from "CODE/Nes/Bus/Dma.lean:75-77"
section
namespace Nes
namespace Bus
namespace OamDma
/-- The transfer started by a `$4014 ← page` write (`odd`: the write's CPU cycle is odd). -/
@[inline] def start (d : OamDma) (page : UInt8) (odd : Bool) : OamDma :=
  { d with page, left := length odd }
end OamDma
end Bus
end Nes
end

-- copied from "CODE/Nes/Bus/Dma.lean:79-80"
section
namespace Nes
namespace Bus
namespace OamDma
/-- Is a transfer running (the CPU halted)? -/
@[inline] def active (d : OamDma) : Bool := d.left != 0
end OamDma
end Bus
end Nes
end

-- copied from "CODE/Nes/Bus/Dma.lean:82-87"
section
namespace Nes
namespace Bus
namespace OamDma
/-- The bus access of this cycle. -/
@[inline] def op (d : OamDma) : DmaOp :=
  let c := d.left
  if c > 512 then .idle
  else if c &&& 1 == 0 then .read (d.page.toUInt16 * (256 : UInt16) + ((512 - c) >>> 1))
  else .write d.latch
end OamDma
end Bus
end Nes
end

-- copied from "CODE/Nes/Bus/Dma.lean:89-93"
section
namespace Nes
namespace Bus
namespace OamDma
/-- End the cycle; `v` is the byte read (used on get cycles only). -/
@[inline] def complete (d : OamDma) (v : UInt8) : OamDma :=
  let c := d.left
  if c ≤ 512 && c &&& 1 == 0 then { d with left := c - 1, latch := v }
  else { d with left := c - 1 }
end OamDma
end Bus
end Nes
end
