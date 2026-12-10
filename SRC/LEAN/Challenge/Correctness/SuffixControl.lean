import Challenge.Definitions.CODE_Nes_Cpu_Micro
import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_Refinement_Classes
import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_Refinement_Core
import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_Refinement_Prefix

-- statement from "PROOF/NesProofs/Cpu/Refinement/SuffixControl.lean:42-46"
section
namespace Nes
namespace Cpu
namespace Proofs
namespace Refinement
open Nes Nes.Cpu MicroState
/-- Writing a byte to one memory address does not change what is read at any different address. -/
theorem ctl_read_write_ne (m : Mem) (a b : UInt16) (v : UInt8) (hab : a ≠ b) :
    (m.write b v).read a = m.read a := sorry
end Refinement
end Proofs
end Cpu
end Nes
end
