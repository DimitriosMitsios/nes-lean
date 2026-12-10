import Challenge.Definitions.CODE_Nes_Apu_Dmc
import Challenge.Definitions.CODE_Nes_Apu_FrameCounter
import Challenge.Definitions.CODE_Nes_Apu_Mixer
import Challenge.Definitions.CODE_Nes_Apu_Units
import Challenge.Definitions.CODE_Nes_Bus_Dma
import Challenge.Definitions.CODE_Nes_Bus_Map
import Challenge.Definitions.CODE_Nes_Bus_OpenBus
import Challenge.Definitions.CODE_Nes_Cart_Ines
import Challenge.Definitions.CODE_Nes_Cart_Mappers_AxROM
import Challenge.Definitions.CODE_Nes_Cart_Mappers_MMC1
import Challenge.Definitions.CODE_Nes_Cart_Mappers_MMC3
import Challenge.Definitions.CODE_Nes_Cart_Mappers_NROM
import Challenge.Definitions.CODE_Nes_Cart_Mappers_UxROM
import Challenge.Definitions.CODE_Nes_Cart_Mirroring
import Challenge.Definitions.CODE_Nes_Cpu_Alu
import Challenge.Definitions.CODE_Nes_Cpu_Core
import Challenge.Definitions.CODE_Nes_Cpu_Decode
import Challenge.Definitions.CODE_Nes_Cpu_Interrupts
import Challenge.Definitions.CODE_Nes_Cpu_Isa
import Challenge.Definitions.CODE_Nes_Cpu_Micro
import Challenge.Definitions.CODE_Nes_Cpu_Types
import Challenge.Definitions.CODE_Nes_Input_Controller
import Challenge.Definitions.CODE_Nes_Ppu_Background
import Challenge.Definitions.CODE_Nes_Ppu_Loopy
import Challenge.Definitions.CODE_Nes_Ppu_Registers
import Challenge.Definitions.CODE_Nes_Ppu_Render
import Challenge.Definitions.CODE_Nes_Ppu_Sprites
import Challenge.Definitions.CODE_Nes_Ppu_Step
import Challenge.Definitions.CODE_Nes_Ppu_Timing
import Challenge.Definitions.CODE_Nes_Ppu_Types
import Challenge.Definitions.CODE_Nes_Prelude_Bits
import Challenge.Definitions.SPEC_NesSpec_Model_Apu_Dmc
import Challenge.Definitions.SPEC_NesSpec_Model_Apu_FrameCounter
import Challenge.Definitions.SPEC_NesSpec_Model_Apu_Mixer
import Challenge.Definitions.SPEC_NesSpec_Model_Cart_MMC1
import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_Conformance
import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_Decode
import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_Interrupts
import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_InterruptsHijack
import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_InterruptsLatency
import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_Refinement_Classes
import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_Refinement_Core
import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_Refinement_Prefix
import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_Stack
import Challenge.Definitions.SPEC_NesSpec_Model_Hoare_Examples_Homebrew
import Challenge.Definitions.SPEC_NesSpec_Model_Hoare_Logic
import Challenge.Definitions.SPEC_NesSpec_Model_Hoare_Rules
import Challenge.Definitions.SPEC_NesSpec_Model_Hoare_Tactics
import Challenge.Definitions.SPEC_NesSpec_Model_Input_Controller
import Challenge.Definitions.SPEC_NesSpec_Model_Ppu_Sprites
import Challenge.Definitions.SPEC_NesSpec_Model_System_Dma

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
