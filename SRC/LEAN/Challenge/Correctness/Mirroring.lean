import Challenge.Definitions.CODE.Nes.Bus.Map

-- statement from "PROOF/NesProofs/Bus/Mirroring.lean:154-159"
section
namespace Nes
namespace Bus
namespace Proofs
open Nes Nes.Bus
/-- No CPU address belongs to two of the four bus ranges: RAM ($0000-$1FFF), PPU registers
    ($2000-$3FFF), APU and I/O ($4000-$4017) and cartridge ($4018-$FFFF). -/
theorem fast_disjoint (a : UInt16) :
    (isRam a && isPpuReg a) = false ∧ (isRam a && isApuIo a) = false ∧
    (isRam a && isCart a) = false ∧ (isPpuReg a && isApuIo a) = false ∧
    (isPpuReg a && isCart a) = false ∧ (isApuIo a && isCart a) = false := sorry
end Proofs
end Bus
end Nes
end

-- statement from "PROOF/NesProofs/Bus/Mirroring.lean:150-152"
section
namespace Nes
namespace Bus
namespace Proofs
open Nes Nes.Bus
/-- Every 16-bit CPU address belongs to at least one of the four bus ranges: RAM, PPU registers,
    APU and I/O, or cartridge space. -/
theorem fast_partition (a : UInt16) : isRam a || isPpuReg a || isApuIo a || isCart a := sorry
end Proofs
end Bus
end Nes
end

-- statement from "PROOF/NesProofs/Bus/Mirroring.lean:294-297"
section
namespace Nes
namespace Bus
namespace Proofs
open Nes Nes.Bus
/-- For any nametable mirroring mode and any address, the canonical nametable address computed
    by the model lies in the range $2000 to $2FFF. -/
theorem ntCanonical_range (m : Mirroring) (a : UInt16) :
    0x2000 ≤ ntCanonical m a ∧ ntCanonical m a < 0x3000 := sorry
end Proofs
end Bus
end Nes
end

-- statement from "PROOF/NesProofs/Bus/Mirroring.lean:87-88"
section
namespace Nes
namespace Bus
namespace Proofs
open Nes Nes.Bus
/-- The PPU register number selected by an address is that address modulo 8, so the eight PPU
    registers repeat throughout their address range. -/
theorem ppuRegOffset_toNat (a : UInt16) : (ppuRegOffset a).toNat = a.toNat % 8 := sorry
end Proofs
end Bus
end Nes
end

-- statement from "PROOF/NesProofs/Bus/Mirroring.lean:85-86"
section
namespace Nes
namespace Bus
namespace Proofs
open Nes Nes.Bus
/-- The RAM cell selected by an address is that address modulo 2048, so the 2 KiB of internal
    RAM repeats throughout its address range. -/
theorem ramOffset_toNat (a : UInt16) : (ramOffset a).toNat = a.toNat % 2048 := sorry
end Proofs
end Bus
end Nes
end
