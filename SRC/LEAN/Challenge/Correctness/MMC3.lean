import Challenge.Definitions.CODE.Nes.Cart.Mappers.MMC3

-- statement from "PROOF/NesProofs/Cart/MMC3.lean:38-60"
section
namespace Nes
namespace Cart
namespace Mmc3
/-- For an MMC3 cartridge whose PRG-ROM is 8 KiB times 2^k (k at least 1), addresses from $E000
    up map into the last 8 KiB bank, whatever the mapper state. -/
theorem prgOffset_fixed_last (rom : Rom) (s : State) (a : UInt16) (k : Nat) (hk : 1 ≤ k)
    (h : rom.prg.size = 8192 * 2 ^ k) (ha : 0xE000 ≤ a) :
    (prgOffset rom s a).val = rom.prg.size - 8192 + (a.toNat - 0xE000) := sorry
end Mmc3
end Cart
end Nes
end
