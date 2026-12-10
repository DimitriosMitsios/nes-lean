import Challenge.Definitions.CODE.Nes.Cpu.Isa
import Challenge.Definitions.CODE.Nes.Cpu.Micro

-- statement from "CODE/Nes/Cpu/Micro.lean:199-201"
section
namespace Nes
namespace Cpu
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem baseCycles_eq : ∀ i : Fin 256, baseCycles (decodeFin i) = (decodeFin i).cycles.toNat := sorry
end Cpu
end Nes
end
