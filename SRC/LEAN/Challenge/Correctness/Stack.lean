import Challenge.Definitions.CODE.Nes.Cpu.Isa
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Stack

-- statement from "PROOF/NesProofs/Cpu/Stack.lean:95-95"
section
namespace Nes
namespace Cpu
namespace Proofs
open Nes Nes.Cpu
/-- The opcode decoder maps byte $08 to the official PHP instruction with implied addressing and
    a base cost of 3 cycles, with no page-crossing penalty. -/
theorem decode_08 : decode 0x08 = ⟨.PHP, .imp, 3, false, true⟩ := sorry
end Proofs
end Cpu
end Nes
end

-- statement from "PROOF/NesProofs/Cpu/Stack.lean:97-97"
section
namespace Nes
namespace Cpu
namespace Proofs
open Nes Nes.Cpu
/-- The opcode decoder maps byte $20 to the official JSR instruction with absolute addressing
    and a base cost of 6 cycles, with no page-crossing penalty. -/
theorem decode_20 : decode 0x20 = ⟨.JSR, .abs, 6, false, true⟩ := sorry
end Proofs
end Cpu
end Nes
end

-- statement from "PROOF/NesProofs/Cpu/Stack.lean:96-96"
section
namespace Nes
namespace Cpu
namespace Proofs
open Nes Nes.Cpu
/-- The opcode decoder maps byte $28 to the official PLP instruction with implied addressing and
    a base cost of 4 cycles, with no page-crossing penalty. -/
theorem decode_28 : decode 0x28 = ⟨.PLP, .imp, 4, false, true⟩ := sorry
end Proofs
end Cpu
end Nes
end

-- statement from "PROOF/NesProofs/Cpu/Stack.lean:93-93"
section
namespace Nes
namespace Cpu
namespace Proofs
open Nes Nes.Cpu
/-- The opcode decoder maps byte $48 to the official PHA instruction with implied addressing and
    a base cost of 3 cycles, with no page-crossing penalty. -/
theorem decode_48 : decode 0x48 = ⟨.PHA, .imp, 3, false, true⟩ := sorry
end Proofs
end Cpu
end Nes
end

-- statement from "PROOF/NesProofs/Cpu/Stack.lean:98-98"
section
namespace Nes
namespace Cpu
namespace Proofs
open Nes Nes.Cpu
/-- The opcode decoder maps byte $60 to the official RTS instruction with implied addressing and
    a base cost of 6 cycles, with no page-crossing penalty. -/
theorem decode_60 : decode 0x60 = ⟨.RTS, .imp, 6, false, true⟩ := sorry
end Proofs
end Cpu
end Nes
end

-- statement from "PROOF/NesProofs/Cpu/Stack.lean:94-94"
section
namespace Nes
namespace Cpu
namespace Proofs
open Nes Nes.Cpu
/-- The opcode decoder maps byte $68 to the official PLA instruction with implied addressing and
    a base cost of 4 cycles, with no page-crossing penalty. -/
theorem decode_68 : decode 0x68 = ⟨.PLA, .imp, 4, false, true⟩ := sorry
end Proofs
end Cpu
end Nes
end
