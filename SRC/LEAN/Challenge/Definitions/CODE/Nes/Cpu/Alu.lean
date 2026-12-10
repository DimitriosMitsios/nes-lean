import Challenge.Definitions.CODE.Nes.Cpu.Types

-- copied from "CODE/Nes/Cpu/Alu.lean:42-47"
section
namespace Nes
namespace Cpu
namespace Alu
/-- Result of ADC/SBC: the 8-bit result, carry out, overflow. Z/N come from `r` via `nz`. -/
structure Res where
  r : UInt8
  c : Bool
  v : Bool
  deriving Repr, DecidableEq, Inhabited
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:49-54"
section
namespace Nes
namespace Cpu
namespace Alu
/-- Result of shifts/rotates/compares: the 8-bit result (for CMP only its Z/N matter) and
carry out. -/
structure RC where
  r : UInt8
  c : Bool
  deriving Repr, DecidableEq, Inhabited
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:56-61"
section
namespace Nes
namespace Cpu
namespace Alu
/-- Flags set by BIT. -/
structure BitRes where
  z : Bool
  v : Bool
  n : Bool
  deriving Repr, DecidableEq, Inhabited
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:65-66"
section
namespace Nes
namespace Cpu
namespace Alu
namespace spec
/-- Two's-complement signed value of a byte, in `[−128,127]`. -/
def sval (x : UInt8) : Int := if x.toNat < 128 then x.toNat else (x.toNat : Int) - 256
end spec
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:68-69"
section
namespace Nes
namespace Cpu
namespace Alu
namespace spec
/-- `true` iff the signed integer `i` does not fit in a signed byte. -/
def sOut (i : Int) : Bool := decide (i < -128 ∨ 127 < i)
end spec
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:71-73"
section
namespace Nes
namespace Cpu
namespace Alu
namespace spec
def adc (a m : UInt8) (c : Bool) : Res :=
  let s := a.toNat + m.toNat + c.toNat
  { r := UInt8.ofNat s, c := decide (256 ≤ s), v := sOut (sval a + sval m + c.toNat) }
end spec
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:75-78"
section
namespace Nes
namespace Cpu
namespace Alu
namespace spec
def sbc (a m : UInt8) (c : Bool) : Res :=
  let b := 1 - c.toNat
  { r := UInt8.ofNat (a.toNat + 512 - m.toNat - b), c := decide (m.toNat + b ≤ a.toNat),
    v := sOut (sval a - sval m - b) }
end spec
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:80-81"
section
namespace Nes
namespace Cpu
namespace Alu
namespace spec
def cmp (reg m : UInt8) : RC :=
  { r := UInt8.ofNat (reg.toNat + 256 - m.toNat), c := decide (m.toNat ≤ reg.toNat) }
end spec
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:83-83"
section
namespace Nes
namespace Cpu
namespace Alu
namespace spec
def asl (v : UInt8) : RC := { r := UInt8.ofNat (2 * v.toNat), c := decide (128 ≤ v.toNat) }
end spec
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:85-85"
section
namespace Nes
namespace Cpu
namespace Alu
namespace spec
def lsr (v : UInt8) : RC := { r := UInt8.ofNat (v.toNat / 2), c := decide (v.toNat % 2 = 1) }
end spec
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:87-88"
section
namespace Nes
namespace Cpu
namespace Alu
namespace spec
def rol (v : UInt8) (c : Bool) : RC :=
  { r := UInt8.ofNat (2 * v.toNat + c.toNat), c := decide (128 ≤ v.toNat) }
end spec
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:90-91"
section
namespace Nes
namespace Cpu
namespace Alu
namespace spec
def ror (v : UInt8) (c : Bool) : RC :=
  { r := UInt8.ofNat (v.toNat / 2 + 128 * c.toNat), c := decide (v.toNat % 2 = 1) }
end spec
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:93-95"
section
namespace Nes
namespace Cpu
namespace Alu
namespace spec
def bit (a m : UInt8) : BitRes :=
  { z := decide ((a &&& m).toNat = 0), v := decide ((m.toNat / 64) % 2 = 1),
    n := decide (128 ≤ m.toNat) }
end spec
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:97-97"
section
namespace Nes
namespace Cpu
namespace Alu
namespace spec
def inc (v : UInt8) : UInt8 := UInt8.ofNat (v.toNat + 1)
end spec
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:99-99"
section
namespace Nes
namespace Cpu
namespace Alu
namespace spec
def dec (v : UInt8) : UInt8 := UInt8.ofNat (v.toNat + 255)
end spec
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:101-103"
section
namespace Nes
namespace Cpu
namespace Alu
namespace spec
/-- Set Z and N from a result byte, leaving the other flags unchanged. -/
def nz (f : Flags) (r : UInt8) : Flags :=
  { f with z := decide (r.toNat = 0), n := decide (128 ≤ r.toNat) }
end spec
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:109-110"
section
namespace Nes
namespace Cpu
namespace Alu
namespace fast
/-- Carry-in as a byte. -/
@[inline] def cin (c : Bool) : UInt8 := if c then 1 else 0
end fast
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:112-115"
section
namespace Nes
namespace Cpu
namespace Alu
namespace fast
@[inline] def adc (a m : UInt8) (c : Bool) : Res :=
  let s : UInt16 := a.toUInt16 + m.toUInt16 + (cin c).toUInt16
  let r := s.toUInt8
  { r := r, c := s &&& 0x100 != 0, v := (a ^^^ r) &&& (m ^^^ r) &&& 0x80 != 0 }
end fast
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:117-118"
section
namespace Nes
namespace Cpu
namespace Alu
namespace fast
/-- SBC is ADC of the one's complement of the operand (carry = not borrow). -/
@[inline] def sbc (a m : UInt8) (c : Bool) : Res := adc a (~~~m) c
end fast
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:120-120"
section
namespace Nes
namespace Cpu
namespace Alu
namespace fast
@[inline] def cmp (reg m : UInt8) : RC := { r := reg - m, c := m ≤ reg }
end fast
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:122-122"
section
namespace Nes
namespace Cpu
namespace Alu
namespace fast
@[inline] def asl (v : UInt8) : RC := { r := v <<< 1, c := v &&& 0x80 != 0 }
end fast
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:124-124"
section
namespace Nes
namespace Cpu
namespace Alu
namespace fast
@[inline] def lsr (v : UInt8) : RC := { r := v >>> 1, c := v &&& 0x01 != 0 }
end fast
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:126-127"
section
namespace Nes
namespace Cpu
namespace Alu
namespace fast
@[inline] def rol (v : UInt8) (c : Bool) : RC :=
  { r := (v <<< 1) ||| cin c, c := v &&& 0x80 != 0 }
end fast
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:129-130"
section
namespace Nes
namespace Cpu
namespace Alu
namespace fast
@[inline] def ror (v : UInt8) (c : Bool) : RC :=
  { r := (v >>> 1) ||| (if c then 0x80 else 0), c := v &&& 0x01 != 0 }
end fast
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:132-133"
section
namespace Nes
namespace Cpu
namespace Alu
namespace fast
@[inline] def bit (a m : UInt8) : BitRes :=
  { z := a &&& m == 0, v := m &&& 0x40 != 0, n := m &&& 0x80 != 0 }
end fast
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:135-135"
section
namespace Nes
namespace Cpu
namespace Alu
namespace fast
@[inline] def inc (v : UInt8) : UInt8 := v + 1
end fast
end Alu
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Alu.lean:137-137"
section
namespace Nes
namespace Cpu
namespace Alu
namespace fast
@[inline] def dec (v : UInt8) : UInt8 := v - 1
end fast
end Alu
end Cpu
end Nes
end
