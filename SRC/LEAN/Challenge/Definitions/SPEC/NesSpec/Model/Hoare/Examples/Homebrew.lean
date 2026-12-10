import Challenge.Definitions.SPEC.NesSpec.Model.Hoare.Tactics

-- copied from "SPEC/NesSpec/Model/Hoare/Examples/Homebrew.lean:7-8"
section
namespace Nes
namespace Hoare
namespace Examples
open Nes Nes.Cpu Nes.Cpu.Proofs Nes.Hoare
/-- The tail's classification of the counter's high byte. -/
def hb_classify (y : UInt8) : UInt8 := if y - 10 < 3 then y - 10 else 3
end Examples
end Hoare
end Nes
end
