import Challenge.Definitions.CODE.Nes.Cart.Ines

-- copied from "CODE/Nes/Cart/Mappers/NROM.lean:22-24"
section
namespace Nes
namespace Cart
namespace Nrom
/-- NROM has no mapper registers. -/
structure State where
  deriving DecidableEq, Repr, Inhabited
end Nrom
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Mappers/NROM.lean:26-28"
section
namespace Nes
namespace Cart
namespace Nrom
/-- Offset into PRG-ROM for a CPU address in `$8000–$FFFF`. -/
@[inline] def prgOffset (rom : Rom) (_ : State) (addr : UInt16) : Fin rom.prg.size :=
  ⟨(addr &&& 0x7FFF).toNat % rom.prg.size, Nat.mod_lt _ rom.prg_pos⟩
end Nrom
end Cart
end Nes
end
