import Challenge.Definitions.CODE.Nes.Cpu.Isa
import Challenge.Definitions.CODE.Nes.Cpu.Micro

-- statement from "CODE/Nes/Cpu/Micro.lean:199-201"
section
namespace Nes
namespace Cpu
/-- For each of the 256 opcodes, the base cycle count obtained by counting its micro-program
    steps equals the base cycle count listed in the decode table. -/
theorem baseCycles_eq : ∀ i : Fin 256, baseCycles (decodeFin i) = (decodeFin i).cycles.toNat := sorry
end Cpu
end Nes
end
