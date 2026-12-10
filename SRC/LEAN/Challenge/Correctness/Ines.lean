import Challenge.Definitions.CODE.Nes.Cart.Ines

-- statement from "PROOF/NesProofs/Cart/Ines.lean:54-55"
section
namespace Nes
namespace Cart
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem parse_of_short (b : ByteArray) (hb : b.size < 16) : parse b = none := sorry
end Cart
end Nes
end

-- statement from "PROOF/NesProofs/Cart/Ines.lean:52-52"
section
namespace Nes
namespace Cart
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem serialize_size (h : Header) : (serialize h).size = 16 := sorry
end Cart
end Nes
end
