import Challenge.Definitions.CODE.Nes.Apu.Dmc

-- copied from "SPEC/NesSpec/Model/Apu/Dmc.lean:7-10"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu Nes.Apu.Dmc
/-- `n` fetches each delivering byte `b`. -/
def fetchN (b : UInt8) : Nat → Dmc → Dmc
  | 0, d => d
  | n + 1, d => fetchN b n (dmaComplete d b)
end Proofs
end Apu
end Nes
end
