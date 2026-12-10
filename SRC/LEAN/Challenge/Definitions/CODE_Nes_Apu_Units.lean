-- copied from "CODE/Nes/Apu/Units.lean:57-61"
section
namespace Nes
namespace Apu
/-- Length counter (NESdev "APU Length Counter"). -/
structure Length where
  counter : UInt8 := 0
  halt : Bool := false
  deriving Repr, DecidableEq, Inhabited
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Units.lean:69-71"
section
namespace Nes
namespace Apu
namespace Length
/-- Half-frame clock: decrement unless halted or already 0. -/
@[inline] def halfFrame (l : Length) : Length :=
  { l with counter := if l.halt || l.counter == 0 then l.counter else l.counter - 1 }
end Length
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Units.lean:84-93"
section
namespace Nes
namespace Apu
/-- Envelope generator (NESdev "APU Envelope"). -/
structure Envelope where
  start : Bool := false
  loop : Bool := false
  constVol : Bool := false
  /-- V: constant volume, and the divider's reload value. -/
  volume : UInt8 := 0
  divider : UInt8 := 0
  decay : UInt8 := 0
  deriving Repr, DecidableEq, Inhabited
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Units.lean:101-103"
section
namespace Nes
namespace Apu
namespace Envelope
/-- Decay-level clock: count down to 0, then wrap to 15 if looping, else hold 0. -/
@[inline] def nextDecay (decay : UInt8) (loop : Bool) : UInt8 :=
  if decay != 0 then decay - 1 else if loop then 15 else 0
end Envelope
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Units.lean:105-110"
section
namespace Nes
namespace Apu
namespace Envelope
/-- Quarter-frame clock. -/
@[inline] def quarterFrame (e : Envelope) : Envelope :=
  let z := e.divider == 0
  { e with start := false,
           divider := if e.start || z then e.volume else e.divider - 1,
           decay := if e.start then 15 else if z then nextDecay e.decay e.loop else e.decay }
end Envelope
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Units.lean:112-113"
section
namespace Nes
namespace Apu
namespace Envelope
/-- Envelope volume (0..15). -/
@[inline] def output (e : Envelope) : UInt8 := if e.constVol then e.volume else e.decay
end Envelope
end Apu
end Nes
end
