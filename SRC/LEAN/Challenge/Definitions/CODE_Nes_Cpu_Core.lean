import Challenge.Definitions.CODE_Nes_Cpu_Interrupts
import Challenge.Definitions.CODE_Nes_Cpu_Micro

-- copied from "CODE/Nes/Cpu/Core.lean:48-51"
section
namespace Nes
namespace Cpu
/-- Is the instruction a conditional branch? -/
@[inline] def Instr.isBranch : Instr → Bool
  | .BPL | .BMI | .BVC | .BVS | .BCC | .BCS | .BNE | .BEQ => true
  | _ => false
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Core.lean:53-56"
section
namespace Nes
namespace Cpu
/-- Is this a 7-cycle interrupt-entry sequence (BRK included) rather than an instruction? -/
@[inline] def IntKind.isSeq : IntKind → Bool
  | .none => false
  | _ => true
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Core.lean:58-71"
section
namespace Nes
namespace Cpu
/-- The clocked CPU core. -/
structure Core where
  /-- The cycle-level micro-machine. -/
  ms : MicroState
  /-- Interrupt detectors. -/
  ints : IntState := IntState.init
  /-- 1-based cycle within the current instruction/sequence (cycles completed so far). -/
  cyc : UInt8 := 0
  /-- Kind of the current (or, at a boundary with `ms.intPending`, the next) sequence;
  `.none` for an ordinary instruction. -/
  kind : IntKind := .none
  /-- I flag at the start of the current instruction (for `pollIFlag`). -/
  iBefore : Bool := false
  deriving Repr, Inhabited
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Core.lean:78-85"
section
namespace Nes
namespace Cpu
namespace Core
/-- Decide at an instruction boundary: start an interrupt sequence if one is selected. -/
@[inline] def boundary (c : Core) : Core :=
  let k := c.ints.atBoundary
  let k := if c.ms.cpu.halted && k != .reset then IntKind.none else k
  if k.isSeq then
    { c with ints := c.ints.ack, kind := k,
             ms := c.ms.requestInterrupt k.vector k.suppressWrites }
  else c
end Core
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Core.lean:95-96"
section
namespace Nes
namespace Cpu
namespace Core
/-- The bus operation of this cycle. -/
@[inline] def busOp (c : Core) : BusOp := c.ms.busOp
end Core
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Core.lean:98-104"
section
namespace Nes
namespace Cpu
namespace Core
/-- Is the cycle just completed (`cyc`, machine now `ms`) an instruction's polling cycle? -/
@[inline] def pollAt (ms : MicroState) (cyc : UInt8) : Bool :=
  let e := decode ms.op
  if e.instr.isBranch then
    branchPollCycle cyc (branchCond ms.cpu e.instr && ms.crossed)
  else
    isPollCycle cyc (e.cycles + (if e.pageCross && ms.crossed then 1 else 0))
end Core
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Core.lean:106-130"
section
namespace Nes
namespace Cpu
namespace Core
/-- Finish the cycle announced by `busOp c` given the byte read `v` (ignored for writes) and
the interrupt lines of this cycle. -/
@[inline] def complete (c : Core) (lines : IntLines) (v : UInt8) : Core :=
  let ms0 := c.ms
  let start := ms0.pos == 0
  let ms := ms0.complete v
  let halted := start && ms.pos == 0
  let cyc : UInt8 := if start then 1 else c.cyc + 1
  let kind :=
    if start then
      if ms0.intPending then c.kind
      else if !halted && ms.op == 0 then IntKind.brk
      else IntKind.none
    else c.kind
  let iBefore := if start then ms0.cpu.i else c.iBefore
  let (ms, ints) :=
    if kind.isSeq && cyc == 5 then
      let (vec, st) := c.ints.vectorFetch kind
      ({ ms with vec := vec }, st)
    else (ms, c.ints)
  let poll := !kind.isSeq && !halted && pollAt ms cyc
  let iFlag := pollIFlag (decode ms.op).instr iBefore ms.cpu.i
  let ints := ints.sampleCycle lines iFlag poll
  let c' : Core := { ms, ints, cyc, kind, iBefore }
  if ms.pos == 0 then c'.boundary else c'
end Core
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Core.lean:132-136"
section
namespace Nes
namespace Cpu
namespace Core
/-- One cycle against flat memory. -/
@[inline] def cycle (c : Core) (lines : IntLines) (m : Mem) : Core × Mem :=
  match c.busOp with
  | .read a => (c.complete lines (m.read a), m)
  | .write a v => (c.complete lines v, m.write a v)
end Core
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Core.lean:144-149"
section
namespace Nes
namespace Cpu
namespace Core
/-- Run `fuel` cycles with constant interrupt lines. -/
def runCycles : Nat → Core → IntLines → Mem → Core × Mem
  | 0, c, _, m => (c, m)
  | fuel + 1, c, lines, m =>
    let (c', m') := c.cycle lines m
    runCycles fuel c' lines m'
end Core
end Cpu
end Nes
end
