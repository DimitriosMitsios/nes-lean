import Challenge.Definitions.CODE.Nes.Apu.Mixer
import Challenge.Definitions.SPEC.NesSpec.Model.Apu.Mixer

-- statement from "PROOF/NesProofs/Apu/Mixer.lean:129-129"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem pulseLevels_length : pulseLevels.length = 31 := sorry
end Proofs
end Apu
end Nes
end

-- statement from "PROOF/NesProofs/Apu/Mixer.lean:125-125"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem pulseTable_levels : pulseTable.toList.map UInt16.toNat = pulseLevels := sorry
end Proofs
end Apu
end Nes
end

-- statement from "PROOF/NesProofs/Apu/Mixer.lean:127-127"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem tndTable_levels : tndTable.toList.map UInt16.toNat = tndLevels := sorry
end Proofs
end Apu
end Nes
end
