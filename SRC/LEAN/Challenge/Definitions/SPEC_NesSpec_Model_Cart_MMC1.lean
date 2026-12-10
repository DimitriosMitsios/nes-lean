import Challenge.Definitions.CODE_Nes_Cart_Ines
import Challenge.Definitions.CODE_Nes_Cart_Mappers_AxROM
import Challenge.Definitions.CODE_Nes_Cart_Mappers_MMC1
import Challenge.Definitions.CODE_Nes_Cart_Mappers_MMC3
import Challenge.Definitions.CODE_Nes_Cart_Mappers_NROM
import Challenge.Definitions.CODE_Nes_Cart_Mappers_UxROM

-- copied from "SPEC/NesSpec/Model/Cart/MMC1.lean:6-10"
section
namespace Nes
namespace Cart
namespace Mmc1
/-- The 5-bit value carried by five serial writes (bit 0 of each, first write = bit 0). -/
def serialValue (v₁ v₂ v₃ v₄ v₅ : UInt8) : UInt8 :=
  (v₁ &&& (1 : UInt8)) ||| ((v₂ &&& (1 : UInt8)) <<< (1 : UInt8)) |||
    ((v₃ &&& (1 : UInt8)) <<< (2 : UInt8)) ||| ((v₄ &&& (1 : UInt8)) <<< (3 : UInt8)) |||
    ((v₅ &&& (1 : UInt8)) <<< (4 : UInt8))
end Mmc1
end Cart
end Nes
end
