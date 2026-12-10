import Challenge.Definitions.CODE.Nes.Cpu.Micro
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Core

-- statement from "PROOF/NesProofs/Cpu/Refinement/Core.lean:85-85"
section
namespace Nes
namespace Cpu
namespace Proofs
namespace Refinement
open Nes Nes.Cpu MicroState
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem curOp_eq (ms : MicroState) : ms.curOp = (uops ms.op).getD (ms.pos.toNat - 1) .jamHalt := sorry
end Refinement
end Proofs
end Cpu
end Nes
end
