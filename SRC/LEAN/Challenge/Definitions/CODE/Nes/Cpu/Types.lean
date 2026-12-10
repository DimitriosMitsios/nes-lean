import Challenge.Definitions.CODE.Nes.Prelude.Bits

-- copied from "CODE/Nes/Cpu/Types.lean:31-39"
section
namespace Nes
namespace Cpu
/-- The six architectural status flags (spec view of `P`). -/
structure Flags where
  c : Bool
  z : Bool
  i : Bool
  d : Bool
  v : Bool
  n : Bool
  deriving Repr, DecidableEq, Inhabited
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:43-44"
section
namespace Nes
namespace Cpu
namespace Flags
/-- Bit masks of the flags in `P`. -/
@[inline] def maskC : UInt8 := 0x01
end Flags
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:45-45"
section
namespace Nes
namespace Cpu
namespace Flags
@[inline] def maskZ : UInt8 := 0x02
end Flags
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:46-46"
section
namespace Nes
namespace Cpu
namespace Flags
@[inline] def maskI : UInt8 := 0x04
end Flags
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:47-47"
section
namespace Nes
namespace Cpu
namespace Flags
@[inline] def maskD : UInt8 := 0x08
end Flags
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:50-50"
section
namespace Nes
namespace Cpu
namespace Flags
@[inline] def maskV : UInt8 := 0x40
end Flags
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:51-51"
section
namespace Nes
namespace Cpu
namespace Flags
@[inline] def maskN : UInt8 := 0x80
end Flags
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:53-57"
section
namespace Nes
namespace Cpu
namespace Flags
/-- Pack flags into a status byte; bit 5 is always set, bit 4 is `b`. -/
def toByte (f : Flags) (b : Bool) : UInt8 :=
  (if f.c then 0x01 else 0) ||| (if f.z then 0x02 else 0) ||| (if f.i then 0x04 else 0) |||
  (if f.d then 0x08 else 0) ||| (if b then 0x10 else 0) ||| 0x20 |||
  (if f.v then 0x40 else 0) ||| (if f.n then 0x80 else 0)
end Flags
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:59-62"
section
namespace Nes
namespace Cpu
namespace Flags
/-- Unpack the six flags from a status byte, ignoring bits 4 and 5. -/
def ofByte (x : UInt8) : Flags :=
  { c := x &&& 0x01 != 0, z := x &&& 0x02 != 0, i := x &&& 0x04 != 0,
    d := x &&& 0x08 != 0, v := x &&& 0x40 != 0, n := x &&& 0x80 != 0 }
end Flags
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:77-86"
section
namespace Nes
namespace Cpu
/-- CPU register file. `p` is the raw status byte (see module doc for why). -/
structure State where
  a : UInt8
  x : UInt8
  y : UInt8
  sp : UInt8
  pc : UInt16
  p : UInt8
  halted : Bool
  deriving Repr, DecidableEq, Inhabited
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:95-96"
section
namespace Nes
namespace Cpu
namespace State
/-- Spec view of the status register. -/
@[inline] def flags (s : State) : Flags := Flags.ofByte s.p
end State
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:98-98"
section
namespace Nes
namespace Cpu
namespace State
@[inline] def getBit (s : State) (m : UInt8) : Bool := s.p &&& m != 0
end State
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:99-100"
section
namespace Nes
namespace Cpu
namespace State
@[inline] def setBit (s : State) (m : UInt8) (b : Bool) : State :=
  { s with p := if b then s.p ||| m else s.p &&& ~~~m }
end State
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:102-102"
section
namespace Nes
namespace Cpu
namespace State
@[inline] def c (s : State) : Bool := s.getBit Flags.maskC
end State
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:103-103"
section
namespace Nes
namespace Cpu
namespace State
@[inline] def z (s : State) : Bool := s.getBit Flags.maskZ
end State
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:104-104"
section
namespace Nes
namespace Cpu
namespace State
@[inline] def i (s : State) : Bool := s.getBit Flags.maskI
end State
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:105-105"
section
namespace Nes
namespace Cpu
namespace State
@[inline] def d (s : State) : Bool := s.getBit Flags.maskD
end State
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:106-106"
section
namespace Nes
namespace Cpu
namespace State
@[inline] def v (s : State) : Bool := s.getBit Flags.maskV
end State
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:107-107"
section
namespace Nes
namespace Cpu
namespace State
@[inline] def n (s : State) : Bool := s.getBit Flags.maskN
end State
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:109-109"
section
namespace Nes
namespace Cpu
namespace State
@[inline] def setC (s : State) (b : Bool) : State := s.setBit Flags.maskC b
end State
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:110-110"
section
namespace Nes
namespace Cpu
namespace State
@[inline] def setZ (s : State) (b : Bool) : State := s.setBit Flags.maskZ b
end State
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:111-111"
section
namespace Nes
namespace Cpu
namespace State
@[inline] def setI (s : State) (b : Bool) : State := s.setBit Flags.maskI b
end State
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:112-112"
section
namespace Nes
namespace Cpu
namespace State
@[inline] def setD (s : State) (b : Bool) : State := s.setBit Flags.maskD b
end State
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:113-113"
section
namespace Nes
namespace Cpu
namespace State
@[inline] def setV (s : State) (b : Bool) : State := s.setBit Flags.maskV b
end State
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:114-114"
section
namespace Nes
namespace Cpu
namespace State
@[inline] def setN (s : State) (b : Bool) : State := s.setBit Flags.maskN b
end State
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Types.lean:116-118"
section
namespace Nes
namespace Cpu
namespace State
/-- Set Z and N from a result byte (the common case after loads/ALU ops). -/
@[inline] def setZN (s : State) (r : UInt8) : State :=
  { s with p := (s.p &&& 0x7D) ||| (if r == 0 then 0x02 else 0) ||| (r &&& 0x80) }
end State
end Cpu
end Nes
end
