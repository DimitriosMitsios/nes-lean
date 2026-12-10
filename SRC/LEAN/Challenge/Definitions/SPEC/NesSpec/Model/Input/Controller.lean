import Challenge.Definitions.CODE.Nes.Input.Controller

-- copied from "SPEC/NesSpec/Model/Input/Controller.lean:7-10"
section
namespace Nes
namespace Input
namespace Proofs
open Nes.Input
/-- The live buttons of a port. -/
def liveOf (s : State) : Port → Buttons
  | .p1 => s.live1
  | .p2 => s.live2
end Proofs
end Input
end Nes
end

-- copied from "SPEC/NesSpec/Model/Input/Controller.lean:15-17"
section
namespace Nes
namespace Input
namespace Proofs
open Nes.Input
/-- The state after the game's latch sequence: set buttons, write 1, write 0. -/
def latched (s : State) (b1 b2 : Buttons) : State :=
  ((s.setButtons b1 b2).write4016 1).write4016 0
end Proofs
end Input
end Nes
end
