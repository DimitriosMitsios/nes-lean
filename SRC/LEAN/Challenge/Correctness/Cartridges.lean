import Challenge.Definitions.CODE.Nes.Cart.Ines
import Challenge.Definitions.CODE.Nes.Cart.Mappers.AxROM
import Challenge.Definitions.CODE.Nes.Cart.Mappers.MMC1
import Challenge.Definitions.CODE.Nes.Cart.Mappers.MMC3
import Challenge.Definitions.CODE.Nes.Cart.Mappers.NROM
import Challenge.Definitions.CODE.Nes.Cart.Mappers.UxROM
import Challenge.Definitions.SPEC.NesSpec.Model.Cart.MMC1
import Challenge.Definitions.SPEC.NesSpec.SPECS_FOR_HUMANS.Correctness.Cartridges

-- statement from "PROOF/NesProofs/Specs/Cartridges.lean:20-23"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem mmc1_chip : NesSpec.mmc1_chip := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Cartridges.lean:25-35"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem mmc3_chip : NesSpec.mmc3_chip := sorry
end NesProofs
end
