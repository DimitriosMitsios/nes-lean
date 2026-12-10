import Challenge.Definitions.SPEC.NesSpec.Model.Hoare.Logic

-- copied from "SPEC/NesSpec/Model/Hoare/Rules.lean:7-16"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The eight conditional-branch opcodes and their instruction. -/
inductive IsBranch : UInt8 → Instr → Prop
  | bpl : IsBranch 0x10 .BPL
  | bmi : IsBranch 0x30 .BMI
  | bvc : IsBranch 0x50 .BVC
  | bvs : IsBranch 0x70 .BVS
  | bcc : IsBranch 0x90 .BCC
  | bcs : IsBranch 0xB0 .BCS
  | bne : IsBranch 0xD0 .BNE
  | beq : IsBranch 0xF0 .BEQ
end Hoare
end Nes
end
