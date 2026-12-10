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

-- copied from "SPEC/NesSpec/SECONDARY_SPECS/MMC1Chip.lean:41-48"
section
namespace Nes
namespace Cart
namespace Mmc1
/--SECONDARY SPEC
On the MMC1 cartridge chip, five writes with bit 7 clear, starting from an empty shift register, store the five data bits (first write = lowest bit) into the register chosen by the fifth write's address, and leave the shift register empty.
-/
def _root_.NesSpec.T_CART_3_commit_serial : Prop :=
  ∀ (s : State) (h₀ : s.shift = 0) (hc : s.count = 0) (a₁ a₂ a₃ a₄ a₅ : UInt16) (v₁ v₂ v₃ v₄ v₅ : UInt8) (h₁ : v₁ &&& 0x80 = 0) (h₂ : v₂ &&& 0x80 = 0) (h₃ : v₃ &&& 0x80 = 0) (h₄ : v₄ &&& 0x80 = 0) (h₅ : v₅ &&& 0x80 = 0),
    let s' := serialWrite (serialWrite (serialWrite (serialWrite (serialWrite s a₁ v₁) a₂ v₂)
      a₃ v₃) a₄ v₄) a₅ v₅
    getReg s' (regIdx a₅) = serialValue v₁ v₂ v₃ v₄ v₅ ∧ s'.shift = 0 ∧ s'.count = 0
end Mmc1
end Cart
end Nes
end

-- copied from "SPEC/NesSpec/SECONDARY_SPECS/MMC1Chip.lean:52-58"
section
namespace Nes
namespace Cart
namespace Mmc1
/--SECONDARY SPEC
On the MMC1 cartridge chip, a write with bit 7 set empties the shift register and selects program-bank mode 3.
-/
def _root_.NesSpec.T_CART_3_reset_serial : Prop :=
  ∀ (s : State) (a : UInt16) (v : UInt8) (hv : v &&& 0x80 ≠ 0),
    (serialWrite s a v).shift = 0 ∧ (serialWrite s a v).count = 0 ∧
    prgMode (serialWrite s a v) = 3
end Mmc1
end Cart
end Nes
end
