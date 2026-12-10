import Challenge.Definitions.CODE.Nes.Cpu.Types
import Challenge.Definitions.CODE.Nes.Prelude.Bits

-- statement from "CODE/Nes/Cpu/Types.lean:64-66"
section
namespace Nes
namespace Cpu
namespace Flags
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem ofByte_toByte (f : Flags) (b : Bool) : ofByte (toByte f b) = f := sorry
end Flags
end Cpu
end Nes
end

-- statement from "CODE/Nes/Cpu/Types.lean:120-120"
section
namespace Nes
namespace Cpu
namespace State
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem flags_eq (s : State) : s.flags = ⟨s.c, s.z, s.i, s.d, s.v, s.n⟩ := sorry
end State
end Cpu
end Nes
end
