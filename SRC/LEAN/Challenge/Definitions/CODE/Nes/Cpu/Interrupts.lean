import Challenge.Definitions.CODE.Nes.Cpu.Decode

-- copied from "CODE/Nes/Cpu/Interrupts.lean:72-77"
section
namespace Nes
namespace Cpu
/-- Interrupt input lines this cycle; `true` = asserted (pin pulled low). -/
structure IntLines where
  nmi : Bool
  irq : Bool
  reset : Bool
  deriving Repr, DecidableEq, Inhabited
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Interrupts.lean:79-83"
section
namespace Nes
namespace Cpu
/-- Kind of interrupt sequence to run at an instruction boundary (or `none` = fetch the next
opcode). `brk` is the software interrupt; it shares the IRQ vector but pushes B = 1. -/
inductive IntKind where
  | none | nmi | irq | brk | reset
  deriving Repr, DecidableEq, Inhabited
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Interrupts.lean:87-88"
section
namespace Nes
namespace Cpu
namespace IntKind
/-- NMI vector. -/
@[inline] def vecNmi : UInt16 := 0xFFFA
end IntKind
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Interrupts.lean:89-90"
section
namespace Nes
namespace Cpu
namespace IntKind
/-- RESET vector. -/
@[inline] def vecReset : UInt16 := 0xFFFC
end IntKind
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Interrupts.lean:91-92"
section
namespace Nes
namespace Cpu
namespace IntKind
/-- IRQ/BRK vector. -/
@[inline] def vecIrq : UInt16 := 0xFFFE
end IntKind
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Interrupts.lean:94-98"
section
namespace Nes
namespace Cpu
namespace IntKind
/-- Default vector (low byte address) of each sequence, before any hijack. -/
@[inline] def vector : IntKind → UInt16
  | .nmi => vecNmi
  | .reset => vecReset
  | .irq | .brk | .none => vecIrq
end IntKind
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Interrupts.lean:105-108"
section
namespace Nes
namespace Cpu
namespace IntKind
/-- RESET turns the three stack pushes into reads (SP still decremented by 3). -/
@[inline] def suppressWrites : IntKind → Bool
  | .reset => true
  | _ => false
end IntKind
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Interrupts.lean:110-113"
section
namespace Nes
namespace Cpu
namespace IntKind
/-- Whether the sequence's vector can be hijacked by a pending NMI (BRK and IRQ only). -/
@[inline] def hijackable : IntKind → Bool
  | .irq | .brk => true
  | _ => false
end IntKind
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Interrupts.lean:117-131"
section
namespace Nes
namespace Cpu
/-- Interrupt detector state, carried by the CPU between cycles. -/
structure IntState where
  /-- NMI line level sampled in the previous cycle (edge detection). -/
  nmiPrev : Bool
  /-- NMI edge detector output: an edge was seen and the NMI is not serviced yet. -/
  nmiPending : Bool
  /-- IRQ level detector output: the IRQ line level sampled this cycle. -/
  irqPending : Bool
  /-- RESET line was asserted; taken at the next boundary. -/
  resetPending : Bool
  /-- NMI detector output latched at the last polling point. -/
  pollNmi : Bool
  /-- IRQ detector output, masked by the I flag seen at the poll, latched at the last poll. -/
  pollIrq : Bool
  deriving Repr, DecidableEq, Inhabited
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Interrupts.lean:135-139"
section
namespace Nes
namespace Cpu
namespace IntState
/-- All detectors idle. (Power-up itself is driven by the caller running a RESET sequence;
set `resetPending := true` to request it through `atBoundary`.) -/
def init : IntState :=
  { nmiPrev := false, nmiPending := false, irqPending := false, resetPending := false,
    pollNmi := false, pollIrq := false }
end IntState
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Interrupts.lean:141-156"
section
namespace Nes
namespace Cpu
namespace IntState
/-- Per-cycle update. Call once per CPU cycle, *after* that cycle's bus operation, with the
lines as they stand in that cycle's φ2.
* NMI: `nmiPending` is set on a not-asserted → asserted edge and held until `vectorFetch`.
* IRQ: `irqPending` is the line level this cycle.
* RESET: latched into `resetPending`.
* If `isPollCycle` (the instruction's polling cycle, see `isPollCycle`/`branchPollCycle`;
  always `false` inside interrupt sequences) the outputs are latched into `pollNmi`/`pollIrq`,
  IRQ masked by `iFlag` = the I flag the poll sees (`pollIFlag`). -/
@[inline] def sampleCycle (st : IntState) (lines : IntLines) (iFlag : Bool)
    (isPollCycle : Bool) : IntState :=
  let nmiPending := st.nmiPending || (!st.nmiPrev && lines.nmi)
  let irqPending := lines.irq
  { nmiPrev := lines.nmi, nmiPending, irqPending,
    resetPending := st.resetPending || lines.reset,
    pollNmi := if isPollCycle then nmiPending else st.pollNmi,
    pollIrq := if isPollCycle then irqPending && !iFlag else st.pollIrq }
end IntState
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Interrupts.lean:158-165"
section
namespace Nes
namespace Cpu
namespace IntState
/-- Decision at an instruction boundary (after the last cycle of an instruction, instead of
fetching the next opcode). Priority RESET > NMI > IRQ. Pure: follow with `ack` when the
returned kind is not `none`. -/
@[inline] def atBoundary (st : IntState) : IntKind :=
  if st.resetPending then .reset
  else if st.pollNmi then .nmi
  else if st.pollIrq then .irq
  else .none
end IntState
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Interrupts.lean:167-171"
section
namespace Nes
namespace Cpu
namespace IntState
/-- Acknowledge the start of an interrupt sequence: clear the poll latches (and the RESET
request), so the handler's first instruction always runs before the next poll. The NMI edge
latch `nmiPending` is cleared later, by `vectorFetch`. -/
@[inline] def ack (st : IntState) : IntState :=
  { st with pollNmi := false, pollIrq := false, resetPending := false }
end IntState
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Interrupts.lean:173-181"
section
namespace Nes
namespace Cpu
namespace IntState
/-- Vector selection, called in **cycle 5** of the 7-cycle sequence (the P push), *before*
that cycle's `sampleCycle` — so it sees NMI edges sampled up to cycle 4. Returns the address
of the vector's low byte (fetched in cycle 6; high byte at `+1` in cycle 7) and the new state.
BRK/IRQ with an NMI pending are hijacked to $FFFA; NMI (own or hijacking) clears
`nmiPending`. The pushed B bit is unaffected by a hijack (use `kind.pushB`). -/
@[inline] def vectorFetch (st : IntState) (kind : IntKind) : UInt16 × IntState :=
  if kind == .nmi || (kind.hijackable && st.nmiPending) then
    (IntKind.vecNmi, { st with nmiPending := false })
  else (kind.vector, st)
end IntState
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Interrupts.lean:185-191"
section
namespace Nes
namespace Cpu
/-- The I flag value that the poll of instruction `op` sees: CLI, SEI and PLP change I only
after their poll, so it sees `iBefore`; every other instruction (notably RTI, which restores
P before its poll) is polled with `iAfter` = the I flag after the instruction. -/
@[inline] def pollIFlag (op : Instr) (iBefore iAfter : Bool) : Bool :=
  match op with
  | .CLI | .SEI | .PLP => iBefore
  | _ => iAfter
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Interrupts.lean:193-195"
section
namespace Nes
namespace Cpu
/-- Is 1-based `cycle` the polling cycle of a non-branch instruction of `total` cycles? It is
the second-to-last cycle (cycle 1 for a 2-cycle instruction). -/
@[inline] def isPollCycle (cycle total : UInt8) : Bool := cycle + 1 == total
end Cpu
end Nes
end

-- copied from "CODE/Nes/Cpu/Interrupts.lean:197-201"
section
namespace Nes
namespace Cpu
/-- Polling cycles of a branch: cycle 1 always (before the operand fetch), plus cycle 3 for a
taken branch crossing a page (before the PCH fix-up). A taken branch without page cross is
not polled in its second-to-last cycle (NESdev "CPU interrupts", branch quirk). -/
@[inline] def branchPollCycle (cycle : UInt8) (takenCross : Bool) : Bool :=
  cycle == 1 || (takenCross && cycle == 3)
end Cpu
end Nes
end
