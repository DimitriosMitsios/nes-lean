import Challenge.Definitions.CODE.Nes.Cart.Ines
import Challenge.Definitions.CODE.Nes.Cart.Mappers.AxROM
import Challenge.Definitions.CODE.Nes.Cart.Mappers.MMC1
import Challenge.Definitions.CODE.Nes.Cart.Mappers.MMC3
import Challenge.Definitions.CODE.Nes.Cart.Mappers.NROM
import Challenge.Definitions.CODE.Nes.Cart.Mappers.UxROM
import Challenge.Definitions.SPEC.NesSpec.Model.Cart.MMC1

-- statement from "PROOF/NesProofs/Cart/MMC1.lean:121-126"
section
namespace Nes
namespace Cart
namespace Mmc1
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem regWriteAt_consecutive (rom : Rom) (s : State) (a : UInt16) (v : UInt8) (c : UInt64)
    (hc : c ≠ 0) (hcc : s.consecCycle = c) (ha : 0x8000 ≤ a) :
    regWriteAt rom s a v c = { s with consecCycle := c + 1 } := sorry
end Mmc1
end Cart
end Nes
end

-- statement from "PROOF/NesProofs/Cart/MMC1.lean:128-136"
section
namespace Nes
namespace Cart
namespace Mmc1
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem regWriteAt_eq_regWrite (rom : Rom) (s : State) (a : UInt16) (v : UInt8) (c : UInt64)
    (h : c = 0 ∨ s.consecCycle ≠ c) (ha : 0x8000 ≤ a) :
    regWriteAt rom s a v c = { regWrite rom s a v with consecCycle := c + 1 } := sorry
end Mmc1
end Cart
end Nes
end
