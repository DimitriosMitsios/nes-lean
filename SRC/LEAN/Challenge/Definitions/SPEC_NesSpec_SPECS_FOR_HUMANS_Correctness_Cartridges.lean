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

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Cartridges.lean:96-101"
section
namespace Nes
namespace Cart
namespace Mmc1
/-- One part of `NesSpec.mmc1_chip`: On the MMC1 cartridge chip, five register writes with bit 7 clear, starting from an empty shift register, store the five data bits (first write = lowest bit) into the register chosen by the fifth write's address, and leave the shift register empty. -/
def _root_.NesSpec.Parts.mmc1_chip.T_CART_3_commit : Prop :=
  ∀ (rom : Rom) (s : State) (h₀ : s.shift = 0) (hc : s.count = 0) (a₁ a₂ a₃ a₄ a₅ : UInt16) (v₁ v₂ v₃ v₄ v₅ : UInt8) (ha₁ : 0x8000 ≤ a₁) (ha₂ : 0x8000 ≤ a₂) (ha₃ : 0x8000 ≤ a₃) (ha₄ : 0x8000 ≤ a₄) (ha₅ : 0x8000 ≤ a₅) (h₁ : v₁ &&& 0x80 = 0) (h₂ : v₂ &&& 0x80 = 0) (h₃ : v₃ &&& 0x80 = 0) (h₄ : v₄ &&& 0x80 = 0) (h₅ : v₅ &&& 0x80 = 0),
    let s' := regWrite rom (regWrite rom (regWrite rom (regWrite rom (regWrite rom s a₁ v₁)
      a₂ v₂) a₃ v₃) a₄ v₄) a₅ v₅
    getReg s' (regIdx a₅) = serialValue v₁ v₂ v₃ v₄ v₅ ∧ s'.shift = 0 ∧ s'.count = 0
end Mmc1
end Cart
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Cartridges.lean:105-109"
section
namespace Nes
namespace Cart
namespace Mmc1
/-- One part of `NesSpec.mmc1_chip`: On the MMC1 cartridge chip, a register write with bit 7 set empties the shift register and selects program-bank mode 3. -/
def _root_.NesSpec.Parts.mmc1_chip.T_CART_3_reset : Prop :=
  ∀ (rom : Rom) (s : State) (a : UInt16) (v : UInt8) (ha : 0x8000 ≤ a) (hv : v &&& 0x80 ≠ 0),
    (regWrite rom s a v).shift = 0 ∧ (regWrite rom s a v).count = 0 ∧
    prgMode (regWrite rom s a v) = 3
end Mmc1
end Cart
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Cartridges.lean:112-117"
section
/--PRIMARY SPEC
The MMC1 cartridge chip loads its registers as on the real chip: five writes deliver five data bits, lowest first, into the register chosen by the last write, and a write with bit 7 set resets the loading and selects program-bank mode 3.
-/
def NesSpec.mmc1_chip : Prop :=
  NesSpec.Parts.mmc1_chip.T_CART_3_commit
  ∧ NesSpec.Parts.mmc1_chip.T_CART_3_reset
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Cartridges.lean:120-123"
section
namespace Nes
namespace Cart
namespace Mmc3
/-- One part of `NesSpec.mmc3_chip`: On the MMC3 cartridge chip, when the scanline counter is at 1, no reload is pending and its interrupt is enabled, the next counted rising edge of picture-chip address line A12 brings the counter to 0 and raises the interrupt. -/
def _root_.NesSpec.Parts.mmc3_chip.T_CART_4_fires : Prop :=
  ∀ (s : State) (hgap : a12Gap ≤ s.lowDots) (hc : s.irqCounter = 1) (hr : s.irqReload = false) (he : s.irqEnabled = true),
    (ppuA12 true s).irqCounter = 0 ∧ irq (ppuA12 true s) = true
end Mmc3
end Cart
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Cartridges.lean:127-131"
section
namespace Nes
namespace Cart
namespace Mmc3
/-- One part of `NesSpec.mmc3_chip`: On the MMC3 cartridge chip, a counted A12 rising edge when the counter is 0 or a reload was requested reloads the counter from the latch and clears the reload request; the interrupt is raised if one was pending or the latch is 0 with interrupts enabled. -/
def _root_.NesSpec.Parts.mmc3_chip.T_CART_4_reload : Prop :=
  ∀ (s : State) (hgap : a12Gap ≤ s.lowDots) (h : s.irqCounter = 0 ∨ s.irqReload = true),
    (ppuA12 true s).irqCounter = s.irqLatch ∧ (ppuA12 true s).irqReload = false ∧
    irq (ppuA12 true s) = (s.irqPending || (s.irqLatch == 0 && s.irqEnabled))
end Mmc3
end Cart
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Cartridges.lean:135-139"
section
namespace Nes
namespace Cart
namespace Mmc3
/-- One part of `NesSpec.mmc3_chip`: On the MMC3 cartridge chip, a counted A12 rising edge with a non-zero counter and no reload pending decrements the counter; the interrupt is raised if one was pending or the counter reaches 0 with interrupts enabled. -/
def _root_.NesSpec.Parts.mmc3_chip.T_CART_4_decrement : Prop :=
  ∀ (s : State) (hgap : a12Gap ≤ s.lowDots) (hc : s.irqCounter ≠ 0) (hr : s.irqReload = false),
    (ppuA12 true s).irqCounter = s.irqCounter - 1 ∧
    irq (ppuA12 true s) = (s.irqPending || (s.irqCounter - 1 == 0 && s.irqEnabled))
end Mmc3
end Cart
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Cartridges.lean:143-147"
section
namespace Nes
namespace Cart
namespace Mmc3
/-- One part of `NesSpec.mmc3_chip`: On the MMC3 cartridge chip, an A12 rising edge that comes too soon after the last one (A12 was low for too few dots) is ignored: counter, reload request and interrupt are unchanged. -/
def _root_.NesSpec.Parts.mmc3_chip.T_CART_4_filter : Prop :=
  ∀ (s : State) (hgap : s.lowDots < a12Gap),
    (ppuA12 true s).irqCounter = s.irqCounter ∧ (ppuA12 true s).irqReload = s.irqReload ∧
    irq (ppuA12 true s) = irq s
end Mmc3
end Cart
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Cartridges.lean:151-154"
section
namespace Nes
namespace Cart
namespace Mmc3
/-- One part of `NesSpec.mmc3_chip`: On the MMC3 cartridge chip, A12 staying high changes nothing. -/
def _root_.NesSpec.Parts.mmc3_chip.T_CART_4_high : Prop :=
  ∀ (s : State) (h : s.lowDots = 0),
    ppuA12 true s = s
end Mmc3
end Cart
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Cartridges.lean:158-161"
section
namespace Nes
namespace Cart
namespace Mmc3
/-- One part of `NesSpec.mmc3_chip`: On the MMC3 cartridge chip, A12 low only counts how long it has been low, up to 255. -/
def _root_.NesSpec.Parts.mmc3_chip.T_CART_4_low : Prop :=
  ∀ (s : State),
    ppuA12 false s = { s with lowDots := if s.lowDots == 255 then 255 else s.lowDots + 1 }
end Mmc3
end Cart
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Cartridges.lean:165-169"
section
namespace Nes
namespace Cart
namespace Mmc3
/-- One part of `NesSpec.mmc3_chip`: On the MMC3 cartridge chip, a write to the interrupt-disable register ($E000, even) disables the scanline interrupt and clears any pending one. -/
def _root_.NesSpec.Parts.mmc3_chip.T_CART_4_disable : Prop :=
  ∀ (rom : Rom) (s : State) (a : UInt16) (v : UInt8) (ha : a &&& 0xE001 = 0xE000),
    (regWrite rom s a v).irqPending = false ∧ (regWrite rom s a v).irqEnabled = false ∧
    irq (regWrite rom s a v) = false
end Mmc3
end Cart
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Cartridges.lean:173-176"
section
namespace Nes
namespace Cart
namespace Mmc3
/-- One part of `NesSpec.mmc3_chip`: On the MMC3 cartridge chip, with its interrupt disabled and none pending, address line A12 can never raise an interrupt. -/
def _root_.NesSpec.Parts.mmc3_chip.T_CART_4_disabled_no_irq : Prop :=
  ∀ (s : State) (b : Bool) (he : s.irqEnabled = false) (hp : s.irqPending = false),
    irq (ppuA12 b s) = false ∧ (ppuA12 b s).irqEnabled = false
end Mmc3
end Cart
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Cartridges.lean:180-183"
section
namespace Nes
namespace Cart
namespace Mmc3
/-- One part of `NesSpec.mmc3_chip`: On the MMC3 cartridge chip, a write to the reload register ($C001, odd) clears the counter and requests a reload. -/
def _root_.NesSpec.Parts.mmc3_chip.T_CART_4_c001 : Prop :=
  ∀ (rom : Rom) (s : State) (a : UInt16) (v : UInt8) (ha : a &&& 0xE001 = 0xC001),
    (regWrite rom s a v).irqCounter = 0 ∧ (regWrite rom s a v).irqReload = true
end Mmc3
end Cart
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Cartridges.lean:186-198"
section
/--PRIMARY SPEC
The MMC3 cartridge chip's scanline counter behaves as on the real chip: it counts rising edges of picture-chip address line A12 (ignoring edges that come too soon), reloads from its latch at 0 or on request, raises its interrupt when it reaches 0 with interrupts enabled, and its control registers disable, acknowledge and reload it as documented.
-/
def NesSpec.mmc3_chip : Prop :=
  NesSpec.Parts.mmc3_chip.T_CART_4_fires
  ∧ NesSpec.Parts.mmc3_chip.T_CART_4_reload
  ∧ NesSpec.Parts.mmc3_chip.T_CART_4_decrement
  ∧ NesSpec.Parts.mmc3_chip.T_CART_4_filter
  ∧ NesSpec.Parts.mmc3_chip.T_CART_4_high
  ∧ NesSpec.Parts.mmc3_chip.T_CART_4_low
  ∧ NesSpec.Parts.mmc3_chip.T_CART_4_disable
  ∧ NesSpec.Parts.mmc3_chip.T_CART_4_disabled_no_irq
  ∧ NesSpec.Parts.mmc3_chip.T_CART_4_c001
end
