import Challenge.Definitions.CODE.Nes.Cpu.Micro
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Core

-- statement from "PROOF/NesProofs/Cpu/Refinement/Core.lean:85-85"
section
namespace Nes
namespace Cpu
namespace Proofs
namespace Refinement
open Nes Nes.Cpu MicroState
/-- The micro-operation a cycle-level CPU state runs next is the entry at position pos - 1 of
    its opcode's micro-program, or the halt operation if that position is out of range. -/
theorem curOp_eq (ms : MicroState) : ms.curOp = (uops ms.op).getD (ms.pos.toNat - 1) .jamHalt := sorry
end Refinement
end Proofs
end Cpu
end Nes
end
