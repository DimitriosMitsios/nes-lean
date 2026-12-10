import Challenge.Definitions.CODE_Nes_Cpu_Isa
import Challenge.Definitions.CODE_Nes_Cpu_Micro

-- statement from "CODE/Nes/Cpu/Micro.lean:199-201"
section
namespace Nes
namespace Cpu
/-- For each of the 256 opcodes, the base cycle count derived from its micro-program (the opcode fetch plus its micro-operations, not counting branch-taken penalties or the conditional page-crossing fix-up) equals the cycle count listed in the decode table. -/
theorem baseCycles_eq : ∀ i : Fin 256, baseCycles (decodeFin i) = (decodeFin i).cycles.toNat := sorry
end Cpu
end Nes
end
