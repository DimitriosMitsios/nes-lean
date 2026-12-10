import Challenge.Definitions.CODE.Nes.Cart.Ines
import Challenge.Definitions.CODE.Nes.Cart.Mappers.AxROM
import Challenge.Definitions.CODE.Nes.Cart.Mappers.MMC1
import Challenge.Definitions.CODE.Nes.Cart.Mappers.MMC3
import Challenge.Definitions.CODE.Nes.Cart.Mappers.NROM
import Challenge.Definitions.CODE.Nes.Cart.Mappers.UxROM

-- statement from "PROOF/NesProofs/Cart/Banks.lean:240-250"
section
namespace Nes
namespace Cart
namespace Axrom
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem prgOffset_banked (rom : Rom) (s : State) (a : UInt16) (n : Nat)
    (h : rom.prg.size = 32768 * n) (hb : (s.reg &&& 7).toNat < n) (ha : 0x8000 ≤ a) :
    (prgOffset rom s a).val = (s.reg &&& 7).toNat * 32768 + (a.toNat - 0x8000) := sorry
end Axrom
end Cart
end Nes
end

-- statement from "PROOF/NesProofs/Cart/Banks.lean:234-235"
section
namespace Nes
namespace Cart
namespace Axrom
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem prgOffset_lt (rom : Rom) (s : State) (a : UInt16) :
    (prgOffset rom s a).val < rom.prg.size := sorry
end Axrom
end Cart
end Nes
end

-- statement from "PROOF/NesProofs/Cart/Banks.lean:146-147"
section
namespace Nes
namespace Cart
namespace Mmc1
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem prgOffset_lt (rom : Rom) (s : State) (a : UInt16) :
    (prgOffset rom s a).val < rom.prg.size := sorry
end Mmc1
end Cart
end Nes
end

-- statement from "PROOF/NesProofs/Cart/Banks.lean:152-172"
section
namespace Nes
namespace Cart
namespace Mmc1
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem prgOffset_mode3_fixed (rom : Rom) (s : State) (a : UInt16) (n : Nat)
    (h : rom.prg.size = 16384 * n) (hn : 1 ≤ n) (hn16 : n ≤ 16) (hm : prgMode s = 3)
    (ha : 0xC000 ≤ a) : (prgOffset rom s a).val = (n - 1) * 16384 + (a.toNat - 0xC000) := sorry
end Mmc1
end Cart
end Nes
end

-- statement from "PROOF/NesProofs/Cart/Banks.lean:174-190"
section
namespace Nes
namespace Cart
namespace Mmc1
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem prgOffset_mode3_switch (rom : Rom) (s : State) (a : UInt16) (n : Nat)
    (h : rom.prg.size = 16384 * n) (hn16 : n ≤ 16) (hm : prgMode s = 3)
    (hb : (s.prg &&& 0x0F).toNat < n) (ha : 0x8000 ≤ a) (ha' : a < 0xC000) :
    (prgOffset rom s a).val = (s.prg &&& 0x0F).toNat * 16384 + (a.toNat - 0x8000) := sorry
end Mmc1
end Cart
end Nes
end

-- statement from "PROOF/NesProofs/Cart/Banks.lean:71-76"
section
namespace Nes
namespace Cart
namespace Nrom
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem prgOffset_16k (rom : Rom) (s : State) (a : UInt16) (h : rom.prg.size = 16384)
    (ha : 0x8000 ≤ a) : (prgOffset rom s a).val = (a.toNat - 0x8000) % 16384 := sorry
end Nrom
end Cart
end Nes
end

-- statement from "PROOF/NesProofs/Cart/Banks.lean:64-69"
section
namespace Nes
namespace Cart
namespace Nrom
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem prgOffset_32k (rom : Rom) (s : State) (a : UInt16) (h : rom.prg.size = 32768)
    (ha : 0x8000 ≤ a) : (prgOffset rom s a).val = a.toNat - 0x8000 := sorry
end Nrom
end Cart
end Nes
end

-- statement from "PROOF/NesProofs/Cart/Banks.lean:50-51"
section
namespace Nes
namespace Cart
namespace Nrom
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem prgOffset_lt (rom : Rom) (s : State) (a : UInt16) :
    (prgOffset rom s a).val < rom.prg.size := sorry
end Nrom
end Cart
end Nes
end

-- statement from "PROOF/NesProofs/Cart/Banks.lean:202-215"
section
namespace Nes
namespace Cart
namespace Uxrom
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem prgOffset_fixed (rom : Rom) (s : State) (a : UInt16) (n : Nat)
    (h : rom.prg.size = 16384 * n) (hn : 1 ≤ n) (ha : 0xC000 ≤ a) :
    (prgOffset rom s a).val = (n - 1) * 16384 + (a.toNat - 0xC000) := sorry
end Uxrom
end Cart
end Nes
end

-- statement from "PROOF/NesProofs/Cart/Banks.lean:196-197"
section
namespace Nes
namespace Cart
namespace Uxrom
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem prgOffset_lt (rom : Rom) (s : State) (a : UInt16) :
    (prgOffset rom s a).val < rom.prg.size := sorry
end Uxrom
end Cart
end Nes
end

-- statement from "PROOF/NesProofs/Cart/Banks.lean:217-228"
section
namespace Nes
namespace Cart
namespace Uxrom
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem prgOffset_switch (rom : Rom) (s : State) (a : UInt16) (n : Nat)
    (h : rom.prg.size = 16384 * n) (hb : s.bank.toNat < n) (ha : 0x8000 ≤ a)
    (ha' : a < 0xC000) :
    (prgOffset rom s a).val = s.bank.toNat * 16384 + (a.toNat - 0x8000) := sorry
end Uxrom
end Cart
end Nes
end
