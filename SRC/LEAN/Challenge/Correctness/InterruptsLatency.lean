import Challenge.Definitions.CODE_Nes_Cpu_Core
import Challenge.Definitions.CODE_Nes_Cpu_Micro
import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_Interrupts
import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_InterruptsHijack
import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_InterruptsLatency
import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_Refinement_Classes
import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_Refinement_Core
import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_Refinement_Prefix

-- statement from "PROOF/NesProofs/Cpu/InterruptsLatency.lean:213-219"
section
namespace Nes
namespace Cpu
namespace Proofs
open Nes Nes.Cpu IntState MicroState Refinement
/-- If every element of an array satisfies a property and the default value also does, then the element read at any index (or the default when out of range) satisfies it. -/
theorem lat_getD_mem {α} (a : Array α) (i : Nat) (d : α) (P : α → Bool) (h : a.all P = true)
    (hd : P d = true) : P (a.getD i d) = true := sorry
end Proofs
end Cpu
end Nes
end
