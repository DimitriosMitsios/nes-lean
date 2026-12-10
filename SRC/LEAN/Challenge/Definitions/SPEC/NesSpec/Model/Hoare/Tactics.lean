import Challenge.Definitions.SPEC.NesSpec.Model.Hoare.Rules

-- copied from "SPEC/NesSpec/Model/Hoare/Tactics.lean:7-8"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The code bytes of the example at `$8000`. -/
def exCode : List UInt8 := [0xA9, 0x05, 0x85, 0x10]
end Hoare
end Nes
end
