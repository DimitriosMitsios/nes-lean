import Challenge.Definitions.CODE.Nes.Ppu.Registers
import Challenge.Definitions.CODE.Nes.Ppu.Step
import Challenge.Definitions.CODE.Nes.Ppu.Timing

-- statement from "PROOF/NesProofs/Ppu/Sprite0.lean:162-163"
section
namespace Nes
namespace Ppu
namespace Proofs
open Nes.Ppu Nes.Ppu.State Nes.Ppu.Render Nes.Ppu.Sprites Nes.Ppu.Bg
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem or_zero_bit6 (a : UInt8) : ((a ||| 0) &&& 0x40 != 0) = (a &&& 0x40 != 0) := sorry
end Proofs
end Ppu
end Nes
end
