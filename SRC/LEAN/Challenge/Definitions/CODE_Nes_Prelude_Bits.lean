import Std.Tactic.BVDecide

-- copied from "CODE/Nes/Prelude/Bits.lean:29-30"
section
namespace Nes
/-- Low byte of a 16-bit word. -/
@[inline] def UInt16.lo (x : UInt16) : UInt8 := x.toUInt8
end Nes
end

-- copied from "CODE/Nes/Prelude/Bits.lean:32-33"
section
namespace Nes
/-- High byte of a 16-bit word. -/
@[inline] def UInt16.hi (x : UInt16) : UInt8 := (x >>> 8).toUInt8
end Nes
end

-- copied from "CODE/Nes/Prelude/Bits.lean:35-36"
section
namespace Nes
/-- Little-endian assembly of a 16-bit word from its low and high bytes. -/
@[inline] def UInt16.ofLoHi (lo hi : UInt8) : UInt16 := lo.toUInt16 ||| (hi.toUInt16 <<< 8)
end Nes
end
