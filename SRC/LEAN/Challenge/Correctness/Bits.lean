import Std.Tactic.BVDecide
import Challenge.Definitions.CODE_Nes_Prelude_Bits

-- statement from "CODE/Nes/Prelude/Bits.lean:89-93"
section
namespace Nes
namespace Bits
/-- For two bytes a and m, their true sum is at least 256 (an 8-bit carry occurs) exactly when the wrapped 8-bit sum a + m is smaller than a. -/
theorem smoke_omega (a m : UInt8) : 256 ≤ a.toNat + m.toNat ↔ (a + m).toNat < a.toNat := sorry
end Bits
end Nes
end

-- statement from "CODE/Nes/Prelude/Bits.lean:73-74"
section
namespace Nes
/-- The low byte of a 16-bit value equals that value modulo 256. -/
theorem UInt16.toNat_lo (x : UInt16) : (UInt16.lo x).toNat = x.toNat % 256 := sorry
end Nes
end

-- statement from "CODE/Nes/Prelude/Bits.lean:40-40"
section
namespace Nes
/-- Every 16-bit unsigned value is less than 65536. -/
theorem UInt16.toNat_lt_65536 (x : UInt16) : x.toNat < 65536 := sorry
end Nes
end

-- statement from "CODE/Nes/Prelude/Bits.lean:38-38"
section
namespace Nes
/-- Every 8-bit unsigned value (byte) is less than 256. -/
theorem UInt8.toNat_lt_256 (x : UInt8) : x.toNat < 256 := sorry
end Nes
end
