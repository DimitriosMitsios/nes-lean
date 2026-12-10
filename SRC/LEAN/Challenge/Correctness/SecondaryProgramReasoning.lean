import Challenge.Definitions.PROOF.NesProofs.Hoare.Logic
import Challenge.Definitions.SPEC.NesSpec.Model.Hoare.Rules
import Challenge.Definitions.SPEC.NesSpec.SECONDARY_SPECS.ProgramReasoning

-- statement from "PROOF/NesProofs/Specs/SecondaryProgramReasoning.lean:8-9"
section
namespace NesProofs
/-- Program-reasoning rule (loop): if each round from loop head h in a state satisfying
    invariant I either returns to h with I and a smaller measure or reaches exit x with Q, then
    from every I-state at h the program reaches x with Q. -/
theorem Triple_loop : NesSpec.Triple_loop := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryProgramReasoning.lean:11-12"
section
namespace NesProofs
/-- Program-reasoning rule (sequence): if code takes every state satisfying P from address e to
    address mid with R, and from mid to x with Q, then it takes every P-state from e to x with
    Q. -/
theorem Triple_seq : NesSpec.Triple_seq := sorry
end NesProofs
end
