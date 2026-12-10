import Challenge.Definitions.CODE.Nes.Cart.Ines
import Challenge.Definitions.CODE.Nes.Cart.Mappers.AxROM
import Challenge.Definitions.CODE.Nes.Cart.Mappers.MMC1
import Challenge.Definitions.CODE.Nes.Cart.Mappers.MMC3
import Challenge.Definitions.CODE.Nes.Cart.Mappers.NROM
import Challenge.Definitions.CODE.Nes.Cart.Mappers.UxROM
import Challenge.Definitions.SPEC.NesSpec.SPECS_FOR_HUMANS.Security.GameFiles

-- statement from "PROOF/NesProofs/Specs/GameFiles.lean:9-10"
section
namespace NesProofs
/-- A file of at least 4 bytes that does not start with the NES file signature ('NES' followed
    by byte $1A) is rejected and never loaded as a game. -/
theorem rejects_non_nes_files : NesSpec.rejects_non_nes_files := sorry
end NesProofs
end
