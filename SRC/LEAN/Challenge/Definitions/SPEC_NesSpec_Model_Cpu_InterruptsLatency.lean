import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_Interrupts
import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_InterruptsHijack

-- copied from "SPEC/NesSpec/Model/Cpu/InterruptsLatency.lean:9-14"
section
namespace Nes
namespace Cpu
namespace Proofs
open Nes Nes.Cpu IntState MicroState
/-- `MicroState.skips` as a function of the decoded entry, `crossed` and the branch condition. -/
def latSkip (e : Entry) (cr cond : Bool) : MicroOp → Bool
  | .indexFixup => e.pageCross && !cr
  | .branchTaken => !cond
  | .branchFixup => !(cond && cr)
  | _ => false
end Proofs
end Cpu
end Nes
end

-- copied from "SPEC/NesSpec/Model/Cpu/InterruptsLatency.lean:20-23"
section
namespace Nes
namespace Cpu
namespace Proofs
open Nes Nes.Cpu IntState MicroState
/-- Micro-ops that (may) change `crossed`. -/
def latSets : MicroOp → Bool
  | .fetchHiX | .fetchHiY | .ptrHiY | .branchFetch => true
  | _ => false
end Proofs
end Cpu
end Nes
end

-- copied from "SPEC/NesSpec/Model/Cpu/InterruptsLatency.lean:29-32"
section
namespace Nes
namespace Cpu
namespace Proofs
open Nes Nes.Cpu IntState MicroState
/-- Cycles completed when the next micro-op is `prog[p-1]`: the opcode fetch plus the
non-skipped micro-ops before it. -/
def latCnt (prog : MicroProgram) (e : Entry) (p : Nat) (cr cond : Bool) : Nat :=
  1 + ((prog.toList.take (p - 1)).filter (fun u => !latSkip e cr cond u)).length
end Proofs
end Cpu
end Nes
end

-- copied from "SPEC/NesSpec/Model/Cpu/InterruptsLatency.lean:38-42"
section
namespace Nes
namespace Cpu
namespace Proofs
open Nes Nes.Cpu IntState MicroState
/-- Reachable abstract positions: in range, not on a skipped micro-op, `crossed` only after a
setter. -/
def latJ (prog : MicroProgram) (e : Entry) (p : Nat) (cr cond : Bool) : Bool :=
  1 ≤ p && p ≤ prog.size && !latSkip e cr cond (prog.getD (p - 1) .jamHalt) &&
    (!cr || (prog.toList.take (p - 1)).any latSets)
end Proofs
end Cpu
end Nes
end

-- copied from "SPEC/NesSpec/Model/Cpu/InterruptsLatency.lean:48-61"
section
namespace Nes
namespace Cpu
namespace Proofs
open Nes Nes.Cpu IntState MicroState
/-- Invariant of a core in the middle of an ordinary (non-JAM) instruction, with no assumption
on the NMI detector (`LatInv` without `pend`/`poll`/`br`). -/
structure LatMid (c : Core) : Prop where
  kind : c.kind = .none
  halted : c.ms.cpu.halted = false
  nojam : classify (decode c.ms.op) ≠ .jam
  j : latJ (uops c.ms.op) (decode c.ms.op) c.ms.pos.toNat c.ms.crossed
    (branchCond c.ms.cpu (decode c.ms.op).instr) = true
  cnt : c.cyc = (latCnt (uops c.ms.op) (decode c.ms.op) c.ms.pos.toNat c.ms.crossed
    (branchCond c.ms.cpu (decode c.ms.op).instr)).toUInt8
  le : latCnt (uops c.ms.op) (decode c.ms.op) c.ms.pos.toNat c.ms.crossed
    (branchCond c.ms.cpu (decode c.ms.op).instr) ≤ c.ms.pos.toNat
  rst : c.ints.resetPending = false
  ip : c.ms.intPending = false
end Proofs
end Cpu
end Nes
end
