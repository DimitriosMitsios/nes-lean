import Challenge.Definitions.CODE_Nes_Cart_Mappers_NROM

-- copied from "CODE/Nes/Cart/Mappers/AxROM.lean:35-38"
section
namespace Nes
namespace Cart
namespace Axrom
/-- AxROM register state: PRG bank (bits 0–2) and nametable select (bit 4). -/
structure State where
  reg : UInt8 := 0
  deriving DecidableEq, Repr, Inhabited
end Axrom
end Cart
end Nes
end

-- copied from "CODE/Nes/Cart/Mappers/AxROM.lean:43-46"
section
namespace Nes
namespace Cart
namespace Axrom
/-- Offset into PRG-ROM for a CPU address in `$8000–$FFFF`, through the 32 KiB bank. -/
@[inline] def prgOffset (rom : Rom) (s : State) (addr : UInt16) : Fin rom.prg.size :=
  ⟨((s.reg &&& 7).toNat * 32768 + (addr &&& 0x7FFF).toNat) % rom.prg.size,
    Nat.mod_lt _ rom.prg_pos⟩
end Axrom
end Cart
end Nes
end
