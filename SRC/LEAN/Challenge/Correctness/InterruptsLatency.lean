import Challenge.Definitions.CODE.Nes.Cpu.Core
import Challenge.Definitions.CODE.Nes.Cpu.Micro
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Interrupts
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.InterruptsHijack
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.InterruptsLatency
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Classes
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Core
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Prefix

-- statement from "PROOF/NesProofs/Cpu/InterruptsLatency.lean:213-219"
section
namespace Nes
namespace Cpu
namespace Proofs
open Nes Nes.Cpu IntState MicroState Refinement
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem lat_getD_mem {α} (a : Array α) (i : Nat) (d : α) (P : α → Bool) (h : a.all P = true)
    (hd : P d = true) : P (a.getD i d) = true := sorry
end Proofs
end Cpu
end Nes
end
