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

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Sound.lean:40-43"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu Nes.Apu.Dmc
/-- One part of `NesSpec.sample_channel`: The sound sample channel's read address wraps from $FFFF to $8000. -/
def _root_.NesSpec.Parts.sample_channel.T_APU_3_wrap : Prop :=
  ∀ (d : Dmc) (b : UInt8) (ha : d.curAddr = 0xFFFF) (hr : d.bytesRemaining ≠ 0) (hl : d.loop = false ∨ d.bytesRemaining ≠ 1),
    (dmaComplete d b).curAddr = 0x8000
end Proofs
end Apu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Sound.lean:48-53"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu Nes.Apu.Dmc
/-- One part of `NesSpec.sample_channel`: When the sample channel is started (not looping, nothing playing), it reads exactly length x 16 + 1 bytes before stopping, where length is the value in its length register. -/
def _root_.NesSpec.Parts.sample_channel.T_APU_3_length : Prop :=
  ∀ (d : Dmc) (b : UInt8) (hl : d.loop = false) (h0 : d.bytesRemaining = 0) (k : Nat),
    let s := setEnabled d true
    (k < d.lenReg.toNat * 16 + 1 → (fetchN b k s).bytesRemaining ≠ 0) ∧
    (fetchN b (d.lenReg.toNat * 16 + 1) s).bytesRemaining = 0
end Proofs
end Apu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Sound.lean:58-63"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu Nes.Apu.Dmc
/-- One part of `NesSpec.sample_channel`: When a looping sample reads its last byte, it restarts from the start address with the full length, without raising an interrupt. -/
def _root_.NesSpec.Parts.sample_channel.T_APU_3_loop : Prop :=
  ∀ (d : Dmc) (b : UInt8) (hl : d.loop = true) (h1 : d.bytesRemaining = 1),
    (dmaComplete d b).curAddr = d.startAddr ∧
    (dmaComplete d b).bytesRemaining = d.startLen ∧
    (dmaComplete d b).irqFlag = d.irqFlag
end Proofs
end Apu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Sound.lean:68-71"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu Nes.Apu.Dmc
/-- One part of `NesSpec.sample_channel`: When a non-looping sample reads its last byte, the channel stops and raises its interrupt flag if interrupts are enabled for it. -/
def _root_.NesSpec.Parts.sample_channel.T_APU_3_irq : Prop :=
  ∀ (d : Dmc) (b : UInt8) (hl : d.loop = false) (h1 : d.bytesRemaining = 1) (hi : d.irqFlag = false),
    (dmaComplete d b).irqFlag = d.irqEnable ∧ (dmaComplete d b).bytesRemaining = 0
end Proofs
end Apu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Sound.lean:76-80"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu Nes.Apu.Dmc
/-- One part of `NesSpec.sample_channel`: A sample-channel memory fetch pauses the processor for 4 cycles in general, 3 cycles when it lands on a 'get' cycle or during a processor write (but 4 when both), and 2 cycles when it coincides with a sprite-memory copy. -/
def _root_.NesSpec.Parts.sample_channel.T_APU_3_stall : Prop :=
  dmaStall true false false = 3 ∧ dmaStall false false false = 4 ∧
    dmaStall false true false = 3 ∧ dmaStall true true false = 4 ∧
    (∀ g w, dmaStall g w true = 2)
end Proofs
end Apu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Sound.lean:83-91"
section
/--PRIMARY SPEC
The sample (DMC) channel reads its sample as on the real chip: it reads exactly the programmed number of bytes, wraps its address from $FFFF to $8000, restarts or stops (with an optional interrupt) at the end, and pauses the processor for 2 to 4 cycles for each byte fetched, depending on what the processor is doing, as documented.
-/
def NesSpec.sample_channel : Prop :=
  NesSpec.Parts.sample_channel.T_APU_3_wrap
  ∧ NesSpec.Parts.sample_channel.T_APU_3_length
  ∧ NesSpec.Parts.sample_channel.T_APU_3_loop
  ∧ NesSpec.Parts.sample_channel.T_APU_3_irq
  ∧ NesSpec.Parts.sample_channel.T_APU_3_stall
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Sound.lean:95-100"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu Nes.Apu.FrameCounter
/-- One part of `NesSpec.frame_sequencer`: In 4-step mode the sound frame sequencer clocks the envelopes at cycles 7457 and 22371, the envelopes and lengths at 14913 and 29829, nothing else, and is back at its start after 29830 cycles (apart from the interrupt flag). -/
def _root_.NesSpec.Parts.frame_sequencer.T_APU_1_four_step : Prop :=
  ∀ (s : FrameCounter) (h0 : s.cycle = 0) (hr : s.resetIn = 0) (hm : s.mode5 = false),
    (∀ k, 1 ≤ k → k ≤ 29830 → (tick (ticks (k - 1) s)).2 = ev4 k) ∧
    (∀ k, 0 < k → k < 29830 → (ticks k s).cycle ≠ 0) ∧
    ticks 29830 s = { s with irq := s.irq || !s.inhibit }
end Proofs
end Apu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Sound.lean:105-111"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu Nes.Apu.FrameCounter
/-- One part of `NesSpec.frame_sequencer`: In 5-step mode the sound frame sequencer clocks the envelopes at cycles 7457 and 22371, the envelopes and lengths at 14913 and 37281 (nothing at 29829), and is back exactly at its start after 37282 cycles. -/
def _root_.NesSpec.Parts.frame_sequencer.T_APU_1_five_step : Prop :=
  ∀ (s : FrameCounter) (h0 : s.cycle = 0) (hr : s.resetIn = 0) (hm : s.mode5 = true),
    (∀ k, 1 ≤ k → k ≤ 37282 → (tick (ticks (k - 1) s)).2 = ev5 k) ∧
    (tick (ticks 29828 s)).2 = 0 ∧
    (∀ k, 0 < k → k < 37282 → (ticks k s).cycle ≠ 0) ∧
    ticks 37282 s = s
end Proofs
end Apu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Sound.lean:116-126"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu Nes.Apu.FrameCounter
/-- One part of `NesSpec.frame_sequencer`: The sound frame sequencer's interrupt flag is set from cycle 29828 of the 4-step sequence on, unless inhibited; it never changes in 5-step mode; and it is cleared by writing $4017 with bit 6 set or by reading $4015. -/
def _root_.NesSpec.Parts.frame_sequencer.T_APU_1_irq : Prop :=
  (∀ s : FrameCounter, s.cycle = 0 → s.resetIn = 0 → s.mode5 = false →
      ∀ k, k ≤ 29830 → (ticks k s).irq = (s.irq || (!s.inhibit && decide (29828 ≤ k)))) ∧
    (∀ s : FrameCounter, s.cycle = 0 → s.resetIn = 0 → s.mode5 = true →
      ∀ k, k ≤ 37282 → (ticks k s).irq = s.irq) ∧
    (∀ s : FrameCounter, (tick s).1.irq = true →
      s.irq = true ∨ (s.mode5 = false ∧ s.inhibit = false)) ∧
    (∀ (fc : FrameCounter) (v : UInt8) (odd : Bool), v &&& 0x40 ≠ 0 →
      (write4017 fc v odd).irq = false) ∧
    (∀ fc : FrameCounter, (clearIrq fc).irq = false ∧ (clearIrq fc).irqLine = false)
end Proofs
end Apu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Sound.lean:131-138"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu Nes.Apu.FrameCounter
/-- One part of `NesSpec.frame_sequencer`: After a write to $4017 the frame sequencer restarts in the written mode after 3 or 4 cycles; that cycle clocks envelopes and lengths exactly when 5-step mode was selected. -/
def _root_.NesSpec.Parts.frame_sequencer.T_APU_1_immediate : Prop :=
  ∀ (fc : FrameCounter) (v : UInt8) (odd : Bool),
    let w := write4017 fc v odd
    let d := if odd then 3 else 2
    (tick (ticks d w)).2 = (if v &&& 0x80 != 0 then 3 else 0) ∧
    (ticks (d + 1) w).cycle = 0 ∧ (ticks (d + 1) w).resetIn = 0 ∧
    (ticks (d + 1) w).mode5 = (v &&& 0x80 != 0)
end Proofs
end Apu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Sound.lean:141-148"
section
/--PRIMARY SPEC
The sound frame sequencer clocks the sound units at the documented cycles in both its 4-step and 5-step modes, repeats exactly, raises and clears its interrupt as documented, and restarts promptly when the mode register is written.
-/
def NesSpec.frame_sequencer : Prop :=
  NesSpec.Parts.frame_sequencer.T_APU_1_four_step
  ∧ NesSpec.Parts.frame_sequencer.T_APU_1_five_step
  ∧ NesSpec.Parts.frame_sequencer.T_APU_1_irq
  ∧ NesSpec.Parts.frame_sequencer.T_APU_1_immediate
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Sound.lean:219-222"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu
/-- One part of `NesSpec.mixing`: The mixed sound output never decreases when the first tone channel's level increases. -/
def _root_.NesSpec.Parts.mixing.T_APU_2_mono_p1 : Prop :=
  ∀ {p1 p1' : Nat} (p2 t n d : Nat) (h : p1 ≤ p1'),
    mix p1 p2 t n d ≤ mix p1' p2 t n d
end Proofs
end Apu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Sound.lean:227-230"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu
/-- One part of `NesSpec.mixing`: The mixed sound output never decreases when the second tone channel's level increases. -/
def _root_.NesSpec.Parts.mixing.T_APU_2_mono_p2 : Prop :=
  ∀ {p2 p2' : Nat} (p1 t n d : Nat) (h : p2 ≤ p2'),
    mix p1 p2 t n d ≤ mix p1 p2' t n d
end Proofs
end Apu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Sound.lean:235-238"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu
/-- One part of `NesSpec.mixing`: The mixed sound output never decreases when the triangle channel's level increases. -/
def _root_.NesSpec.Parts.mixing.T_APU_2_mono_t : Prop :=
  ∀ {t t' : Nat} (p1 p2 n d : Nat) (h : t ≤ t'),
    mix p1 p2 t n d ≤ mix p1 p2 t' n d
end Proofs
end Apu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Sound.lean:243-246"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu
/-- One part of `NesSpec.mixing`: The mixed sound output never decreases when the noise channel's level increases. -/
def _root_.NesSpec.Parts.mixing.T_APU_2_mono_n : Prop :=
  ∀ {n n' : Nat} (p1 p2 t d : Nat) (h : n ≤ n'),
    mix p1 p2 t n d ≤ mix p1 p2 t n' d
end Proofs
end Apu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Sound.lean:251-254"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu
/-- One part of `NesSpec.mixing`: The mixed sound output never decreases when the sample channel's level increases. -/
def _root_.NesSpec.Parts.mixing.T_APU_2_mono_d : Prop :=
  ∀ {d d' : Nat} (p1 p2 t n : Nat) (h : d ≤ d'),
    mix p1 p2 t n d ≤ mix p1 p2 t n d'
end Proofs
end Apu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Sound.lean:259-261"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu
/-- One part of `NesSpec.mixing`: Each entry of the emulator's table for the two tone channels is the documented mixing formula, scaled to 16 bits and rounded. -/
def _root_.NesSpec.Parts.mixing.T_APU_2_pulseTable : Prop :=
  ∀ i < 31, pulseLevels.getD i 0 = roundFrac (65535 * (9588 * i)) (812800 + 10000 * i)
end Proofs
end Apu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Sound.lean:266-268"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu
/-- One part of `NesSpec.mixing`: Each entry of the emulator's table for the triangle, noise and sample channels is the documented mixing formula, scaled to 16 bits and rounded. -/
def _root_.NesSpec.Parts.mixing.T_APU_2_tndTable : Prop :=
  ∀ k < 203, tndLevels.getD k 0 = roundFrac (65535 * (16367 * k)) (2432900 + 10000 * k)
end Proofs
end Apu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Sound.lean:273-277"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu
/-- One part of `NesSpec.mixing`: The emulator's tone-channel mixing table is within half a 16-bit step of the exact mixing formula. -/
def _root_.NesSpec.Parts.mixing.T_APU_2_pulseTable_err : Prop :=
  ∀ i < 31,
    pulseOut i ≤ frac (pulseLevels.getD i 0) 65535 + frac 1 131070 ∧
      frac (pulseLevels.getD i 0) 65535 ≤ pulseOut i + frac 1 131070
end Proofs
end Apu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Sound.lean:282-286"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu
/-- One part of `NesSpec.mixing`: The emulator's triangle/noise/sample mixing table is within 0.013 of the exact mixing formula, for all channel levels. -/
def _root_.NesSpec.Parts.mixing.T_APU_2_tndTable_err : Prop :=
  ∀ {t n d : Nat} (ht : t < 16) (hn : n < 16) (hd : d < 128),
    tndOut t n d ≤ frac (tndLevels.getD (3 * t + 2 * n + d) 0) 65535 + frac 13 1000 ∧
    frac (tndLevels.getD (3 * t + 2 * n + d) 0) 65535 ≤ tndOut t n d + frac 13 1000
end Proofs
end Apu
end Nes
end

-- copied from "SPEC/NesSpec/SPECS_FOR_HUMANS/Correctness/Sound.lean:289-301"
section
/--PRIMARY SPEC
Mixing the channels follows the documented formula: turning any channel up never makes the output quieter, and the emulator's mixing tables match the exact formula to within half a 16-bit step for the tone channels and 0.013 for the others.
-/
def NesSpec.mixing : Prop :=
  NesSpec.Parts.mixing.T_APU_2_mono_p1
  ∧ NesSpec.Parts.mixing.T_APU_2_mono_p2
  ∧ NesSpec.Parts.mixing.T_APU_2_mono_t
  ∧ NesSpec.Parts.mixing.T_APU_2_mono_n
  ∧ NesSpec.Parts.mixing.T_APU_2_mono_d
  ∧ NesSpec.Parts.mixing.T_APU_2_pulseTable
  ∧ NesSpec.Parts.mixing.T_APU_2_tndTable
  ∧ NesSpec.Parts.mixing.T_APU_2_pulseTable_err
  ∧ NesSpec.Parts.mixing.T_APU_2_tndTable_err
end
