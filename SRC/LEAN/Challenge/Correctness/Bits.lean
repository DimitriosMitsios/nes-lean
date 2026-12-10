import Challenge.Definitions.CODE.Nes.Prelude.Bits

-- statement from "CODE/Nes/Prelude/Bits.lean:89-93"
section
namespace Nes
namespace Bits
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem smoke_omega (a m : UInt8) : 256 ≤ a.toNat + m.toNat ↔ (a + m).toNat < a.toNat := sorry
end Bits
end Nes
end

-- statement from "CODE/Nes/Prelude/Bits.lean:73-74"
section
namespace Nes
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem UInt16.toNat_lo (x : UInt16) : (UInt16.lo x).toNat = x.toNat % 256 := sorry
end Nes
end

-- statement from "CODE/Nes/Prelude/Bits.lean:40-40"
section
namespace Nes
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem UInt16.toNat_lt_65536 (x : UInt16) : x.toNat < 65536 := sorry
end Nes
end

-- statement from "CODE/Nes/Prelude/Bits.lean:38-38"
section
namespace Nes
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem UInt8.toNat_lt_256 (x : UInt8) : x.toNat < 256 := sorry
end Nes
end
