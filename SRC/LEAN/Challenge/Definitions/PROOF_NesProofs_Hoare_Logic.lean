import Challenge.Definitions.CODE_Nes_Cpu_Isa
import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_Stack
import Challenge.Definitions.SPEC_NesSpec_Model_Hoare_Logic

-- copied from "PROOF/NesProofs/Hoare/Logic.lean:104-105"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- Union of regions. -/
def Region.union (A B : Region) : Region := fun a => A a ∨ B a
end Hoare
end Nes
end

-- copied from "PROOF/NesProofs/Hoare/Logic.lean:107-108"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- `A ⊆ B`. -/
def Region.Sub (A B : Region) : Prop := ∀ a, A a → B a
end Hoare
end Nes
end

-- copied from "PROOF/NesProofs/Hoare/Logic.lean:171-174"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- `Triple` that also fixes the cycle count of the run to exactly `c`. -/
def CTriple (P : Assn) (entry exit : UInt16) (Q : Assn) (c : Nat) : Prop :=
  ∀ s m, P s m → s.pc = entry →
    ∃ n, (steps n s m).1.pc = exit ∧ Q (steps n s m).1 (steps n s m).2.1 ∧ (steps n s m).2.2 = c
end Hoare
end Nes
end
