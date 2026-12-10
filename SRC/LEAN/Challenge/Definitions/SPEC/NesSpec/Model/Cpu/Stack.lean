import Challenge.Definitions.CODE.Nes.Cpu.Isa

-- copied from "SPEC/NesSpec/Model/Cpu/Stack.lean:7-8"
section
namespace Nes
namespace Cpu
namespace Proofs
open Nes Nes.Cpu
/-- Address of the stack cell for stack pointer `sp`. -/
@[inline] def stackAddr (sp : UInt8) : UInt16 := 0x100 ||| sp.toUInt16
end Proofs
end Cpu
end Nes
end
