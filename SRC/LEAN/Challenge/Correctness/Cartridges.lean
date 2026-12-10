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
/-- The MMC1 cartridge chip loads its registers as on the real chip: five writes deliver five
    data bits, lowest first, into the register chosen by the last write, and a write with bit 7
    set resets the loading and selects program-bank mode 3. -/
theorem mmc1_chip : NesSpec.mmc1_chip := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Cartridges.lean:25-35"
section
namespace NesProofs
/-- The MMC3 cartridge chip's scanline counter behaves as on the real chip: it counts rising
    edges of picture-chip address line A12 (ignoring edges that come too soon), reloads from its
    latch at 0 or on request, raises its interrupt when it reaches 0 with interrupts enabled,
    and its control registers disable, acknowledge and reload it as documented. -/
theorem mmc3_chip : NesSpec.mmc3_chip := sorry
end NesProofs
end
