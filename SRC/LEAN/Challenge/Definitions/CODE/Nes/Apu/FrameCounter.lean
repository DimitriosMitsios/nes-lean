-- copied from "CODE/Nes/Apu/FrameCounter.lean:55-68"
section
namespace Nes
namespace Apu
/-- APU frame counter state. -/
structure FrameCounter where
  /-- CPU cycles since the start of the current sequence. -/
  cycle : UInt16 := 0
  /-- Pending sequencer reset: ticks until it happens (0 = none; the reset happens on the
  tick that sees `1`). -/
  resetIn : UInt8 := 0
  /-- `$4017` bit 7: 5-step mode. -/
  mode5 : Bool := false
  /-- `$4017` bit 6: IRQ inhibit. -/
  inhibit : Bool := false
  /-- Frame interrupt flag (read in `$4015` bit 6). -/
  irq : Bool := false
  deriving Repr, Inhabited, DecidableEq
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/FrameCounter.lean:72-77"
section
namespace Nes
namespace Apu
namespace FrameCounter
/-- Quarter/half events performed when the sequencer reaches CPU cycle `c`. -/
@[inline] def eventsAt (m5 : Bool) (c : UInt16) : UInt8 :=
  if c == 7457 || c == 22371 then 1
  else if c == 14913 then 3
  else if m5 then (if c == 37281 then 3 else 0)
  else if c == 29829 then 3 else 0
end FrameCounter
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/FrameCounter.lean:79-92"
section
namespace Nes
namespace Apu
namespace FrameCounter
/-- One CPU cycle of the frame counter: new state and the packed event byte. -/
@[inline] def tick (fc : FrameCounter) : FrameCounter × UInt8 :=
  let r := fc.resetIn
  if r == 1 then
    ({ fc with cycle := 0, resetIn := 0 }, if fc.mode5 then 3 else 0)
  else
    let m5 := fc.mode5
    let c := fc.cycle + 1
    let irqStep := !m5 && (c == 29828 || c == 29829 || c == 29830)
    let wrap := if m5 then c ≥ 37282 else c ≥ 29830
    ({ fc with cycle := if wrap then 0 else c,
               resetIn := if r == 0 then 0 else r - 1,
               irq := fc.irq || (irqStep && !fc.inhibit) },
     eventsAt m5 c)
end FrameCounter
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/FrameCounter.lean:94-100"
section
namespace Nes
namespace Apu
namespace FrameCounter
/-- CPU write to `$4017`. `cpuOdd` is the parity of the write cycle (even → reset after 3
cycles, odd → after 4). -/
@[inline] def write4017 (fc : FrameCounter) (v : UInt8) (cpuOdd : Bool) : FrameCounter :=
  let inh := v &&& 0x40 != 0
  { fc with mode5 := v &&& 0x80 != 0, inhibit := inh,
            irq := fc.irq && !inh,
            resetIn := if cpuOdd then 4 else 3 }
end FrameCounter
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/FrameCounter.lean:102-103"
section
namespace Nes
namespace Apu
namespace FrameCounter
/-- Acknowledge the frame interrupt (the `$4015` read side effect). -/
@[inline] def clearIrq (fc : FrameCounter) : FrameCounter := { fc with irq := false }
end FrameCounter
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/FrameCounter.lean:105-106"
section
namespace Nes
namespace Apu
namespace FrameCounter
/-- The frame counter's contribution to the CPU IRQ line. -/
@[inline] def irqLine (fc : FrameCounter) : Bool := fc.irq
end FrameCounter
end Apu
end Nes
end
