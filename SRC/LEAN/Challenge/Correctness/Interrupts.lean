import Challenge.Definitions.CODE.Nes.Cpu.Core
import Challenge.Definitions.CODE.Nes.Cpu.Micro
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Interrupts
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.InterruptsHijack
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.InterruptsLatency
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Classes
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Core
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Prefix
import Challenge.Definitions.SPEC.NesSpec.SPECS_FOR_HUMANS.Correctness.Interrupts

-- statement from "PROOF/NesProofs/Cpu/Interrupts.lean:77-77"
section
namespace Nes
namespace Cpu
namespace Proofs
open Nes Nes.Cpu IntState MicroState Refinement
/-- Acknowledging the start of an interrupt sequence clears the latched IRQ poll result. -/
theorem ack_pollIrq (st : IntState) : st.ack.pollIrq = false := sorry
end Proofs
end Cpu
end Nes
end

-- statement from "PROOF/NesProofs/Cpu/Interrupts.lean:132-146"
section
namespace Nes
namespace Cpu
namespace Proofs
open Nes Nes.Cpu IntState MicroState Refinement
/-- At an instruction boundary with an interrupt requested and stack writes enabled, the
    cycle-level CPU takes 7 cycles, pushes PC and status (bit 5 set), sets I, lowers SP by 3 and
    jumps to the vector stored at the requested address. -/
theorem entry_micro (ms : MicroState) (m : Mem) (f : Nat) (hpos : ms.pos = 0)
    (hint : ms.intPending = true) (hsw : ms.suppressWrites = false) :
    let s := ms.cpu
    let m' := entryMem s m (s.p ||| 0x20)
    let r := runInstr (f + 7) ms m
    r.2.2 = 7 ∧ r.2.1 = m' ∧ r.1.pos = 0 ∧
      r.1.cpu = entryCpu s (UInt16.ofLoHi (m'.read ms.vec) (m'.read (ms.vec + 1))) := sorry
end Proofs
end Cpu
end Nes
end

-- statement from "PROOF/NesProofs/Cpu/Interrupts.lean:97-100"
section
namespace Nes
namespace Cpu
namespace Proofs
open Nes Nes.Cpu IntState MicroState Refinement
/-- When an NMI sequence fetches its vector, it uses the NMI vector at $FFFA and clears the
    pending-NMI flag, leaving the rest of the interrupt state unchanged. -/
theorem vectorFetch_nmi (st : IntState) :
    st.vectorFetch .nmi = (IntKind.vecNmi, { st with nmiPending := false }) := sorry
end Proofs
end Cpu
end Nes
end

-- statement from "PROOF/NesProofs/Cpu/Interrupts.lean:92-95"
section
namespace Nes
namespace Cpu
namespace Proofs
open Nes Nes.Cpu IntState MicroState Refinement
/-- For an interrupt sequence other than NMI, when no NMI is pending, the vector fetch uses that
    sequence's own default vector and leaves the interrupt state unchanged. -/
theorem vectorFetch_no_hijack (st : IntState) (k : IntKind) (hk : k ≠ .nmi)
    (h : st.nmiPending = false) : st.vectorFetch k = (k.vector, st) := sorry
end Proofs
end Cpu
end Nes
end

-- statement from "PROOF/NesProofs/Specs/Interrupts.lean:10-14"
section
namespace NesProofs
/-- While the interrupt-disable flag is set and no instruction clears it (CLI, PLP or RTI), an
    ordinary interrupt request is never taken, whatever the interrupt lines do. -/
theorem interrupt_masking : NesSpec.interrupt_masking := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Interrupts.lean:16-20"
section
namespace NesProofs
/-- When a non-maskable interrupt arrives while a BRK or an ordinary interrupt is starting, the
    processor behaves like the real chip: if it arrives before the address is fetched it takes
    over (the NMI handler runs and the NMI is consumed); if it arrives later the original
    handler starts and the NMI stays pending; with no NMI the ordinary interrupt handler at
    $FFFE runs. -/
theorem nmi_hijack : NesSpec.nmi_hijack := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Interrupts.lean:22-25"
section
namespace NesProofs
/-- A non-maskable interrupt is never lost: once the signal's edge is seen it stays pending
    until it is served, and an NMI arriving during an ordinary interrupt sequence starts the NMI
    handler (from the address stored at $FFFA, with interrupts masked) within a bounded number
    of cycles. -/
theorem nmi_latency : NesSpec.nmi_latency := sorry
end NesProofs
end
