import Challenge.Definitions.CODE.Nes.Apu.Dmc
import Challenge.Definitions.SPEC.NesSpec.Model.Apu.Dmc

-- statement from "PROOF/NesProofs/Apu/Dmc.lean:150-151"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu Nes.Apu.Dmc
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dmaComplete_level (d : Dmc) (b : UInt8) : (dmaComplete d b).level = d.level := sorry
end Proofs
end Apu
end Nes
end

-- statement from "PROOF/NesProofs/Apu/Dmc.lean:145-148"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu Nes.Apu.Dmc
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem setEnabled_level (d : Dmc) (e : Bool) : (setEnabled d e).level = d.level := sorry
end Proofs
end Apu
end Nes
end

-- statement from "PROOF/NesProofs/Apu/Dmc.lean:132-135"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu Nes.Apu.Dmc
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem tick_level (d : Dmc) (h : d.level.toNat ≤ 127) : (tick d).level.toNat ≤ 127 := sorry
end Proofs
end Apu
end Nes
end

-- statement from "PROOF/NesProofs/Apu/Dmc.lean:137-143"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu Nes.Apu.Dmc
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem write_level (d : Dmc) (r v : UInt8) (h : d.level.toNat ≤ 127) :
    (write d r v).level.toNat ≤ 127 := sorry
end Proofs
end Apu
end Nes
end
