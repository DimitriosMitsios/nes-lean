import Challenge.Definitions.PROOF.NesProofs.Hoare.Logic
import Challenge.Definitions.SPEC.NesSpec.Model.Hoare.Rules

-- statement from "PROOF/NesProofs/Hoare/Rules.lean:71-74"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem Triple.false_pre {Q : Assn} {e x : UInt16} : Triple (fun _ _ => False) e x Q := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Rules.lean:92-93"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem Triple.skip {P Q : Assn} {e : UInt16} (h : ∀ s m, P s m → Q s m) : Triple P e e Q := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Rules.lean:138-140"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem TripleM.skip {P Q : Assn} {e : UInt16} {F : Region} (h : ∀ s m, P s m → Q s m) :
    TripleM P e e Q F := sorry
end Hoare
end Nes
end
