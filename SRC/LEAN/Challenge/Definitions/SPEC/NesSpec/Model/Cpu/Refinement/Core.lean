import Challenge.Definitions.CODE.Nes.Cpu.Micro

-- copied from "SPEC/NesSpec/Model/Cpu/Refinement/Core.lean:8-9"
section
namespace Nes
namespace Cpu
namespace Proofs
namespace Refinement
open Nes Nes.Cpu MicroState
/-- Add `k` cycles to a `runInstr` result. -/
def bump (k : Nat) (r : MicroState × Mem × Nat) : MicroState × Mem × Nat := (r.1, r.2.1, r.2.2 + k)
end Refinement
end Proofs
end Cpu
end Nes
end

-- copied from "SPEC/NesSpec/Model/Cpu/Refinement/Core.lean:15-18"
section
namespace Nes
namespace Cpu
namespace Proofs
namespace Refinement
open Nes Nes.Cpu MicroState
/-- Conditional micro-ops (the only ones `skips` can skip). -/
def isCond : MicroOp → Bool
  | .indexFixup | .branchTaken | .branchFixup => true
  | _ => false
end Refinement
end Proofs
end Cpu
end Nes
end
