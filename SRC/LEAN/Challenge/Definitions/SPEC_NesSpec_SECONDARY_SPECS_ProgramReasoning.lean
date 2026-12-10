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

-- copied from "SPEC/NesSpec/SECONDARY_SPECS/ProgramReasoning.lean:42-48"
section
namespace Nes
namespace Hoare
namespace Triple
open Nes Nes.Cpu Nes.Cpu.Proofs
/--SECONDARY SPEC
Program-reasoning rule (loop): a loop whose invariant is kept and whose measure strictly decreases on every round reaches its exit.
-/
def _root_.NesSpec.Triple_loop : Prop :=
  ∀ {I Q : Assn} {h x : UInt16} (μ : State → Mem → Nat) (body : ∀ k, Reach (fun s m => I s m ∧ s.pc = h ∧ μ s m = k)
      (fun s m => (I s m ∧ s.pc = h ∧ μ s m < k) ∨ (s.pc = x ∧ Q s m))),
    Triple I h x Q
end Triple
end Hoare
end Nes
end

-- copied from "SPEC/NesSpec/SECONDARY_SPECS/ProgramReasoning.lean:53-58"
section
namespace Nes
namespace Hoare
namespace Triple
open Nes Nes.Cpu Nes.Cpu.Proofs
/--SECONDARY SPEC
Program-reasoning rule (sequence): if code takes every state satisfying P from address e to address mid with R, and from mid to x with Q, then it takes every P-state from e to x with Q.
-/
def _root_.NesSpec.Triple_seq : Prop :=
  ∀ {P R Q : Assn} {e mid x : UInt16} (h₁ : Triple P e mid R) (h₂ : Triple R mid x Q),
    Triple P e x Q
end Triple
end Hoare
end Nes
end
