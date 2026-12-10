import Challenge.Definitions.PROOF.NesProofs.Hoare.Logic
import Challenge.Definitions.SPEC.NesSpec.Model.Hoare.Rules

-- statement from "PROOF/NesProofs/Hoare/Rules.lean:71-74"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- If from every state satisfying P the CPU reaches a state satisfying R in finitely many
    instructions, and one more instruction from any R-state gives a Q-state, then from every
    P-state the CPU reaches a Q-state in finitely many instructions. -/
theorem Reach.then_step {P R Q : Assn} (h₁ : Reach P R)
    (h₂ : ∀ s m, R s m → Q (step s m).1 (step s m).2.1) : Reach P Q := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Rules.lean:95-100"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- Program-reasoning rule (case split): if code runs from address e to x establishing Q both
    from states satisfying P and a condition C and from states satisfying P and not C, then it
    does so from every P-state. -/
theorem Triple.cases {P Q : Assn} {e x : UInt16} (C : Assn)
    (h₁ : Triple (fun s m => P s m ∧ C s m) e x Q) (h₂ : Triple (fun s m => P s m ∧ ¬ C s m) e x Q) :
    Triple P e x Q := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Rules.lean:102-104"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- Program-reasoning rule: if for every value v the code runs from address e to x establishing
    Q from states satisfying P(v), then it does so from every state satisfying P(v) for some v. -/
theorem Triple.exists_pre {α : Sort _} {P : α → Assn} {Q : Assn} {e x : UInt16}
    (h : ∀ v, Triple (P v) e x Q) : Triple (fun s m => ∃ v, P v s m) e x Q := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Rules.lean:106-107"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- Program-reasoning rule: a correctness triple from address e to x holds trivially when the
    precondition is unsatisfiable (false). -/
theorem Triple.false_pre {Q : Assn} {e x : UInt16} : Triple (fun _ _ => False) e x Q := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Rules.lean:92-93"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- Program-reasoning rule (skip): if P implies Q, then every P-state at address e already
    satisfies Q at e, with no instructions run. -/
theorem Triple.skip {P Q : Assn} {e : UInt16} (h : ∀ s m, P s m → Q s m) : Triple P e e Q := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Rules.lean:138-140"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- Program-reasoning rule: if code runs from address e to x establishing Q while modifying
    memory only inside region F, the same holds for any region G that contains F. -/
theorem TripleM.mono {P Q : Assn} {e x : UInt16} {F G : Region} (h : TripleM P e x Q F)
    (hFG : Region.Sub F G) : TripleM P e x Q G := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Rules.lean:127-132"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- Program-reasoning rule (sequence, with memory footprint): if code goes from e to mid turning
    P into R and from mid to x turning R into Q, each modifying memory only inside region F,
    then it goes from e to x turning P into Q, modifying only F. -/
theorem TripleM.seq {P R Q : Assn} {e mid x : UInt16} {F : Region} (h₁ : TripleM P e mid R F)
    (h₂ : TripleM R mid x Q F) : TripleM P e x Q F := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Rules.lean:142-143"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- Program-reasoning rule (skip, with memory footprint): if P implies Q, then every P-state at
    address e satisfies Q at e with no instructions run and no memory modified, for any region
    F. -/
theorem TripleM.skip {P Q : Assn} {e : UInt16} {F : Region} (h : ∀ s m, P s m → Q s m) :
    TripleM P e e Q F := sorry
end Hoare
end Nes
end
