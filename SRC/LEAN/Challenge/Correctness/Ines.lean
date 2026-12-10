import Std.Tactic.BVDecide
import Challenge.Definitions.CODE_Nes_Cart_Ines

-- statement from "PROOF/NesProofs/Cart/Ines.lean:54-55"
section
namespace Nes
namespace Cart
/-- Parsing an iNES header from fewer than 16 bytes always fails. -/
theorem parse_of_short (b : ByteArray) (hb : b.size < 16) : parse b = none := sorry
end Cart
end Nes
end

-- statement from "PROOF/NesProofs/Cart/Ines.lean:52-52"
section
namespace Nes
namespace Cart
/-- Serializing any iNES header produces exactly 16 bytes. -/
theorem serialize_size (h : Header) : (serialize h).size = 16 := sorry
end Cart
end Nes
end
