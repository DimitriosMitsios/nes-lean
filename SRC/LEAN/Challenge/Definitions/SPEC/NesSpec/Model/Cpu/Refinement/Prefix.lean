import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Core

-- copied from "SPEC/NesSpec/Model/Cpu/Refinement/Prefix.lean:8-11"
section
namespace Nes
namespace Cpu
namespace Proofs
namespace Refinement
open Nes Nes.Cpu MicroState
/-- Does the prefix of `mode` resolve an operand address? -/
def resolvesAddr : AddrMode → Bool
  | .imp | .acc | .imm | .rel => false
  | _ => true
end Refinement
end Proofs
end Cpu
end Nes
end

-- copied from "SPEC/NesSpec/Model/Cpu/Refinement/Prefix.lean:17-21"
section
namespace Nes
namespace Cpu
namespace Proofs
namespace Refinement
open Nes Nes.Cpu MicroState
/-- Operand bytes fetched (PC increments) by `modePrefix mode`. -/
def prefixPcInc : AddrMode → UInt16
  | .imp | .acc | .imm | .rel => 0
  | .zp | .zpx | .zpy | .indx | .indy => 1
  | .abs | .absx | .absy | .ind => 2
end Refinement
end Proofs
end Cpu
end Nes
end

-- copied from "SPEC/NesSpec/Model/Cpu/Refinement/Prefix.lean:27-30"
section
namespace Nes
namespace Cpu
namespace Proofs
namespace Refinement
open Nes Nes.Cpu MicroState
/-- Modes whose prefix ends in the (conditional) `indexFixup`. -/
def hasFixup : AddrMode → Bool
  | .absx | .absy | .indy => true
  | _ => false
end Refinement
end Proofs
end Cpu
end Nes
end

-- copied from "SPEC/NesSpec/Model/Cpu/Refinement/Prefix.lean:36-40"
section
namespace Nes
namespace Cpu
namespace Proofs
namespace Refinement
open Nes Nes.Cpu MicroState
/-- Index register added by an indexed mode. -/
def indexReg (s : State) : AddrMode → UInt8
  | .absx => s.x
  | .absy | .indy => s.y
  | _ => 0
end Refinement
end Proofs
end Cpu
end Nes
end

-- copied from "SPEC/NesSpec/Model/Cpu/Refinement/Prefix.lean:46-50"
section
namespace Nes
namespace Cpu
namespace Proofs
namespace Refinement
open Nes Nes.Cpu MicroState
/-- What the prefix leaves in `(addr, crossed)`: `Isa.resolve`'s effective address, except for
`JMP (ind)` whose prefix stops at the pointer (the suffix does the buggy indirection). -/
def prefixAddr (s : State) (m : Mem) : AddrMode → UInt16 × Bool
  | .ind => (m.read16 (s.pc + 1), false)
  | mode => resolve s m mode
end Refinement
end Proofs
end Cpu
end Nes
end

-- copied from "SPEC/NesSpec/Model/Cpu/Refinement/Prefix.lean:56-59"
section
namespace Nes
namespace Cpu
namespace Proofs
namespace Refinement
open Nes Nes.Cpu MicroState
/-- Cycles spent in `modePrefix mode`: one per micro-op, minus the skipped `indexFixup`
(read with `pageCross` that did not cross). -/
def prefixCycles (mode : AddrMode) (pageCross crossed : Bool) : Nat :=
  (modePrefix mode).size - (if hasFixup mode && pageCross && !crossed then 1 else 0)
end Refinement
end Proofs
end Cpu
end Nes
end

-- copied from "SPEC/NesSpec/Model/Cpu/Refinement/Prefix.lean:65-73"
section
namespace Nes
namespace Cpu
namespace Proofs
namespace Refinement
open Nes Nes.Cpu MicroState
/-- The machine just after the opcode fetch of an instruction starting in `s`, whose program is
`modePrefix mode ++ rest` with a non-empty, non-conditional-headed `rest`. -/
structure PreCtx (s : State) (ms : MicroState) (mode : AddrMode) (rest : MicroProgram) : Prop where
  pos : ms.pos = 1
  cpu : ms.cpu = { s with pc := s.pc + 1 }
  crossed : ms.crossed = false
  prog : uops ms.op = modePrefix mode ++ rest
  rest_ne : rest.size ≠ 0
  rest_nc : isCond (rest.getD 0 .jamHalt) = false
end Refinement
end Proofs
end Cpu
end Nes
end

-- copied from "SPEC/NesSpec/Model/Cpu/Refinement/Prefix.lean:79-92"
section
namespace Nes
namespace Cpu
namespace Proofs
namespace Refinement
open Nes Nes.Cpu MicroState
/-- Spec of an addressing prefix: running it takes `prefixCycles` cycles, only reads (memory is
unchanged), advances PC past the operand bytes, leaves `prefixAddr` in `addr`/`crossed` (for the
modes that resolve an address) and the un-indexed base in `base`, and stops at the suffix. -/
def PrefixSpec (mode : AddrMode) : Prop :=
  ∀ (s : State) (m : Mem) (ms : MicroState) (rest : MicroProgram) (f : Nat), PreCtx s ms mode rest →
    ∃ base data,
      let r := if resolvesAddr mode then prefixAddr s m mode else (ms.addr, ms.crossed)
      let k := prefixCycles mode (decode ms.op).pageCross r.2
      runInstr (f + k) ms m =
        bump k (runInstr f
          { ms with cpu := { s with pc := s.pc + 1 + prefixPcInc mode },
                    pos := (modePrefix mode).size.toUInt8 + 1,
                    addr := r.1, crossed := r.2, base := base, data := data } m) ∧
      (hasFixup mode = true → base = r.1 - (indexReg s mode).toUInt16)
end Refinement
end Proofs
end Cpu
end Nes
end
