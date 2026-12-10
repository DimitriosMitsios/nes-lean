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

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Picture.lean:40-44"
section
namespace Nes
namespace Ppu
namespace Proofs
open Nes.Ppu Nes.Ppu.State
/-- One part of `NesSpec.frame_timing`: A picture frame starting at the top-left on an even frame, or with rendering off, lasts exactly 89342 picture-chip dots, and the next frame is odd. -/
def _root_.NesSpec.Parts.frame_timing.T_PPU_1_frame_dots : Prop :=
  ∀ (s : State) (hd : s.dot = 0) (hl : s.scanline = 0) (h : s.frameOdd = false ∨ s.renderLatch = false),
    (ticks 89342 s).dot = 0 ∧ (ticks 89342 s).scanline = 0 ∧
    (ticks 89342 s).frameOdd = !s.frameOdd
end Proofs
end Ppu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Picture.lean:49-52"
section
namespace Nes
namespace Ppu
namespace Proofs
open Nes.Ppu Nes.Ppu.State
/-- One part of `NesSpec.frame_timing`: An odd frame with rendering on lasts 89341 dots: one idle dot is skipped, as on the real chip. -/
def _root_.NesSpec.Parts.frame_timing.T_PPU_1_odd_frame : Prop :=
  ∀ (s : State) (hd : s.dot = 0) (hl : s.scanline = 0) (ho : s.frameOdd = true) (hr : s.renderLatch = true),
    (ticks 89341 s).dot = 0 ∧ (ticks 89341 s).scanline = 0 ∧ (ticks 89341 s).frameOdd = false
end Proofs
end Ppu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Picture.lean:57-59"
section
namespace Nes
namespace Ppu
namespace Proofs
open Nes.Ppu Nes.Ppu.State
/-- One part of `NesSpec.frame_timing`: A frame of 89342 picture-chip dots is 29780 2/3 processor cycles. -/
def _root_.NesSpec.Parts.frame_timing.T_PPU_1_cpu_cycles : Prop :=
  cpuCyclesPerFrame = 29780 + 2 / 3 ∧ 3 * 29780 + 2 = dotsPerFrame ∧ dotsPerFrame = 89342
end Proofs
end Ppu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Picture.lean:64-66"
section
namespace Nes
namespace Ppu
namespace Proofs
open Nes.Ppu Nes.Ppu.State
/-- One part of `NesSpec.frame_timing`: The emulated NTSC frame rate with rendering on is between 60.0988 and 60.0989 frames per second. -/
def _root_.NesSpec.Parts.frame_timing.T_PPU_1_frame_rate : Prop :=
  (60.0988 : Rat) < frameRate ∧ frameRate < (60.0989 : Rat)
end Proofs
end Ppu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Picture.lean:71-75"
section
namespace Nes
namespace Ppu
namespace Proofs
open Nes.Ppu Nes.Ppu.State
/-- One part of `NesSpec.frame_timing`: On scanline 241, dot 1, the picture chip sets its end-of-frame (vertical blank) flag and marks the frame as ready, unless a status read just before suppressed it. -/
def _root_.NesSpec.Parts.frame_timing.T_PPU_1_vblank_set : Prop :=
  ∀ (s : State) (hd : s.dot = 0) (hl : s.scanline = 241) (hs : s.suppressVbl = false),
    (tick s).scanline = 241 ∧ (tick s).dot = 1 ∧ (tick s).vblank = true ∧
    (tick s).frameReady = true
end Proofs
end Ppu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Picture.lean:80-84"
section
namespace Nes
namespace Ppu
namespace Proofs
open Nes.Ppu Nes.Ppu.State
/-- One part of `NesSpec.frame_timing`: On scanline 261, dot 1, the picture chip clears the end-of-frame flag, the sprite-0 hit flag and the sprite overflow flag. -/
def _root_.NesSpec.Parts.frame_timing.T_PPU_1_vblank_clear : Prop :=
  ∀ (s : State) (hd : s.dot = 0) (hl : s.scanline = 261),
    (tick s).scanline = 261 ∧ (tick s).dot = 1 ∧ (tick s).vblank = false ∧
    (tick s).spr0Hit = false ∧ (tick s).sprOverflow = false
end Proofs
end Ppu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Picture.lean:87-96"
section
/--PRIMARY SPEC
Frames have the real console's timing: 89342 picture dots (one fewer on odd frames with rendering on), 29780 2/3 processor cycles, about 60.0988 frames per second; the end-of-frame flag is set at line 241 and cleared, with the sprite flags, at line 261.
-/
def NesSpec.frame_timing : Prop :=
  NesSpec.Parts.frame_timing.T_PPU_1_frame_dots
  ∧ NesSpec.Parts.frame_timing.T_PPU_1_odd_frame
  ∧ NesSpec.Parts.frame_timing.T_PPU_1_cpu_cycles
  ∧ NesSpec.Parts.frame_timing.T_PPU_1_frame_rate
  ∧ NesSpec.Parts.frame_timing.T_PPU_1_vblank_set
  ∧ NesSpec.Parts.frame_timing.T_PPU_1_vblank_clear
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Picture.lean:171-174"
section
namespace Nes
namespace Ppu
namespace Proofs
open Nes.Ppu Nes.Ppu.State
/-- One part of `NesSpec.frame_end_interrupt`: When the end-of-frame period starts, the picture chip's interrupt output turns on exactly when the game has enabled it. -/
def _root_.NesSpec.Parts.frame_end_interrupt.T_PPU_5_nmi_at_vblank : Prop :=
  ∀ (s : State) (hd : s.dot = 0) (hl : s.scanline = 241) (hs : s.suppressVbl = false),
    (tick s).nmiLine = s.nmiEnable ∧ (tick s).vblank = true
end Proofs
end Ppu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Picture.lean:179-182"
section
namespace Nes
namespace Ppu
namespace Proofs
open Nes.Ppu Nes.Ppu.State
/-- One part of `NesSpec.frame_end_interrupt`: During the end-of-frame period, disabling and then re-enabling the interrupt in the control register produces a new interrupt (off, then on). -/
def _root_.NesSpec.Parts.frame_end_interrupt.T_PPU_5_toggle : Prop :=
  ∀ (s : State) (d₀ d₁ : UInt8) (hv : s.vblank = true) (h₀ : (d₀ &&& 0x80 != 0) = false) (h₁ : (d₁ &&& 0x80 != 0) = true),
    (s.writeCtrl d₀).nmiLine = false ∧ ((s.writeCtrl d₀).writeCtrl d₁).nmiLine = true
end Proofs
end Ppu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Picture.lean:187-190"
section
namespace Nes
namespace Ppu
namespace Proofs
open Nes.Ppu Nes.Ppu.State
/-- One part of `NesSpec.frame_end_interrupt`: A processor write to $2000 that enables the end-of-frame interrupt while the end-of-frame flag is set turns the interrupt output on immediately. -/
def _root_.NesSpec.Parts.frame_end_interrupt.T_PPU_5_retrigger_cpuWrite : Prop :=
  ∀ (s : State) (d : UInt8) (hv : s.vblank = true) (hd : (d &&& 0x80 != 0) = true),
    (s.cpuWrite 0x2000 d).1.nmiLine = true
end Proofs
end Ppu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Picture.lean:195-199"
section
namespace Nes
namespace Ppu
namespace Proofs
open Nes.Ppu Nes.Ppu.State
/-- One part of `NesSpec.frame_end_interrupt`: Reading the status register one dot before the end-of-frame period starts suppresses that frame's end-of-frame flag and interrupt, until the flag would be cleared again. -/
def _root_.NesSpec.Parts.frame_end_interrupt.T_PPU_5_suppress : Prop :=
  ∀ (s : State) (hd : s.dot = 0) (hl : s.scanline = 241),
    ∀ k, k ≤ 6821 →
    (ticks k (s.readStatus).1).vblank = false ∧ (ticks k (s.readStatus).1).nmiLine = false
end Proofs
end Ppu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Picture.lean:202-209"
section
/--PRIMARY SPEC
The picture chip's end-of-frame interrupt behaves as on the real chip: it fires when the end-of-frame period starts if the game enabled it, enabling it during that period fires it at once, and reading the status register one dot before suppresses it for that frame.
-/
def NesSpec.frame_end_interrupt : Prop :=
  NesSpec.Parts.frame_end_interrupt.T_PPU_5_nmi_at_vblank
  ∧ NesSpec.Parts.frame_end_interrupt.T_PPU_5_toggle
  ∧ NesSpec.Parts.frame_end_interrupt.T_PPU_5_retrigger_cpuWrite
  ∧ NesSpec.Parts.frame_end_interrupt.T_PPU_5_suppress
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Picture.lean:213-230"
section
namespace Nes
namespace Ppu
namespace Proofs
open Nes.Ppu Nes.Ppu.Sprites Nes.Ppu.Proofs.SpriteEval
/-- One part of `NesSpec.sprite_selection`: T-PPU-3 (sprite evaluation). Running evaluation dots 1–256 (`evalLine`) from dot 0 of a
line `L = s.scanline`, with any OAM: secondary OAM starts with the four OAM bytes of each sprite
of `(evalSpec oam L h).1` — the first ≤ 8 in-range sprites in OAM order — `evalSec`, the sprite
count latched at dot 257 (`evalSec >>> 2`) and `spr0Next` agree with it, and the sprite-overflow
flag (status bit 5) is set exactly when the declarative buggy-walk predicate
`(evalSpec oam L h).2` holds (never cleared). -/
def _root_.NesSpec.Parts.sprite_selection.T_PPU_3_eval : Prop :=
  ∀ (s : State) (hdot : s.dot = 0) (hsz : s.secOam.size = 32),
    let spec := evalSpec s.oam s.scanline.toNat (if s.sprTall then 16 else 8)
    let r := evalLine s
    spec.1.length ≤ 8 ∧
    (∀ k (hk : k < spec.1.length), ∀ b < 4,
      getByte r.secOam (4 * k + b) = getByte s.oam (4 * spec.1[k] + b)) ∧
    r.evalSec.toNat = 4 * spec.1.length ∧ (r.evalSec >>> 2).toNat = spec.1.length ∧
    r.spr0Next = decide (0 ∈ spec.1) ∧
    r.status = (if spec.2 then s.status ||| 0x20 else s.status) ∧
    r.sprOverflow = (s.sprOverflow || spec.2) ∧
    r.oam = s.oam ∧ r.scanline = s.scanline ∧ r.ctrl = s.ctrl
end Proofs
end Ppu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Picture.lean:235-238"
section
namespace Nes
namespace Ppu
namespace Proofs
open Nes.Ppu Nes.Ppu.State Nes.Ppu.Render Nes.Ppu.Sprites Nes.Ppu.Bg
/-- One part of `NesSpec.sprite_selection`: T-PPU-4 (clear). The dot landing on `(261, 1)` clears the sprite-0 flag. -/
def _root_.NesSpec.Parts.sprite_selection.T_PPU_4_clear : Prop :=
  ∀ (rd : UInt16 → UInt8) (palRd : UInt8 → UInt8) (s : State) (hd : (Ppu.dot rd palRd s).dot = 1) (hy : (Ppu.dot rd palRd s).scanline = 261),
    (Ppu.dot rd palRd s).spr0Hit = false
end Proofs
end Ppu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Picture.lean:241-246"
section
/--PRIMARY SPEC
On each line the picture chip selects the first eight sprites (in sprite-memory order) that cover that line, copies them to its line buffer, and sets the sprite-overflow flag exactly as the real chip's documented (buggy) search does; the sprite-0 hit flag is cleared at the start of each frame.
-/
def NesSpec.sprite_selection : Prop :=
  NesSpec.Parts.sprite_selection.T_PPU_3_eval
  ∧ NesSpec.Parts.sprite_selection.T_PPU_4_clear
end
