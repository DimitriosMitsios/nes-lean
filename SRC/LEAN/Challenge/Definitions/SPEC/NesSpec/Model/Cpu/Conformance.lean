import Challenge.Definitions.CODE.Nes.Cpu.Isa

-- copied from "SPEC/NesSpec/Model/Cpu/Conformance.lean:7-13"
section
namespace Nes
namespace Cpu
namespace Proofs
open Nes.Cpu
/-- One SingleStepTests case: registers, listed RAM cells, cycle count. -/
structure HarteCase where
  init : State
  initRam : List (UInt16 × UInt8)
  final : State
  finalRam : List (UInt16 × UInt8)
  cycles : Nat
end Proofs
end Cpu
end Nes
end

-- copied from "SPEC/NesSpec/Model/Cpu/Conformance.lean:18-23"
section
namespace Nes
namespace Cpu
namespace Proofs
open Nes.Cpu
/-- For every memory holding the case's initial cells, `step` yields the final registers, the
final cells and the cycle count. -/
def HarteCase.Holds (c : HarteCase) : Prop :=
  ∀ m : Mem, (∀ cell ∈ c.initRam, m.read cell.1 = cell.2) →
    let r := step c.init m
    r.1 = c.final ∧ (∀ cell ∈ c.finalRam, r.2.1.read cell.1 = cell.2) ∧ r.2.2 = c.cycles
end Proofs
end Cpu
end Nes
end
