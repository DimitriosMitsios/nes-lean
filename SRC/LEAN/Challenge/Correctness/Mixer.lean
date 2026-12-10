import Challenge.Definitions.CODE.Nes.Apu.Mixer
import Challenge.Definitions.SPEC.NesSpec.Model.Apu.Mixer

-- statement from "PROOF/NesProofs/Apu/Mixer.lean:129-129"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu
/-- The table of pulse-channel mixer levels has exactly 31 entries. -/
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
/-- The 16-bit pulse mixer lookup table holds exactly the listed pulse level values, so no entry
    is truncated when stored as a 16-bit number. -/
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
/-- The 16-bit triangle/noise/DMC mixer lookup table holds exactly the listed level values, so
    no entry is truncated when stored as a 16-bit number. -/
theorem tndTable_levels : tndTable.toList.map UInt16.toNat = tndLevels := sorry
end Proofs
end Apu
end Nes
end
