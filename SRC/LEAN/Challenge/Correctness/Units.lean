import Challenge.Definitions.CODE.Nes.Apu.Units

-- statement from "PROOF/NesProofs/Apu/Units.lean:39-40"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem envelope_const (e : Envelope) (h : e.constVol = true) : e.output = e.volume := sorry
end Proofs
end Apu
end Nes
end

-- statement from "PROOF/NesProofs/Apu/Units.lean:55-57"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem envelope_hold (e : Envelope) (hs : e.start = false) (hd : e.divider = 0)
    (hz : e.decay = 0) (hl : e.loop = false) : e.quarterFrame.decay = 0 := sorry
end Proofs
end Apu
end Nes
end

-- statement from "PROOF/NesProofs/Apu/Units.lean:51-53"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem envelope_loop (e : Envelope) (hs : e.start = false) (hd : e.divider = 0)
    (hz : e.decay = 0) (hl : e.loop = true) : e.quarterFrame.decay = 15 := sorry
end Proofs
end Apu
end Nes
end

-- statement from "PROOF/NesProofs/Apu/Units.lean:42-45"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem envelope_start (e : Envelope) (h : e.start = true) :
    e.quarterFrame.decay = 15 ∧ e.quarterFrame.divider = e.volume ∧
      e.quarterFrame.start = false := sorry
end Proofs
end Apu
end Nes
end

-- statement from "PROOF/NesProofs/Apu/Units.lean:47-49"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem envelope_step (e : Envelope) (hs : e.start = false) (hd : e.divider = 0)
    (hz : e.decay ≠ 0) : e.quarterFrame.decay = e.decay - 1 := sorry
end Proofs
end Apu
end Nes
end

-- statement from "PROOF/NesProofs/Apu/Units.lean:35-37"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem length_dec (l : Length) (h : l.halt = false) (hc : l.counter ≠ 0) :
    l.halfFrame.counter = l.counter - 1 := sorry
end Proofs
end Apu
end Nes
end
