import Challenge.Definitions.CODE.Nes.Bus.Map

-- statement from "PROOF/NesProofs/Bus/Mirroring.lean:154-159"
section
namespace Nes
namespace Bus
namespace Proofs
open Nes Nes.Bus
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem ramOffset_toNat (a : UInt16) : (ramOffset a).toNat = a.toNat % 2048 := sorry
end Proofs
end Bus
end Nes
end
