import Challenge.Definitions.CODE.Nes.Ppu.Registers
import Challenge.Definitions.CODE.Nes.Ppu.Step
import Challenge.Definitions.CODE.Nes.Ppu.Timing

-- statement from "PROOF/NesProofs/Ppu/Sprite0.lean:162-163"
section
namespace Nes
namespace Ppu
namespace Proofs
open Nes.Ppu Nes.Ppu.State Nes.Ppu.Render Nes.Ppu.Sprites Nes.Ppu.Bg
/-- For any byte a, OR-ing it with 0 does not change whether bit 6 (mask 0x40) is set. -/
theorem or_zero_bit6 (a : UInt8) : ((a ||| 0) &&& 0x40 != 0) = (a &&& 0x40 != 0) := sorry
end Proofs
end Ppu
end Nes
end
