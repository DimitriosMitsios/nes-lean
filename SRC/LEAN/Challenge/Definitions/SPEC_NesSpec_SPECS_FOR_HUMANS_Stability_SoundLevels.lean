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

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Stability/SoundLevels.lean:40-43"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu Nes.Apu.Dmc
/-- One part of `NesSpec.sound_levels_in_range`: The sound sample channel's output level is always between 0 and 127. -/
def _root_.NesSpec.Parts.sound_levels_in_range.dmc_output_bounds : Prop :=
  ∀ (d : Dmc),
    (output d).toNat ≤ 127
end Proofs
end Apu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Stability/SoundLevels.lean:48-51"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu
/-- One part of `NesSpec.sound_levels_in_range`: For all channel levels in their ranges (tone, triangle and noise 0-15, sample 0-127), the mixed sound output lies between 0 and 1. -/
def _root_.NesSpec.Parts.sound_levels_in_range.T_APU_2_bounds : Prop :=
  ∀ {p1 p2 t n d : Nat} (h1 : p1 ≤ 15) (h2 : p2 ≤ 15) (ht : t ≤ 15) (hn : n ≤ 15) (hd : d ≤ 127),
    0 ≤ mix p1 p2 t n d ∧ mix p1 p2 t n d ≤ 1
end Proofs
end Apu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Stability/SoundLevels.lean:54-59"
section
/--PRIMARY SPEC
The sound output never goes out of range: the sample channel's level is always between 0 and 127, and for all channel levels in their ranges the mixed output lies between 0 and 1.
-/
def NesSpec.sound_levels_in_range : Prop :=
  NesSpec.Parts.sound_levels_in_range.dmc_output_bounds
  ∧ NesSpec.Parts.sound_levels_in_range.T_APU_2_bounds
end
