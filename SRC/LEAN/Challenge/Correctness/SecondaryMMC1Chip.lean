import Challenge.Definitions.CODE_Nes_Cart_Ines
import Challenge.Definitions.CODE_Nes_Cart_Mappers_AxROM
import Challenge.Definitions.CODE_Nes_Cart_Mappers_MMC1
import Challenge.Definitions.CODE_Nes_Cart_Mappers_MMC3
import Challenge.Definitions.CODE_Nes_Cart_Mappers_NROM
import Challenge.Definitions.CODE_Nes_Cart_Mappers_UxROM
import Challenge.Definitions.SPEC_NesSpec_Model_Cart_MMC1
import Challenge.Definitions.SPEC_NesSpec_SECONDARY_SPECS_MMC1Chip

-- statement from "PROOF/NesProofs/Specs/SecondaryMMC1Chip.lean:8-9"
section
namespace NesProofs
/-- On the MMC1 cartridge chip, five writes with bit 7 clear, starting from an empty shift register, store the five data bits (first write = lowest bit) in the register chosen by the fifth write's address and leave the shift register empty. -/
theorem T_CART_3_commit_serial : NesSpec.T_CART_3_commit_serial := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryMMC1Chip.lean:11-12"
section
namespace NesProofs
/-- On the MMC1 cartridge chip, any write with bit 7 set empties the shift register and selects program-bank mode 3. -/
theorem T_CART_3_reset_serial : NesSpec.T_CART_3_reset_serial := sorry
end NesProofs
end
