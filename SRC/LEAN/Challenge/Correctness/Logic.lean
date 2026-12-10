import Challenge.Definitions.CODE.Nes.Cpu.Isa
import Challenge.Definitions.PROOF.NesProofs.Hoare.Logic
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Stack
import Challenge.Definitions.SPEC.NesSpec.Model.Hoare.Logic

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:124-125"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem Agree.union_left {F G : Region} {m m' : Mem} (h : Agree F m m') :
    Agree (F.union G) m m' := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:127-128"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem Agree.union_right {F G : Region} {m m' : Mem} (h : Agree G m m') :
    Agree (F.union G) m m' := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:144-145"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem Agree.write_self {F : Region} {m : Mem} {a : UInt16} (v : UInt8) (ha : F a) :
    Agree F m (m.write a v) := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:232-235"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem CTriple.of_step {P Q : Assn} {e x : UInt16} {c : Nat}
    (h : ∀ s m, P s m → s.pc = e →
      (step s m).1.pc = x ∧ Q (step s m).1 (step s m).2.1 ∧ (step s m).2.2 = c) :
    CTriple P e x Q c := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:186-188"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem Triple.intro {P Q : Assn} {e x : UInt16}
    (h : ∀ s m, P s m → s.pc = e → ∃ n, (steps n s m).1.pc = x ∧ Q (steps n s m).1 (steps n s m).2.1) :
    Triple P e x Q := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:242-245"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem TripleM.of_step {P Q : Assn} {e x : UInt16} {F : Region}
    (h : ∀ s m, P s m → s.pc = e →
      (step s m).1.pc = x ∧ Q (step s m).1 (step s m).2.1 ∧ Agree F m (step s m).2.1) :
    TripleM P e x Q F := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:147-165"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem codeAt_indep (base : UInt16) (bytes : List UInt8) (F : Region)
    (h : ∀ i, i < bytes.length → ¬ F (base + UInt16.ofNat i)) :
    Indep (fun m => codeAt m base bytes) F := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:253-253"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_00 : decode 0x00 = ⟨.BRK, .imp, 7, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:254-254"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_01 : decode 0x01 = ⟨.ORA, .indx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:255-255"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_02 : decode 0x02 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:256-256"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_03 : decode 0x03 = ⟨.SLO, .indx, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:257-257"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_04 : decode 0x04 = ⟨.NOP, .zp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:258-258"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_05 : decode 0x05 = ⟨.ORA, .zp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:259-259"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_06 : decode 0x06 = ⟨.ASL, .zp, 5, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:260-260"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_07 : decode 0x07 = ⟨.SLO, .zp, 5, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:261-261"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_08 : decode 0x08 = ⟨.PHP, .imp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:262-262"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_09 : decode 0x09 = ⟨.ORA, .imm, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:263-263"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_0A : decode 0x0A = ⟨.ASL, .acc, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:264-264"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_0B : decode 0x0B = ⟨.ANC, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:265-265"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_0C : decode 0x0C = ⟨.NOP, .abs, 4, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:266-266"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_0D : decode 0x0D = ⟨.ORA, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:267-267"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_0E : decode 0x0E = ⟨.ASL, .abs, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:268-268"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_0F : decode 0x0F = ⟨.SLO, .abs, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:270-270"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_11 : decode 0x11 = ⟨.ORA, .indy, 5, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:271-271"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_12 : decode 0x12 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:272-272"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_13 : decode 0x13 = ⟨.SLO, .indy, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:273-273"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_14 : decode 0x14 = ⟨.NOP, .zpx, 4, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:274-274"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_15 : decode 0x15 = ⟨.ORA, .zpx, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:275-275"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_16 : decode 0x16 = ⟨.ASL, .zpx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:276-276"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_17 : decode 0x17 = ⟨.SLO, .zpx, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:278-278"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_19 : decode 0x19 = ⟨.ORA, .absy, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:279-279"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_1A : decode 0x1A = ⟨.NOP, .imp, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:280-280"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_1B : decode 0x1B = ⟨.SLO, .absy, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:281-281"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_1C : decode 0x1C = ⟨.NOP, .absx, 4, true, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:282-282"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_1D : decode 0x1D = ⟨.ORA, .absx, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:283-283"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_1E : decode 0x1E = ⟨.ASL, .absx, 7, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:284-284"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_1F : decode 0x1F = ⟨.SLO, .absx, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:285-285"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_20 : decode 0x20 = ⟨.JSR, .abs, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:286-286"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_21 : decode 0x21 = ⟨.AND, .indx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:287-287"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_22 : decode 0x22 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:288-288"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_23 : decode 0x23 = ⟨.RLA, .indx, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:289-289"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_24 : decode 0x24 = ⟨.BIT, .zp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:290-290"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_25 : decode 0x25 = ⟨.AND, .zp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:291-291"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_26 : decode 0x26 = ⟨.ROL, .zp, 5, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:292-292"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_27 : decode 0x27 = ⟨.RLA, .zp, 5, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:293-293"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_28 : decode 0x28 = ⟨.PLP, .imp, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:294-294"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_29 : decode 0x29 = ⟨.AND, .imm, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:295-295"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_2A : decode 0x2A = ⟨.ROL, .acc, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:296-296"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_2B : decode 0x2B = ⟨.ANC, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:297-297"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_2C : decode 0x2C = ⟨.BIT, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:298-298"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_2D : decode 0x2D = ⟨.AND, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:299-299"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_2E : decode 0x2E = ⟨.ROL, .abs, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:300-300"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_2F : decode 0x2F = ⟨.RLA, .abs, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:302-302"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_31 : decode 0x31 = ⟨.AND, .indy, 5, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:303-303"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_32 : decode 0x32 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:304-304"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_33 : decode 0x33 = ⟨.RLA, .indy, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:305-305"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_34 : decode 0x34 = ⟨.NOP, .zpx, 4, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:306-306"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_35 : decode 0x35 = ⟨.AND, .zpx, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:307-307"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_36 : decode 0x36 = ⟨.ROL, .zpx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:308-308"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_37 : decode 0x37 = ⟨.RLA, .zpx, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:310-310"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_39 : decode 0x39 = ⟨.AND, .absy, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:311-311"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_3A : decode 0x3A = ⟨.NOP, .imp, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:312-312"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_3B : decode 0x3B = ⟨.RLA, .absy, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:313-313"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_3C : decode 0x3C = ⟨.NOP, .absx, 4, true, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:314-314"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_3D : decode 0x3D = ⟨.AND, .absx, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:315-315"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_3E : decode 0x3E = ⟨.ROL, .absx, 7, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:316-316"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_3F : decode 0x3F = ⟨.RLA, .absx, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:317-317"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_40 : decode 0x40 = ⟨.RTI, .imp, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:318-318"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_41 : decode 0x41 = ⟨.EOR, .indx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:319-319"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_42 : decode 0x42 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:320-320"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_43 : decode 0x43 = ⟨.SRE, .indx, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:321-321"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_44 : decode 0x44 = ⟨.NOP, .zp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:322-322"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_45 : decode 0x45 = ⟨.EOR, .zp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:324-324"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_47 : decode 0x47 = ⟨.SRE, .zp, 5, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:325-325"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_48 : decode 0x48 = ⟨.PHA, .imp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:326-326"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_49 : decode 0x49 = ⟨.EOR, .imm, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:327-327"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_4A : decode 0x4A = ⟨.LSR, .acc, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:328-328"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_4B : decode 0x4B = ⟨.ALR, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:329-329"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_4C : decode 0x4C = ⟨.JMP, .abs, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:330-330"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_4D : decode 0x4D = ⟨.EOR, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:331-331"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_4E : decode 0x4E = ⟨.LSR, .abs, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:332-332"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_4F : decode 0x4F = ⟨.SRE, .abs, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:334-334"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_51 : decode 0x51 = ⟨.EOR, .indy, 5, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:335-335"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_52 : decode 0x52 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:336-336"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_53 : decode 0x53 = ⟨.SRE, .indy, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:337-337"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_54 : decode 0x54 = ⟨.NOP, .zpx, 4, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:338-338"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_55 : decode 0x55 = ⟨.EOR, .zpx, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:339-339"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_56 : decode 0x56 = ⟨.LSR, .zpx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:340-340"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_57 : decode 0x57 = ⟨.SRE, .zpx, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:341-341"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_58 : decode 0x58 = ⟨.CLI, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:342-342"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_59 : decode 0x59 = ⟨.EOR, .absy, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:343-343"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_5A : decode 0x5A = ⟨.NOP, .imp, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:344-344"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_5B : decode 0x5B = ⟨.SRE, .absy, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:345-345"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_5C : decode 0x5C = ⟨.NOP, .absx, 4, true, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:346-346"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_5D : decode 0x5D = ⟨.EOR, .absx, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:347-347"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_5E : decode 0x5E = ⟨.LSR, .absx, 7, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:348-348"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_5F : decode 0x5F = ⟨.SRE, .absx, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:349-349"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_60 : decode 0x60 = ⟨.RTS, .imp, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:350-350"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_61 : decode 0x61 = ⟨.ADC, .indx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:351-351"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_62 : decode 0x62 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:352-352"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_63 : decode 0x63 = ⟨.RRA, .indx, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:353-353"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_64 : decode 0x64 = ⟨.NOP, .zp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:356-356"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_67 : decode 0x67 = ⟨.RRA, .zp, 5, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:357-357"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_68 : decode 0x68 = ⟨.PLA, .imp, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:358-358"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_69 : decode 0x69 = ⟨.ADC, .imm, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:360-360"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_6B : decode 0x6B = ⟨.ARR, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:361-361"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_6C : decode 0x6C = ⟨.JMP, .ind, 5, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:362-362"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_6D : decode 0x6D = ⟨.ADC, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:363-363"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_6E : decode 0x6E = ⟨.ROR, .abs, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:364-364"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_6F : decode 0x6F = ⟨.RRA, .abs, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:366-366"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_71 : decode 0x71 = ⟨.ADC, .indy, 5, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:367-367"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_72 : decode 0x72 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:368-368"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_73 : decode 0x73 = ⟨.RRA, .indy, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:369-369"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_74 : decode 0x74 = ⟨.NOP, .zpx, 4, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:370-370"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_75 : decode 0x75 = ⟨.ADC, .zpx, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:371-371"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_76 : decode 0x76 = ⟨.ROR, .zpx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:372-372"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_77 : decode 0x77 = ⟨.RRA, .zpx, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:373-373"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_78 : decode 0x78 = ⟨.SEI, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:374-374"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_79 : decode 0x79 = ⟨.ADC, .absy, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:375-375"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_7A : decode 0x7A = ⟨.NOP, .imp, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:376-376"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_7B : decode 0x7B = ⟨.RRA, .absy, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:377-377"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_7C : decode 0x7C = ⟨.NOP, .absx, 4, true, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:378-378"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_7D : decode 0x7D = ⟨.ADC, .absx, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:379-379"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_7E : decode 0x7E = ⟨.ROR, .absx, 7, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:380-380"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_7F : decode 0x7F = ⟨.RRA, .absx, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:381-381"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_80 : decode 0x80 = ⟨.NOP, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:382-382"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_81 : decode 0x81 = ⟨.STA, .indx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:383-383"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_82 : decode 0x82 = ⟨.NOP, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:384-384"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_83 : decode 0x83 = ⟨.SAX, .indx, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:385-385"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_84 : decode 0x84 = ⟨.STY, .zp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:387-387"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_86 : decode 0x86 = ⟨.STX, .zp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:388-388"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_87 : decode 0x87 = ⟨.SAX, .zp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:389-389"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_88 : decode 0x88 = ⟨.DEY, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:390-390"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_89 : decode 0x89 = ⟨.NOP, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:391-391"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_8A : decode 0x8A = ⟨.TXA, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:392-392"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_8B : decode 0x8B = ⟨.XAA, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:393-393"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_8C : decode 0x8C = ⟨.STY, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:394-394"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_8D : decode 0x8D = ⟨.STA, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:395-395"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_8E : decode 0x8E = ⟨.STX, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:396-396"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_8F : decode 0x8F = ⟨.SAX, .abs, 4, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:399-399"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_92 : decode 0x92 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:400-400"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_93 : decode 0x93 = ⟨.AHX, .indy, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:401-401"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_94 : decode 0x94 = ⟨.STY, .zpx, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:402-402"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_95 : decode 0x95 = ⟨.STA, .zpx, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:403-403"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_96 : decode 0x96 = ⟨.STX, .zpy, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:404-404"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_97 : decode 0x97 = ⟨.SAX, .zpy, 4, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:406-406"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_99 : decode 0x99 = ⟨.STA, .absy, 5, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:407-407"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_9A : decode 0x9A = ⟨.TXS, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:408-408"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_9B : decode 0x9B = ⟨.TAS, .absy, 5, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:409-409"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_9C : decode 0x9C = ⟨.SHY, .absx, 5, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:410-410"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_9D : decode 0x9D = ⟨.STA, .absx, 5, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:411-411"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_9E : decode 0x9E = ⟨.SHX, .absy, 5, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:412-412"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_9F : decode 0x9F = ⟨.AHX, .absy, 5, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:414-414"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_A1 : decode 0xA1 = ⟨.LDA, .indx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:416-416"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_A3 : decode 0xA3 = ⟨.LAX, .indx, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:417-417"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_A4 : decode 0xA4 = ⟨.LDY, .zp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:419-419"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_A6 : decode 0xA6 = ⟨.LDX, .zp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:420-420"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_A7 : decode 0xA7 = ⟨.LAX, .zp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:421-421"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_A8 : decode 0xA8 = ⟨.TAY, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:423-423"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_AA : decode 0xAA = ⟨.TAX, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:424-424"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_AB : decode 0xAB = ⟨.LAX, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:425-425"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_AC : decode 0xAC = ⟨.LDY, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:426-426"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_AD : decode 0xAD = ⟨.LDA, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:427-427"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_AE : decode 0xAE = ⟨.LDX, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:428-428"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_AF : decode 0xAF = ⟨.LAX, .abs, 4, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:431-431"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_B2 : decode 0xB2 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:432-432"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_B3 : decode 0xB3 = ⟨.LAX, .indy, 5, true, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:433-433"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_B4 : decode 0xB4 = ⟨.LDY, .zpx, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:434-434"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_B5 : decode 0xB5 = ⟨.LDA, .zpx, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:435-435"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_B6 : decode 0xB6 = ⟨.LDX, .zpy, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:436-436"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_B7 : decode 0xB7 = ⟨.LAX, .zpy, 4, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:437-437"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_B8 : decode 0xB8 = ⟨.CLV, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:438-438"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_B9 : decode 0xB9 = ⟨.LDA, .absy, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:439-439"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_BA : decode 0xBA = ⟨.TSX, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:440-440"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_BB : decode 0xBB = ⟨.LAS, .absy, 4, true, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:441-441"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_BC : decode 0xBC = ⟨.LDY, .absx, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:442-442"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_BD : decode 0xBD = ⟨.LDA, .absx, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:443-443"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_BE : decode 0xBE = ⟨.LDX, .absy, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:444-444"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_BF : decode 0xBF = ⟨.LAX, .absy, 4, true, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:445-445"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_C0 : decode 0xC0 = ⟨.CPY, .imm, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:446-446"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_C1 : decode 0xC1 = ⟨.CMP, .indx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:447-447"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_C2 : decode 0xC2 = ⟨.NOP, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:448-448"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_C3 : decode 0xC3 = ⟨.DCP, .indx, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:449-449"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_C4 : decode 0xC4 = ⟨.CPY, .zp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:451-451"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_C6 : decode 0xC6 = ⟨.DEC, .zp, 5, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:452-452"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_C7 : decode 0xC7 = ⟨.DCP, .zp, 5, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:456-456"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_CB : decode 0xCB = ⟨.SBX, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:457-457"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_CC : decode 0xCC = ⟨.CPY, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:458-458"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_CD : decode 0xCD = ⟨.CMP, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:459-459"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_CE : decode 0xCE = ⟨.DEC, .abs, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:460-460"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_CF : decode 0xCF = ⟨.DCP, .abs, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:462-462"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_D1 : decode 0xD1 = ⟨.CMP, .indy, 5, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:463-463"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_D2 : decode 0xD2 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:464-464"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_D3 : decode 0xD3 = ⟨.DCP, .indy, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:465-465"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_D4 : decode 0xD4 = ⟨.NOP, .zpx, 4, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:466-466"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_D5 : decode 0xD5 = ⟨.CMP, .zpx, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:467-467"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_D6 : decode 0xD6 = ⟨.DEC, .zpx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:468-468"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_D7 : decode 0xD7 = ⟨.DCP, .zpx, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:469-469"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_D8 : decode 0xD8 = ⟨.CLD, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:470-470"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_D9 : decode 0xD9 = ⟨.CMP, .absy, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:471-471"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_DA : decode 0xDA = ⟨.NOP, .imp, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:472-472"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_DB : decode 0xDB = ⟨.DCP, .absy, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:473-473"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_DC : decode 0xDC = ⟨.NOP, .absx, 4, true, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:474-474"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_DD : decode 0xDD = ⟨.CMP, .absx, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:475-475"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_DE : decode 0xDE = ⟨.DEC, .absx, 7, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:476-476"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_DF : decode 0xDF = ⟨.DCP, .absx, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:477-477"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_E0 : decode 0xE0 = ⟨.CPX, .imm, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:478-478"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_E1 : decode 0xE1 = ⟨.SBC, .indx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:479-479"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_E2 : decode 0xE2 = ⟨.NOP, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:480-480"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_E3 : decode 0xE3 = ⟨.ISC, .indx, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:481-481"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_E4 : decode 0xE4 = ⟨.CPX, .zp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:482-482"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_E5 : decode 0xE5 = ⟨.SBC, .zp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:483-483"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_E6 : decode 0xE6 = ⟨.INC, .zp, 5, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:484-484"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_E7 : decode 0xE7 = ⟨.ISC, .zp, 5, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:487-487"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_EA : decode 0xEA = ⟨.NOP, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:488-488"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_EB : decode 0xEB = ⟨.SBC, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:489-489"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_EC : decode 0xEC = ⟨.CPX, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:490-490"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_ED : decode 0xED = ⟨.SBC, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:491-491"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_EE : decode 0xEE = ⟨.INC, .abs, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:492-492"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_EF : decode 0xEF = ⟨.ISC, .abs, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:494-494"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_F1 : decode 0xF1 = ⟨.SBC, .indy, 5, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:495-495"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_F2 : decode 0xF2 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:496-496"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_F3 : decode 0xF3 = ⟨.ISC, .indy, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:497-497"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_F4 : decode 0xF4 = ⟨.NOP, .zpx, 4, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:498-498"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_F5 : decode 0xF5 = ⟨.SBC, .zpx, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:499-499"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_F6 : decode 0xF6 = ⟨.INC, .zpx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:500-500"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_F7 : decode 0xF7 = ⟨.ISC, .zpx, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:501-501"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_F8 : decode 0xF8 = ⟨.SED, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:502-502"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_F9 : decode 0xF9 = ⟨.SBC, .absy, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:503-503"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_FA : decode 0xFA = ⟨.NOP, .imp, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:504-504"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_FB : decode 0xFB = ⟨.ISC, .absy, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:505-505"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_FC : decode 0xFC = ⟨.NOP, .absx, 4, true, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:506-506"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_FD : decode 0xFD = ⟨.SBC, .absx, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:507-507"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_FE : decode 0xFE = ⟨.INC, .absx, 7, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:508-508"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem dec_FF : decode 0xFF = ⟨.ISC, .absx, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:71-85"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem steps_eq_repeat (n : Nat) (s : State) (m : Mem) :
    ((steps n s m).1, (steps n s m).2.1) =
      Nat.repeat (fun r : State × Mem => ((step r.1 r.2).1, (step r.1 r.2).2.1)) n (s, m) := sorry
end Hoare
end Nes
end
