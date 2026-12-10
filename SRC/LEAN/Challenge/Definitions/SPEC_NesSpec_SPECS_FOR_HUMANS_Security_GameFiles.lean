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

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Security/GameFiles.lean:39-44"
section
namespace Nes
namespace Cart
/--PRIMARY SPEC
A file of at least 4 bytes that does not start with the NES file signature ('NES' followed by byte $1A) is rejected and never loaded as a game.
-/
def _root_.NesSpec.rejects_non_nes_files : Prop :=
  ∀ (b : ByteArray) (hb : 4 ≤ b.size) (bad : ¬ (b[0] = 0x4E ∧ b[1] = 0x45 ∧ b[2] = 0x53 ∧ b[3] = 0x1A)),
    parse b = none
end Cart
end Nes
end
