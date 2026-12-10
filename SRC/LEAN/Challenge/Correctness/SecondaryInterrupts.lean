import Challenge.Definitions.CODE.Nes.Cpu.Core
import Challenge.Definitions.CODE.Nes.Cpu.Micro
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Interrupts
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.InterruptsHijack
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.InterruptsLatency
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Classes
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Core
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Refinement.Prefix
import Challenge.Definitions.SPEC.NesSpec.SECONDARY_SPECS.Interrupts

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:10-11"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem T_CPU_7_B_only_pushed : NesSpec.T_CPU_7_B_only_pushed := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:13-14"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem T_CPU_7_brk : NesSpec.T_CPU_7_brk := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:16-17"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem T_CPU_7_entry : NesSpec.T_CPU_7_entry := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:19-20"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem T_CPU_7_hijack : NesSpec.T_CPU_7_hijack := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:22-23"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem T_CPU_7_hijack_mid : NesSpec.T_CPU_7_hijack_mid := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:25-26"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem T_CPU_7_irq_masked_core : NesSpec.T_CPU_7_irq_masked_core := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:28-29"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem T_CPU_7_nmi_latency : NesSpec.T_CPU_7_nmi_latency := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:31-32"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem T_CPU_7_nmi_latency_edge : NesSpec.T_CPU_7_nmi_latency_edge := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:34-35"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem T_CPU_7_nmi_latency_mid : NesSpec.T_CPU_7_nmi_latency_mid := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:37-38"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem T_CPU_7_nmi_taken : NesSpec.T_CPU_7_nmi_taken := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:40-41"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem hj_quiet_run : NesSpec.hj_quiet_run := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:43-44"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem runSched_add : NesSpec.runSched_add := sorry
end NesProofs
end

-- statement from "PROOF/NesProofs/Specs/SecondaryInterrupts.lean:46-47"
section
namespace NesProofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem runSched_const : NesSpec.runSched_const := sorry
end NesProofs
end
