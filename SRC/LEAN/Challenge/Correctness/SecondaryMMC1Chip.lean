import Challenge.Definitions.CODE.Nes.Cart.Ines
import Challenge.Definitions.CODE.Nes.Cart.Mappers.AxROM
import Challenge.Definitions.CODE.Nes.Cart.Mappers.MMC1
import Challenge.Definitions.CODE.Nes.Cart.Mappers.MMC3
import Challenge.Definitions.CODE.Nes.Cart.Mappers.NROM
import Challenge.Definitions.CODE.Nes.Cart.Mappers.UxROM
import Challenge.Definitions.SPEC.NesSpec.Model.Cart.MMC1
import Challenge.Definitions.SPEC.NesSpec.SECONDARY_SPECS.MMC1Chip

-- statement from "PROOF/NesProofs/Specs/SecondaryMMC1Chip.lean:8-9"
section
namespace NesProofs
/-- On the MMC1 cartridge chip, five writes with bit 7 clear, starting from an empty shift
    register, store the five data bits (first write = lowest bit) in the register chosen by the
    fifth write's address and leave the shift register empty. -/
theorem T_CART_3_commit_serial : NesSpec.T_CART_3_commit_serial := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryMMC1Chip.lean:11-12"
section
namespace NesProofs
/-- On the MMC1 cartridge chip, any write with bit 7 set empties the shift register and selects
    program-bank mode 3. -/
theorem T_CART_3_reset_serial : NesSpec.T_CART_3_reset_serial := sorry
end NesProofs
end
