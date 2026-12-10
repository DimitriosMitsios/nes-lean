import Challenge.Definitions.CODE_Nes_Apu_FrameCounter

-- copied from "SPEC/NesSpec/Model/Apu/FrameCounter.lean:7-9"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu Nes.Apu.FrameCounter
/-- 4-step event table (CPU cycle → event byte). -/
def ev4 (n : Nat) : UInt8 :=
  if n = 7457 ∨ n = 22371 then 1 else if n = 14913 ∨ n = 29829 then 3 else 0
end Proofs
end Apu
end Nes
end

-- copied from "SPEC/NesSpec/Model/Apu/FrameCounter.lean:14-16"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu Nes.Apu.FrameCounter
/-- 5-step event table (CPU cycle → event byte). -/
def ev5 (n : Nat) : UInt8 :=
  if n = 7457 ∨ n = 22371 then 1 else if n = 14913 ∨ n = 37281 then 3 else 0
end Proofs
end Apu
end Nes
end

-- copied from "SPEC/NesSpec/Model/Apu/FrameCounter.lean:21-24"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu Nes.Apu.FrameCounter
/-- `tick` iterated `k` times. -/
def ticks : Nat → FrameCounter → FrameCounter
  | 0, s => s
  | k + 1, s => (tick (ticks k s)).1
end Proofs
end Apu
end Nes
end
