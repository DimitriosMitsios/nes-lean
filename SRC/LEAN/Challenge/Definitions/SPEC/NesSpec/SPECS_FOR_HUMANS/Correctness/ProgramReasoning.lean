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

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/ProgramReasoning.lean:40-43"
section
namespace Nes
namespace Hoare
namespace Triple
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- One part of `NesSpec.program_reasoning_rules`: Program-reasoning rule (consequence): a proved program fact stays true with a stronger starting condition and a weaker final condition. -/
def _root_.NesSpec.Parts.program_reasoning_rules.Triple_conseq : Prop :=
  ∀ {P P' Q Q' : Assn} {e x : UInt16} (h : Triple P e x Q) (hP : ∀ s m, P' s m → P s m) (hQ : ∀ s m, Q s m → Q' s m),
    Triple P' e x Q'
end Triple
end Hoare
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/ProgramReasoning.lean:48-51"
section
namespace Nes
namespace Hoare
namespace Triple
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- One part of `NesSpec.program_reasoning_rules`: Program-reasoning rule (frame): if code changes memory only inside a region F, any fact about memory outside F that held at the start still holds at the end. -/
def _root_.NesSpec.Parts.program_reasoning_rules.Triple_frame : Prop :=
  ∀ {P Q : Assn} {R : Mem → Prop} {e x : UInt16} {F : Region} (h : TripleM P e x Q F) (hR : Indep R F),
    Triple (fun s m => P s m ∧ R m) e x (fun s m => Q s m ∧ R m)
end Triple
end Hoare
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/ProgramReasoning.lean:56-59"
section
namespace Nes
namespace Hoare
namespace Triple
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- One part of `NesSpec.program_reasoning_rules`: Program-reasoning rule (branch): a conditional branch can be verified by verifying the taken and the not-taken path separately. -/
def _root_.NesSpec.Parts.program_reasoning_rules.Triple_branch : Prop :=
  ∀ {P Q : Assn} {b x : UInt16} {op off : UInt8} {instr : Instr} (hb : IsBranch op instr) (hpf : PcFree P) (hcode : ∀ s m, P s m → s.pc = b → s.halted = false ∧ m.read b = op ∧ m.read (b + 1) = off) (htaken : Triple (fun s m => P s m ∧ branchCond s instr = true) (branchTarget (b + 2) off) x Q) (hnot : Triple (fun s m => P s m ∧ branchCond s instr = false) (b + 2) x Q),
    Triple P b x Q
end Triple
end Hoare
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/ProgramReasoning.lean:64-68"
section
namespace Nes
namespace Hoare
namespace Triple
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- One part of `NesSpec.program_reasoning_rules`: Program-reasoning rule (loop with a backward branch): a loop body followed by a branch back to its start is verified from the body, the branch, a decreasing measure and the exit condition. -/
def _root_.NesSpec.Parts.program_reasoning_rules.Triple_loop_branch : Prop :=
  ∀ {I Q : Assn} {R : Nat → Assn} {h b : UInt16} {op off : UInt8} {instr : Instr} (μ : State → Mem → Nat) (hb : IsBranch op instr) (htgt : branchTarget (b + 2) off = h) (body : ∀ k, Triple (fun s m => I s m ∧ μ s m = k) h b (R k)) (hcode : ∀ k s m, R k s m → s.halted = false ∧ m.read b = op ∧ m.read (b + 1) = off) (hback : ∀ k s m, R k s m → branchCond s instr = true →
      I { s with pc := h } m ∧ μ { s with pc := h } m < k) (hexit : ∀ k s m, R k s m → branchCond s instr = false → Q { s with pc := b + 2 } m),
    Triple I h (b + 2) Q
end Triple
end Hoare
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/ProgramReasoning.lean:73-76"
section
namespace Nes
namespace Hoare
namespace Triple
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- One part of `NesSpec.program_reasoning_rules`: Program-reasoning rule (one instruction): a single instruction reaches x with Q from any state where executing it lands at x with Q. -/
def _root_.NesSpec.Parts.program_reasoning_rules.Triple_wp_step : Prop :=
  ∀ (e x : UInt16) (Q : Assn),
    Triple (fun s m => (step s m).1.pc = x ∧ Q (step s m).1 (step s m).2.1) e x Q
end Triple
end Hoare
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/ProgramReasoning.lean:81-84"
section
namespace Nes
namespace Hoare
namespace Triple
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- One part of `NesSpec.program_reasoning_rules`: The program-reasoning rules are sound: a proved program fact means that the processor model, started in a state satisfying the starting condition at the entry address, actually reaches the exit address with the final condition after some number of instructions. -/
def _root_.NesSpec.Parts.program_reasoning_rules.Triple_sound : Prop :=
  ∀ {P Q : Assn} {e x : UInt16} (h : Triple P e x Q) {s : State} {m : Mem} (hP : P s m) (hpc : s.pc = e),
    ∃ n, (steps n s m).1.pc = x ∧ Q (steps n s m).1 (steps n s m).2.1
end Triple
end Hoare
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/ProgramReasoning.lean:87-96"
section
/--PRIMARY SPEC
The rules the project provides for proving facts about 6502 programs (consequence, frame, branch, loop with a backward branch, one instruction) are sound: a fact proved with them means the processor model really runs from the start condition to the stated exit address and final condition.
-/
def NesSpec.program_reasoning_rules : Prop :=
  NesSpec.Parts.program_reasoning_rules.Triple_conseq
  ∧ NesSpec.Parts.program_reasoning_rules.Triple_frame
  ∧ NesSpec.Parts.program_reasoning_rules.Triple_branch
  ∧ NesSpec.Parts.program_reasoning_rules.Triple_loop_branch
  ∧ NesSpec.Parts.program_reasoning_rules.Triple_wp_step
  ∧ NesSpec.Parts.program_reasoning_rules.Triple_sound
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/ProgramReasoning.lean:100-103"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- One part of `NesSpec.example_programs`: Example: the two-instruction program at $8000 that loads 5 and stores it reaches $8004 with 5 in memory cell $10. -/
def _root_.NesSpec.Parts.example_programs.ex_lda_sta : Prop :=
  Triple (fun s m => s.halted = false ∧ codeAt m 0x8000 exCode) 0x8000 0x8004
    (fun _ m => m.read 0x10 = 5)
end Hoare
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/ProgramReasoning.lean:108-110"
section
namespace Nes
namespace Hoare
namespace Examples
open Nes Nes.Cpu Nes.Cpu.Proofs Nes.Hoare
/-- One part of `NesSpec.example_programs`: Example: the homebrew timing routine classifies the NTSC loop count ($A93) as region 0 (NTSC). -/
def _root_.NesSpec.Parts.example_programs.hb_classify_ntsc : Prop :=
  hb_classify (UInt8.ofNat (0xA93 / 256)) = 0
end Examples
end Hoare
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/ProgramReasoning.lean:115-117"
section
namespace Nes
namespace Hoare
namespace Examples
open Nes Nes.Cpu Nes.Cpu.Proofs Nes.Hoare
/-- One part of `NesSpec.example_programs`: Example: the homebrew timing routine classifies the PAL loop count ($BCE) as region 1 (PAL). -/
def _root_.NesSpec.Parts.example_programs.hb_classify_pal : Prop :=
  hb_classify (UInt8.ofNat (0xBCE / 256)) = 1
end Examples
end Hoare
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/ProgramReasoning.lean:122-124"
section
namespace Nes
namespace Hoare
namespace Examples
open Nes Nes.Cpu Nes.Cpu.Proofs Nes.Hoare
/-- One part of `NesSpec.example_programs`: Example: the homebrew timing routine classifies the Dendy loop count ($C98) as region 2 (Dendy). -/
def _root_.NesSpec.Parts.example_programs.hb_classify_dendy : Prop :=
  hb_classify (UInt8.ofNat (0xC98 / 256)) = 2
end Examples
end Hoare
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/ProgramReasoning.lean:127-134"
section
/--PRIMARY SPEC
Example 6502 programs are proved correct on the processor model: a load-and-store program writes 5 to address $10, and a homebrew timing routine classifies the three console regions' loop counts as NTSC, PAL and Dendy.
-/
def NesSpec.example_programs : Prop :=
  NesSpec.Parts.example_programs.ex_lda_sta
  ∧ NesSpec.Parts.example_programs.hb_classify_ntsc
  ∧ NesSpec.Parts.example_programs.hb_classify_pal
  ∧ NesSpec.Parts.example_programs.hb_classify_dendy
end
