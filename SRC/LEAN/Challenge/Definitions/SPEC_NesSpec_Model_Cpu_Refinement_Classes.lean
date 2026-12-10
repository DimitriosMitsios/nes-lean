import Challenge.Definitions.SPEC_NesSpec_Model_Cpu_Refinement_Prefix

-- copied from "SPEC/NesSpec/Model/Cpu/Refinement/Classes.lean:8-10"
section
namespace Nes
namespace Cpu
namespace Proofs
namespace Refinement
open Nes Nes.Cpu MicroState
/-- **T-REF-1** (statement). -/
def T_REF_1_stmt : Prop :=
  ∀ (s : State) (m : Mem), s.halted = false → microStep s m = step s m
end Refinement
end Proofs
end Cpu
end Nes
end

-- copied from "SPEC/NesSpec/Model/Cpu/Refinement/Classes.lean:16-19"
section
namespace Nes
namespace Cpu
namespace Proofs
namespace Refinement
open Nes Nes.Cpu MicroState
/-- T-REF-1 restricted to the opcodes of one instruction class. -/
def ClassRefines (c : Cls) : Prop :=
  ∀ (s : State) (m : Mem), s.halted = false → classify (decode (m.read s.pc)) = c →
    microStep s m = step s m
end Refinement
end Proofs
end Cpu
end Nes
end
