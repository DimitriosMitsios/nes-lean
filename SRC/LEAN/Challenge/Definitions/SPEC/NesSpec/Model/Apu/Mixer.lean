import Challenge.Definitions.CODE.Nes.Apu.Mixer

-- copied from "SPEC/NesSpec/Model/Apu/Mixer.lean:7-8"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu
/-- Round half up: `⌊a / b + 1/2⌋`. -/
def roundFrac (a b : Nat) : Nat := (2 * a + b) / (2 * b)
end Proofs
end Apu
end Nes
end
