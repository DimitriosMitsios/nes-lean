import Challenge.Definitions.CODE.Nes.Apu.Dmc
import Challenge.Definitions.SPEC.NesSpec.Model.Apu.Dmc

-- statement from "PROOF/NesProofs/Apu/Dmc.lean:150-151"
section
namespace Nes
namespace Apu
namespace Proofs
open Nes.Apu Nes.Apu.Dmc
/-- Delivering a fetched sample byte to the DMC channel (completion of a DMC memory fetch) never
    changes the channel's output level. -/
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
/-- Enabling or disabling the DMC channel through the $4015 register never changes the channel's
    output level. -/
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
/-- If the DMC output level is at most 127, it is still at most 127 after one CPU cycle of the
    DMC channel. -/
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
/-- If the DMC output level is at most 127, it is still at most 127 after any write to one of
    the DMC registers ($4010 to $4013). -/
theorem write_level (d : Dmc) (r v : UInt8) (h : d.level.toNat ≤ 127) :
    (write d r v).level.toNat ≤ 127 := sorry
end Proofs
end Apu
end Nes
end
