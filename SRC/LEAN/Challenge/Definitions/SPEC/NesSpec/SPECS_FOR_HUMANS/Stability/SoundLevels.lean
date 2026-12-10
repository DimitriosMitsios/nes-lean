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
