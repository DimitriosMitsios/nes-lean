import Challenge.Definitions.CODE.Nes.Apu.Dmc
import Challenge.Definitions.CODE.Nes.Apu.FrameCounter
import Challenge.Definitions.CODE.Nes.Apu.Mixer
import Challenge.Definitions.CODE.Nes.Apu.Units
import Challenge.Definitions.CODE.Nes.Bus.Dma
import Challenge.Definitions.CODE.Nes.Bus.Map
import Challenge.Definitions.CODE.Nes.Bus.OpenBus
import Challenge.Definitions.CODE.Nes.Cart.Ines
import Challenge.Definitions.CODE.Nes.Cart.Mappers.AxROM
import Challenge.Definitions.CODE.Nes.Cart.Mappers.MMC1
import Challenge.Definitions.CODE.Nes.Cart.Mappers.MMC3
import Challenge.Definitions.CODE.Nes.Cart.Mappers.NROM
import Challenge.Definitions.CODE.Nes.Cart.Mappers.UxROM
import Challenge.Definitions.CODE.Nes.Cart.Mirroring
import Challenge.Definitions.CODE.Nes.Cpu.Alu
import Challenge.Definitions.CODE.Nes.Cpu.Core
import Challenge.Definitions.CODE.Nes.Cpu.Decode
import Challenge.Definitions.CODE.Nes.Cpu.Interrupts
import Challenge.Definitions.CODE.Nes.Cpu.Isa
import Challenge.Definitions.CODE.Nes.Cpu.Micro
import Challenge.Definitions.CODE.Nes.Cpu.Types
import Challenge.Definitions.CODE.Nes.Input.Controller
import Challenge.Definitions.CODE.Nes.Ppu.Background
import Challenge.Definitions.CODE.Nes.Ppu.Loopy
import Challenge.Definitions.CODE.Nes.Ppu.Registers
import Challenge.Definitions.CODE.Nes.Ppu.Render
import Challenge.Definitions.CODE.Nes.Ppu.Sprites
import Challenge.Definitions.CODE.Nes.Ppu.Step
import Challenge.Definitions.CODE.Nes.Ppu.Timing
import Challenge.Definitions.CODE.Nes.Ppu.Types
import Challenge.Definitions.CODE.Nes.Prelude.Bits
import Challenge.Definitions.SPEC.NesSpec.Model.Apu.Dmc
import Challenge.Definitions.SPEC.NesSpec.Model.Apu.FrameCounter
import Challenge.Definitions.SPEC.NesSpec.Model.Apu.Mixer
import Challenge.Definitions.SPEC.NesSpec.Model.Cart.MMC1
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Conformance
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Decode
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Interrupts
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.InterruptsHijack
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.InterruptsLatency
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Classes
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Core
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Prefix
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Stack
import Challenge.Definitions.SPEC.NesSpec.Model.Hoare.Examples.Homebrew
import Challenge.Definitions.SPEC.NesSpec.Model.Hoare.Logic
import Challenge.Definitions.SPEC.NesSpec.Model.Hoare.Rules
import Challenge.Definitions.SPEC.NesSpec.Model.Hoare.Tactics
import Challenge.Definitions.SPEC.NesSpec.Model.Input.Controller
import Challenge.Definitions.SPEC.NesSpec.Model.Ppu.Sprites
import Challenge.Definitions.SPEC.NesSpec.Model.System.Dma

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Console.lean:240-244"
section
namespace Nes
namespace Input
namespace Proofs
open Nes.Input
/-- One part of `NesSpec.controllers`: After the game latches the controllers, the first 8 reads of a controller port return its 8 buttons one at a time, in the standard order (A, B, Select, Start, Up, Down, Left, Right). -/
def _root_.NesSpec.Parts.controllers.controller_reads_in_order : Prop :=
  ∀ (s : State) (b1 b2 : Buttons) (port : Port),
    ((latched s b1 b2).readN port 8).2 =
    (List.range 8).map fun i => Buttons.bit (match port with | .p1 => b1 | .p2 => b2) i.toUInt8
end Proofs
end Input
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Console.lean:249-252"
section
namespace Nes
namespace Input
namespace Proofs
open Nes.Input
/-- One part of `NesSpec.controllers`: After those 8 reads, every further read of the port returns 1, as on an official controller. -/
def _root_.NesSpec.Parts.controllers.controller_after_8 : Prop :=
  ∀ (s : State) (b1 b2 : Buttons) (port : Port) (k : Nat),
    ((((latched s b1 b2).readN port 8).1).readN port k).2 = List.replicate k 1
end Proofs
end Input
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Console.lean:257-260"
section
namespace Nes
namespace Input
namespace Proofs
open Nes.Input
/-- One part of `NesSpec.controllers`: While the latch signal is held on, reading a controller returns the live state of button A and changes nothing. -/
def _root_.NesSpec.Parts.controllers.controller_strobe_high : Prop :=
  ∀ (s : State) (h : s.strobe = true) (port : Port),
    s.read port = (s, liveOf s port &&& 1)
end Proofs
end Input
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Console.lean:263-269"
section
/--PRIMARY SPEC
Controllers are read as on the real console: after the game latches them, eight reads return the eight buttons in the standard order and later reads return 1; while the latch is held, reads return the live A button and change nothing.
-/
def NesSpec.controllers : Prop :=
  NesSpec.Parts.controllers.controller_reads_in_order
  ∧ NesSpec.Parts.controllers.controller_after_8
  ∧ NesSpec.Parts.controllers.controller_strobe_high
end
