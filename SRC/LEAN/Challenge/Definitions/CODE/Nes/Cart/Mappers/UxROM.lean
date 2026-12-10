import Challenge.Definitions.CODE.Nes.Cart.Mappers.NROM

-- copied from "CODE/Nes/Cart/Mappers/UxROM.lean:34-37"
section
namespace Nes
namespace Cart
namespace Uxrom
/-- UxROM register state: the 16 KiB PRG bank at `$8000–$BFFF`. -/
structure State where
  bank : UInt8 := 0
  deriving DecidableEq, Repr, Inhabited
end Uxrom
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Mappers/UxROM.lean:42-43"
section
namespace Nes
namespace Cart
namespace Uxrom
/-- Number of 16 KiB PRG banks. -/
@[inline] def banks (rom : Rom) : Nat := rom.prg.size / 16384
end Uxrom
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Mappers/UxROM.lean:45-48"
section
namespace Nes
namespace Cart
namespace Uxrom
/-- Offset into PRG-ROM for a CPU address in `$8000–$FFFF`. -/
@[inline] def prgOffset (rom : Rom) (s : State) (addr : UInt16) : Fin rom.prg.size :=
  let b := if addr < 0xC000 then s.bank.toNat else banks rom - 1
  ⟨(b * 16384 + (addr &&& 0x3FFF).toNat) % rom.prg.size, Nat.mod_lt _ rom.prg_pos⟩
end Uxrom
end Cart
end Nes
end
