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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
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
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem vectorFetch_no_hijack (st : IntState) (k : IntKind) (hk : k ≠ .nmi)
    (h : st.nmiPending = false) : st.vectorFetch k = (k.vector, st) := sorry
end Proofs
end Cpu
end Nes
end

-- statement from "PROOF/NesProofs/Specs/Interrupts.lean:10-14"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem interrupt_masking : NesSpec.interrupt_masking := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Interrupts.lean:16-20"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem nmi_hijack : NesSpec.nmi_hijack := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/Interrupts.lean:22-25"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem nmi_latency : NesSpec.nmi_latency := sorry
end NesProofs
end
