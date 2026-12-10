-- copied from "CODE/Nes/Input/Controller.lean:20-22"
section
namespace Nes
namespace Input
/-- Eight buttons packed in a byte: bit 0 = A, 1 = B, 2 = Select, 3 = Start, 4 = Up,
5 = Down, 6 = Left, 7 = Right (the order they are shifted out). -/
abbrev Buttons := UInt8
end Input
end Nes
end

-- copied from "CODE/Nes/Input/Controller.lean:26-27"
section
namespace Nes
namespace Input
namespace Buttons
/-- Bit `i` (0 or 1) of the button byte. -/
@[inline] def bit (b : Buttons) (i : UInt8) : UInt8 := (b >>> i) &&& 1
end Buttons
end Input
end Nes
end

-- copied from "CODE/Nes/Input/Controller.lean:44-47"
section
namespace Nes
namespace Input
/-- Which controller port: `$4016` or `$4017`. -/
inductive Port where
  | p1 | p2
  deriving DecidableEq, Repr, Inhabited
end Input
end Nes
end

-- copied from "CODE/Nes/Input/Controller.lean:49-52"
section
namespace Nes
namespace Input
/-- One controller's 8-bit shift register (bit 0 is the next bit out). -/
structure Pad where
  shift : UInt8 := 0
  deriving DecidableEq, Repr, Inhabited
end Input
end Nes
end

-- copied from "CODE/Nes/Input/Controller.lean:54-56"
section
namespace Nes
namespace Input
/-- Shift one bit out (D0) and fill bit 7 with 1. -/
@[inline] def Pad.read (p : Pad) : Pad × UInt8 :=
  ({ shift := (p.shift >>> 1) ||| 0x80 }, p.shift &&& 1)
end Input
end Nes
end

-- copied from "CODE/Nes/Input/Controller.lean:58-65"
section
namespace Nes
namespace Input
/-- Both ports: strobe latch, shift registers, and the live buttons the frontend sets. -/
structure State where
  strobe : Bool := false
  p1 : Pad := {}
  p2 : Pad := {}
  live1 : Buttons := 0
  live2 : Buttons := 0
  deriving DecidableEq, Repr, Inhabited
end Input
end Nes
end

-- copied from "CODE/Nes/Input/Controller.lean:69-71"
section
namespace Nes
namespace Input
namespace State
/-- Frontend: set the live buttons for both ports (once per frame). -/
@[inline] def setButtons (s : State) (b1 b2 : Buttons) : State :=
  { s with live1 := b1, live2 := b2 }
end State
end Input
end Nes
end

-- copied from "CODE/Nes/Input/Controller.lean:73-79"
section
namespace Nes
namespace Input
namespace State
/-- CPU write to `$4016`: bit 0 is the strobe. While the strobe is (or was) high the shift
registers reload from the live buttons; on the falling edge that reload is the latch. -/
@[inline] def write4016 (s : State) (v : UInt8) : State :=
  let st := v &&& 1 != 0
  if s.strobe || st then
    { s with strobe := st, p1 := { shift := s.live1 }, p2 := { shift := s.live2 } }
  else s
end State
end Input
end Nes
end

-- copied from "CODE/Nes/Input/Controller.lean:81-88"
section
namespace Nes
namespace Input
namespace State
/-- CPU read of `$4016` (`p1`) / `$4017` (`p2`): the D0 bit (`0`/`1`; mask `drivenMask`).
With the strobe high it is live button A and the state is unchanged. -/
@[inline] def read (s : State) (port : Port) : State × UInt8 :=
  if s.strobe then
    (s, match port with | .p1 => s.live1 &&& 1 | .p2 => s.live2 &&& 1)
  else match port with
    | .p1 => let (p, v) := s.p1.read; ({ s with p1 := p }, v)
    | .p2 => let (p, v) := s.p2.read; ({ s with p2 := p }, v)
end State
end Input
end Nes
end

-- copied from "CODE/Nes/Input/Controller.lean:90-97"
section
namespace Nes
namespace Input
namespace State
/-- `n` consecutive reads of one port, returning the final state and the values in order
(specification helper). -/
def readN (s : State) (port : Port) : Nat → State × List UInt8
  | 0 => (s, [])
  | n + 1 =>
    let (s', v) := s.read port
    let (s'', vs) := s'.readN port n
    (s'', v :: vs)
end State
end Input
end Nes
end
