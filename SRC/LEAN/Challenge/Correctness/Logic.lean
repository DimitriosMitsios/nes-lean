import Challenge.Definitions.CODE.Nes.Cpu.Isa
import Challenge.Definitions.PROOF.NesProofs.Hoare.Logic
import Challenge.Definitions.SPEC.NesSpec.Model.Cpu.Stack
import Challenge.Definitions.SPEC.NesSpec.Model.Hoare.Logic

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:124-125"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- If two memories agree on every address outside region F, they also agree outside the union
    of F with any region G. -/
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
/-- If two memories agree on every address outside region G, they also agree outside the union
    of any region F with G. -/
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
/-- Writing any byte to an address inside region F gives a memory that agrees with the original
    on every address outside F. -/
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
/-- If from every state satisfying P at the entry address one instruction reaches the exit
    address, satisfies Q and takes exactly c cycles, then the cycle-exact Hoare triple for P,
    entry, exit, Q and c holds. -/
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
/-- If from every state satisfying P at the entry address some number of instructions reaches
    the exit address in a state satisfying Q, then the total-correctness Hoare triple holds. -/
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
/-- If from every state satisfying P at the entry address one instruction reaches the exit
    address, satisfies Q and changes memory only inside region F, then the Hoare triple with
    modified region F holds. -/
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
/-- If none of the addresses holding a list of code bytes (base, base+1, ..., wrapping) lies in
    region F, then any memory change confined to F keeps those bytes stored there. -/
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
/-- The opcode decoder maps byte $00 to the official BRK instruction with implied addressing and
    a base cost of 7 cycles, with no page-crossing penalty. -/
theorem dec_00 : decode 0x00 = ⟨.BRK, .imp, 7, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:254-254"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $01 to the official ORA instruction with indexed-indirect (X)
    addressing and a base cost of 6 cycles, with no page-crossing penalty. -/
theorem dec_01 : decode 0x01 = ⟨.ORA, .indx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:255-255"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $02 to the unofficial JAM instruction with implied addressing
    and a base cost of 3 cycles, with no page-crossing penalty. -/
theorem dec_02 : decode 0x02 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:256-256"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $03 to the unofficial SLO instruction with indexed-indirect (X)
    addressing and a base cost of 8 cycles, with no page-crossing penalty. -/
theorem dec_03 : decode 0x03 = ⟨.SLO, .indx, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:257-257"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $04 to the unofficial NOP instruction with zero-page addressing
    and a base cost of 3 cycles, with no page-crossing penalty. -/
theorem dec_04 : decode 0x04 = ⟨.NOP, .zp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:258-258"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $05 to the official ORA instruction with zero-page addressing
    and a base cost of 3 cycles, with no page-crossing penalty. -/
theorem dec_05 : decode 0x05 = ⟨.ORA, .zp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:259-259"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $06 to the official ASL instruction with zero-page addressing
    and a base cost of 5 cycles, with no page-crossing penalty. -/
theorem dec_06 : decode 0x06 = ⟨.ASL, .zp, 5, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:260-260"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $07 to the unofficial SLO instruction with zero-page addressing
    and a base cost of 5 cycles, with no page-crossing penalty. -/
theorem dec_07 : decode 0x07 = ⟨.SLO, .zp, 5, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:261-261"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $08 to the official PHP instruction with implied addressing and
    a base cost of 3 cycles, with no page-crossing penalty. -/
theorem dec_08 : decode 0x08 = ⟨.PHP, .imp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:262-262"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $09 to the official ORA instruction with immediate addressing
    and a base cost of 2 cycles, with no page-crossing penalty. -/
theorem dec_09 : decode 0x09 = ⟨.ORA, .imm, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:263-263"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $0A to the official ASL instruction with accumulator addressing
    and a base cost of 2 cycles, with no page-crossing penalty. -/
theorem dec_0A : decode 0x0A = ⟨.ASL, .acc, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:264-264"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $0B to the unofficial ANC instruction with immediate addressing
    and a base cost of 2 cycles, with no page-crossing penalty. -/
theorem dec_0B : decode 0x0B = ⟨.ANC, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:265-265"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $0C to the unofficial NOP instruction with absolute addressing
    and a base cost of 4 cycles, with no page-crossing penalty. -/
theorem dec_0C : decode 0x0C = ⟨.NOP, .abs, 4, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:266-266"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $0D to the official ORA instruction with absolute addressing
    and a base cost of 4 cycles, with no page-crossing penalty. -/
theorem dec_0D : decode 0x0D = ⟨.ORA, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:267-267"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $0E to the official ASL instruction with absolute addressing
    and a base cost of 6 cycles, with no page-crossing penalty. -/
theorem dec_0E : decode 0x0E = ⟨.ASL, .abs, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:268-268"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $0F to the unofficial SLO instruction with absolute addressing
    and a base cost of 6 cycles, with no page-crossing penalty. -/
theorem dec_0F : decode 0x0F = ⟨.SLO, .abs, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:270-270"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $11 to the official ORA instruction with indirect-indexed (Y)
    addressing and a base cost of 5 cycles, plus one extra cycle when indexing crosses a page. -/
theorem dec_11 : decode 0x11 = ⟨.ORA, .indy, 5, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:271-271"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $12 to the unofficial JAM instruction with implied addressing
    and a base cost of 3 cycles, with no page-crossing penalty. -/
theorem dec_12 : decode 0x12 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:272-272"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $13 to the unofficial SLO instruction with indirect-indexed (Y)
    addressing and a base cost of 8 cycles, with no page-crossing penalty. -/
theorem dec_13 : decode 0x13 = ⟨.SLO, .indy, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:273-273"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $14 to the unofficial NOP instruction with zero-page,X
    addressing and a base cost of 4 cycles, with no page-crossing penalty. -/
theorem dec_14 : decode 0x14 = ⟨.NOP, .zpx, 4, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:274-274"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $15 to the official ORA instruction with zero-page,X addressing
    and a base cost of 4 cycles, with no page-crossing penalty. -/
theorem dec_15 : decode 0x15 = ⟨.ORA, .zpx, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:275-275"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $16 to the official ASL instruction with zero-page,X addressing
    and a base cost of 6 cycles, with no page-crossing penalty. -/
theorem dec_16 : decode 0x16 = ⟨.ASL, .zpx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:276-276"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $17 to the unofficial SLO instruction with zero-page,X
    addressing and a base cost of 6 cycles, with no page-crossing penalty. -/
theorem dec_17 : decode 0x17 = ⟨.SLO, .zpx, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:278-278"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $19 to the official ORA instruction with absolute,Y addressing
    and a base cost of 4 cycles, plus one extra cycle when indexing crosses a page. -/
theorem dec_19 : decode 0x19 = ⟨.ORA, .absy, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:279-279"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $1A to the unofficial NOP instruction with implied addressing
    and a base cost of 2 cycles, with no page-crossing penalty. -/
theorem dec_1A : decode 0x1A = ⟨.NOP, .imp, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:280-280"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $1B to the unofficial SLO instruction with absolute,Y
    addressing and a base cost of 7 cycles, with no page-crossing penalty. -/
theorem dec_1B : decode 0x1B = ⟨.SLO, .absy, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:281-281"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $1C to the unofficial NOP instruction with absolute,X
    addressing and a base cost of 4 cycles, plus one extra cycle when indexing crosses a page. -/
theorem dec_1C : decode 0x1C = ⟨.NOP, .absx, 4, true, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:282-282"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $1D to the official ORA instruction with absolute,X addressing
    and a base cost of 4 cycles, plus one extra cycle when indexing crosses a page. -/
theorem dec_1D : decode 0x1D = ⟨.ORA, .absx, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:283-283"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $1E to the official ASL instruction with absolute,X addressing
    and a base cost of 7 cycles, with no page-crossing penalty. -/
theorem dec_1E : decode 0x1E = ⟨.ASL, .absx, 7, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:284-284"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $1F to the unofficial SLO instruction with absolute,X
    addressing and a base cost of 7 cycles, with no page-crossing penalty. -/
theorem dec_1F : decode 0x1F = ⟨.SLO, .absx, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:285-285"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $20 to the official JSR instruction with absolute addressing
    and a base cost of 6 cycles, with no page-crossing penalty. -/
theorem dec_20 : decode 0x20 = ⟨.JSR, .abs, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:286-286"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $21 to the official AND instruction with indexed-indirect (X)
    addressing and a base cost of 6 cycles, with no page-crossing penalty. -/
theorem dec_21 : decode 0x21 = ⟨.AND, .indx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:287-287"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $22 to the unofficial JAM instruction with implied addressing
    and a base cost of 3 cycles, with no page-crossing penalty. -/
theorem dec_22 : decode 0x22 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:288-288"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The opcode decoder maps byte $23 to the unofficial RLA instruction with indexed-indirect (X)
    addressing and a base cost of 8 cycles, with no page-crossing penalty. -/
theorem dec_23 : decode 0x23 = ⟨.RLA, .indx, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:289-289"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x24 to the BIT instruction with zero-page
    addressing, a base cost of 3 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_24 : decode 0x24 = ⟨.BIT, .zp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:290-290"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x25 to the AND instruction with zero-page
    addressing, a base cost of 3 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_25 : decode 0x25 = ⟨.AND, .zp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:291-291"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x26 to the ROL instruction with zero-page
    addressing, a base cost of 5 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_26 : decode 0x26 = ⟨.ROL, .zp, 5, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:292-292"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x27 to the RLA instruction with zero-page
    addressing, a base cost of 5 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_27 : decode 0x27 = ⟨.RLA, .zp, 5, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:293-293"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x28 to the PLP instruction with implied
    addressing, a base cost of 4 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_28 : decode 0x28 = ⟨.PLP, .imp, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:294-294"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x29 to the AND instruction with immediate
    addressing, a base cost of 2 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_29 : decode 0x29 = ⟨.AND, .imm, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:295-295"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x2A to the ROL instruction with accumulator
    addressing, a base cost of 2 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_2A : decode 0x2A = ⟨.ROL, .acc, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:296-296"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x2B to the ANC instruction with immediate
    addressing, a base cost of 2 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_2B : decode 0x2B = ⟨.ANC, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:297-297"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x2C to the BIT instruction with absolute
    addressing, a base cost of 4 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_2C : decode 0x2C = ⟨.BIT, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:298-298"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x2D to the AND instruction with absolute
    addressing, a base cost of 4 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_2D : decode 0x2D = ⟨.AND, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:299-299"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x2E to the ROL instruction with absolute
    addressing, a base cost of 6 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_2E : decode 0x2E = ⟨.ROL, .abs, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:300-300"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x2F to the RLA instruction with absolute
    addressing, a base cost of 6 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_2F : decode 0x2F = ⟨.RLA, .abs, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:302-302"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x31 to the AND instruction with indirect-indexed
    (Y) addressing, a base cost of 5 cycles and one extra cycle when the address crosses a page,
    and marks it as an official (documented) opcode. -/
theorem dec_31 : decode 0x31 = ⟨.AND, .indy, 5, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:303-303"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x32 to the JAM (halt) instruction with implied
    addressing, a base cost of 3 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_32 : decode 0x32 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:304-304"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x33 to the RLA instruction with indirect-indexed
    (Y) addressing, a base cost of 8 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_33 : decode 0x33 = ⟨.RLA, .indy, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:305-305"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x34 to the NOP instruction with zero-page
    X-indexed addressing, a base cost of 4 cycles and no page-crossing extra cycle, and marks it
    as an unofficial (undocumented) opcode. -/
theorem dec_34 : decode 0x34 = ⟨.NOP, .zpx, 4, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:306-306"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x35 to the AND instruction with zero-page
    X-indexed addressing, a base cost of 4 cycles and no page-crossing extra cycle, and marks it
    as an official (documented) opcode. -/
theorem dec_35 : decode 0x35 = ⟨.AND, .zpx, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:307-307"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x36 to the ROL instruction with zero-page
    X-indexed addressing, a base cost of 6 cycles and no page-crossing extra cycle, and marks it
    as an official (documented) opcode. -/
theorem dec_36 : decode 0x36 = ⟨.ROL, .zpx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:308-308"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x37 to the RLA instruction with zero-page
    X-indexed addressing, a base cost of 6 cycles and no page-crossing extra cycle, and marks it
    as an unofficial (undocumented) opcode. -/
theorem dec_37 : decode 0x37 = ⟨.RLA, .zpx, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:310-310"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x39 to the AND instruction with absolute Y-indexed
    addressing, a base cost of 4 cycles and one extra cycle when the address crosses a page, and
    marks it as an official (documented) opcode. -/
theorem dec_39 : decode 0x39 = ⟨.AND, .absy, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:311-311"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x3A to the NOP instruction with implied
    addressing, a base cost of 2 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_3A : decode 0x3A = ⟨.NOP, .imp, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:312-312"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x3B to the RLA instruction with absolute Y-indexed
    addressing, a base cost of 7 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_3B : decode 0x3B = ⟨.RLA, .absy, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:313-313"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x3C to the NOP instruction with absolute X-indexed
    addressing, a base cost of 4 cycles and one extra cycle when the address crosses a page, and
    marks it as an unofficial (undocumented) opcode. -/
theorem dec_3C : decode 0x3C = ⟨.NOP, .absx, 4, true, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:314-314"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x3D to the AND instruction with absolute X-indexed
    addressing, a base cost of 4 cycles and one extra cycle when the address crosses a page, and
    marks it as an official (documented) opcode. -/
theorem dec_3D : decode 0x3D = ⟨.AND, .absx, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:315-315"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x3E to the ROL instruction with absolute X-indexed
    addressing, a base cost of 7 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_3E : decode 0x3E = ⟨.ROL, .absx, 7, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:316-316"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x3F to the RLA instruction with absolute X-indexed
    addressing, a base cost of 7 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_3F : decode 0x3F = ⟨.RLA, .absx, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:317-317"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x40 to the RTI instruction with implied
    addressing, a base cost of 6 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_40 : decode 0x40 = ⟨.RTI, .imp, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:318-318"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x41 to the EOR instruction with indexed-indirect
    (X) addressing, a base cost of 6 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_41 : decode 0x41 = ⟨.EOR, .indx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:319-319"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x42 to the JAM (halt) instruction with implied
    addressing, a base cost of 3 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_42 : decode 0x42 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:320-320"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x43 to the SRE instruction with indexed-indirect
    (X) addressing, a base cost of 8 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_43 : decode 0x43 = ⟨.SRE, .indx, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:321-321"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x44 to the NOP instruction with zero-page
    addressing, a base cost of 3 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_44 : decode 0x44 = ⟨.NOP, .zp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:322-322"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x45 to the EOR instruction with zero-page
    addressing, a base cost of 3 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_45 : decode 0x45 = ⟨.EOR, .zp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:324-324"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x47 to the SRE instruction with zero-page
    addressing, a base cost of 5 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_47 : decode 0x47 = ⟨.SRE, .zp, 5, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:325-325"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x48 to the PHA instruction with implied
    addressing, a base cost of 3 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_48 : decode 0x48 = ⟨.PHA, .imp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:326-326"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x49 to the EOR instruction with immediate
    addressing, a base cost of 2 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_49 : decode 0x49 = ⟨.EOR, .imm, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:327-327"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x4A to the LSR instruction with accumulator
    addressing, a base cost of 2 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_4A : decode 0x4A = ⟨.LSR, .acc, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:328-328"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x4B to the ALR instruction with immediate
    addressing, a base cost of 2 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_4B : decode 0x4B = ⟨.ALR, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:329-329"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x4C to the JMP instruction with absolute
    addressing, a base cost of 3 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_4C : decode 0x4C = ⟨.JMP, .abs, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:330-330"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x4D to the EOR instruction with absolute
    addressing, a base cost of 4 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_4D : decode 0x4D = ⟨.EOR, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:331-331"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x4E to the LSR instruction with absolute
    addressing, a base cost of 6 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_4E : decode 0x4E = ⟨.LSR, .abs, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:332-332"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x4F to the SRE instruction with absolute
    addressing, a base cost of 6 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_4F : decode 0x4F = ⟨.SRE, .abs, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:334-334"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x51 to the EOR instruction with indirect-indexed
    (Y) addressing, a base cost of 5 cycles and one extra cycle when the address crosses a page,
    and marks it as an official (documented) opcode. -/
theorem dec_51 : decode 0x51 = ⟨.EOR, .indy, 5, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:335-335"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x52 to the JAM (halt) instruction with implied
    addressing, a base cost of 3 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_52 : decode 0x52 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:336-336"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x53 to the SRE instruction with indirect-indexed
    (Y) addressing, a base cost of 8 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_53 : decode 0x53 = ⟨.SRE, .indy, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:337-337"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x54 to the NOP instruction with zero-page
    X-indexed addressing, a base cost of 4 cycles and no page-crossing extra cycle, and marks it
    as an unofficial (undocumented) opcode. -/
theorem dec_54 : decode 0x54 = ⟨.NOP, .zpx, 4, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:338-338"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x55 to the EOR instruction with zero-page
    X-indexed addressing, a base cost of 4 cycles and no page-crossing extra cycle, and marks it
    as an official (documented) opcode. -/
theorem dec_55 : decode 0x55 = ⟨.EOR, .zpx, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:339-339"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x56 to the LSR instruction with zero-page
    X-indexed addressing, a base cost of 6 cycles and no page-crossing extra cycle, and marks it
    as an official (documented) opcode. -/
theorem dec_56 : decode 0x56 = ⟨.LSR, .zpx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:340-340"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x57 to the SRE instruction with zero-page
    X-indexed addressing, a base cost of 6 cycles and no page-crossing extra cycle, and marks it
    as an unofficial (undocumented) opcode. -/
theorem dec_57 : decode 0x57 = ⟨.SRE, .zpx, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:341-341"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x58 to the CLI instruction with implied
    addressing, a base cost of 2 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_58 : decode 0x58 = ⟨.CLI, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:342-342"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x59 to the EOR instruction with absolute Y-indexed
    addressing, a base cost of 4 cycles and one extra cycle when the address crosses a page, and
    marks it as an official (documented) opcode. -/
theorem dec_59 : decode 0x59 = ⟨.EOR, .absy, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:343-343"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x5A to the NOP instruction with implied
    addressing, a base cost of 2 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_5A : decode 0x5A = ⟨.NOP, .imp, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:344-344"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x5B to the SRE instruction with absolute Y-indexed
    addressing, a base cost of 7 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_5B : decode 0x5B = ⟨.SRE, .absy, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:345-345"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x5C to the NOP instruction with absolute X-indexed
    addressing, a base cost of 4 cycles and one extra cycle when the address crosses a page, and
    marks it as an unofficial (undocumented) opcode. -/
theorem dec_5C : decode 0x5C = ⟨.NOP, .absx, 4, true, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:346-346"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x5D to the EOR instruction with absolute X-indexed
    addressing, a base cost of 4 cycles and one extra cycle when the address crosses a page, and
    marks it as an official (documented) opcode. -/
theorem dec_5D : decode 0x5D = ⟨.EOR, .absx, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:347-347"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x5E to the LSR instruction with absolute X-indexed
    addressing, a base cost of 7 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_5E : decode 0x5E = ⟨.LSR, .absx, 7, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:348-348"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x5F to the SRE instruction with absolute X-indexed
    addressing, a base cost of 7 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_5F : decode 0x5F = ⟨.SRE, .absx, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:349-349"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x60 to the RTS instruction with implied
    addressing, a base cost of 6 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_60 : decode 0x60 = ⟨.RTS, .imp, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:350-350"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x61 to the ADC instruction with indexed-indirect
    (X) addressing, a base cost of 6 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_61 : decode 0x61 = ⟨.ADC, .indx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:351-351"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x62 to the JAM (halt) instruction with implied
    addressing, a base cost of 3 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_62 : decode 0x62 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:352-352"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x63 to the RRA instruction with indexed-indirect
    (X) addressing, a base cost of 8 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_63 : decode 0x63 = ⟨.RRA, .indx, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:353-353"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x64 to the NOP instruction with zero-page
    addressing, a base cost of 3 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_64 : decode 0x64 = ⟨.NOP, .zp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:356-356"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x67 to the RRA instruction with zero-page
    addressing, a base cost of 5 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_67 : decode 0x67 = ⟨.RRA, .zp, 5, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:357-357"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x68 to the PLA instruction with implied
    addressing, a base cost of 4 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_68 : decode 0x68 = ⟨.PLA, .imp, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:358-358"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x69 to the ADC instruction with immediate
    addressing, a base cost of 2 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_69 : decode 0x69 = ⟨.ADC, .imm, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:360-360"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x6B to the ARR instruction with immediate
    addressing, a base cost of 2 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_6B : decode 0x6B = ⟨.ARR, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:361-361"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x6C to the JMP instruction with indirect
    addressing, a base cost of 5 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_6C : decode 0x6C = ⟨.JMP, .ind, 5, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:362-362"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x6D to the ADC instruction with absolute
    addressing, a base cost of 4 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_6D : decode 0x6D = ⟨.ADC, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:363-363"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x6E to the ROR instruction with absolute
    addressing, a base cost of 6 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_6E : decode 0x6E = ⟨.ROR, .abs, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:364-364"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x6F to the RRA instruction with absolute
    addressing, a base cost of 6 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_6F : decode 0x6F = ⟨.RRA, .abs, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:366-366"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x71 to the ADC instruction with indirect-indexed
    (Y) addressing, a base cost of 5 cycles and one extra cycle when the address crosses a page,
    and marks it as an official (documented) opcode. -/
theorem dec_71 : decode 0x71 = ⟨.ADC, .indy, 5, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:367-367"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x72 to the JAM (halt) instruction with implied
    addressing, a base cost of 3 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_72 : decode 0x72 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:368-368"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x73 to the RRA instruction with indirect-indexed
    (Y) addressing, a base cost of 8 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_73 : decode 0x73 = ⟨.RRA, .indy, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:369-369"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x74 to the NOP instruction with zero-page
    X-indexed addressing, a base cost of 4 cycles and no page-crossing extra cycle, and marks it
    as an unofficial (undocumented) opcode. -/
theorem dec_74 : decode 0x74 = ⟨.NOP, .zpx, 4, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:370-370"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x75 to the ADC instruction with zero-page
    X-indexed addressing, a base cost of 4 cycles and no page-crossing extra cycle, and marks it
    as an official (documented) opcode. -/
theorem dec_75 : decode 0x75 = ⟨.ADC, .zpx, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:371-371"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x76 to the ROR instruction with zero-page
    X-indexed addressing, a base cost of 6 cycles and no page-crossing extra cycle, and marks it
    as an official (documented) opcode. -/
theorem dec_76 : decode 0x76 = ⟨.ROR, .zpx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:372-372"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x77 to the RRA instruction with zero-page
    X-indexed addressing, a base cost of 6 cycles and no page-crossing extra cycle, and marks it
    as an unofficial (undocumented) opcode. -/
theorem dec_77 : decode 0x77 = ⟨.RRA, .zpx, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:373-373"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x78 to the SEI instruction with implied
    addressing, a base cost of 2 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_78 : decode 0x78 = ⟨.SEI, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:374-374"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x79 to the ADC instruction with absolute Y-indexed
    addressing, a base cost of 4 cycles and one extra cycle when the address crosses a page, and
    marks it as an official (documented) opcode. -/
theorem dec_79 : decode 0x79 = ⟨.ADC, .absy, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:375-375"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x7A to the NOP instruction with implied
    addressing, a base cost of 2 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_7A : decode 0x7A = ⟨.NOP, .imp, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:376-376"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x7B to the RRA instruction with absolute Y-indexed
    addressing, a base cost of 7 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_7B : decode 0x7B = ⟨.RRA, .absy, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:377-377"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x7C to the NOP instruction with absolute X-indexed
    addressing, a base cost of 4 cycles and one extra cycle when the address crosses a page, and
    marks it as an unofficial (undocumented) opcode. -/
theorem dec_7C : decode 0x7C = ⟨.NOP, .absx, 4, true, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:378-378"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x7D to the ADC instruction with absolute X-indexed
    addressing, a base cost of 4 cycles and one extra cycle when the address crosses a page, and
    marks it as an official (documented) opcode. -/
theorem dec_7D : decode 0x7D = ⟨.ADC, .absx, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:379-379"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x7E to the ROR instruction with absolute X-indexed
    addressing, a base cost of 7 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_7E : decode 0x7E = ⟨.ROR, .absx, 7, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:380-380"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x7F to the RRA instruction with absolute X-indexed
    addressing, a base cost of 7 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_7F : decode 0x7F = ⟨.RRA, .absx, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:381-381"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x80 to the NOP instruction with immediate
    addressing, a base cost of 2 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_80 : decode 0x80 = ⟨.NOP, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:382-382"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x81 to the STA instruction with indexed-indirect
    (X) addressing, a base cost of 6 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_81 : decode 0x81 = ⟨.STA, .indx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:383-383"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x82 to the NOP instruction with immediate
    addressing, a base cost of 2 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_82 : decode 0x82 = ⟨.NOP, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:384-384"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x83 to the SAX instruction with indexed-indirect
    (X) addressing, a base cost of 6 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_83 : decode 0x83 = ⟨.SAX, .indx, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:385-385"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x84 to the STY instruction with zero-page
    addressing, a base cost of 3 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_84 : decode 0x84 = ⟨.STY, .zp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:387-387"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x86 to the STX instruction with zero-page
    addressing, a base cost of 3 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_86 : decode 0x86 = ⟨.STX, .zp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:388-388"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x87 to the SAX instruction with zero-page
    addressing, a base cost of 3 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_87 : decode 0x87 = ⟨.SAX, .zp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:389-389"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x88 to the DEY instruction with implied
    addressing, a base cost of 2 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_88 : decode 0x88 = ⟨.DEY, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:390-390"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x89 to the NOP instruction with immediate
    addressing, a base cost of 2 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_89 : decode 0x89 = ⟨.NOP, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:391-391"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x8A to the TXA instruction with implied
    addressing, a base cost of 2 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_8A : decode 0x8A = ⟨.TXA, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:392-392"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x8B to the XAA instruction with immediate
    addressing, a base cost of 2 cycles and no page-crossing extra cycle, and marks it as an
    unofficial (undocumented) opcode. -/
theorem dec_8B : decode 0x8B = ⟨.XAA, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:393-393"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x8C to the STY instruction with absolute
    addressing, a base cost of 4 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_8C : decode 0x8C = ⟨.STY, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:394-394"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The CPU model's opcode decoder maps byte 0x8D to the STA instruction with absolute
    addressing, a base cost of 4 cycles and no page-crossing extra cycle, and marks it as an
    official (documented) opcode. -/
theorem dec_8D : decode 0x8D = ⟨.STA, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:395-395"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $8E as the official 6502 instruction STX in
    absolute addressing mode, with a base cost of 4 cycles, and it is not marked as taking an
    extra cycle on a page crossing. -/
theorem dec_8E : decode 0x8E = ⟨.STX, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:396-396"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $8F as the unofficial (undocumented) 6502
    instruction SAX in absolute addressing mode, with a base cost of 4 cycles, and it is not
    marked as taking an extra cycle on a page crossing. -/
theorem dec_8F : decode 0x8F = ⟨.SAX, .abs, 4, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:399-399"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $92 as the unofficial (undocumented) 6502
    instruction JAM (halt the CPU) in implied addressing mode, with a base cost of 3 cycles, and
    it is not marked as taking an extra cycle on a page crossing. -/
theorem dec_92 : decode 0x92 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:400-400"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $93 as the unofficial (undocumented) 6502
    instruction AHX in indirect-indexed (zero-page),Y addressing mode, with a base cost of 6
    cycles, and it is not marked as taking an extra cycle on a page crossing. -/
theorem dec_93 : decode 0x93 = ⟨.AHX, .indy, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:401-401"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $94 as the official 6502 instruction STY in
    zero-page,X-indexed addressing mode, with a base cost of 4 cycles, and it is not marked as
    taking an extra cycle on a page crossing. -/
theorem dec_94 : decode 0x94 = ⟨.STY, .zpx, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:402-402"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $95 as the official 6502 instruction STA in
    zero-page,X-indexed addressing mode, with a base cost of 4 cycles, and it is not marked as
    taking an extra cycle on a page crossing. -/
theorem dec_95 : decode 0x95 = ⟨.STA, .zpx, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:403-403"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $96 as the official 6502 instruction STX in
    zero-page,Y-indexed addressing mode, with a base cost of 4 cycles, and it is not marked as
    taking an extra cycle on a page crossing. -/
theorem dec_96 : decode 0x96 = ⟨.STX, .zpy, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:404-404"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $97 as the unofficial (undocumented) 6502
    instruction SAX in zero-page,Y-indexed addressing mode, with a base cost of 4 cycles, and it
    is not marked as taking an extra cycle on a page crossing. -/
theorem dec_97 : decode 0x97 = ⟨.SAX, .zpy, 4, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:406-406"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $99 as the official 6502 instruction STA in
    absolute,Y-indexed addressing mode, with a base cost of 5 cycles, and it is not marked as
    taking an extra cycle on a page crossing. -/
theorem dec_99 : decode 0x99 = ⟨.STA, .absy, 5, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:407-407"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $9A as the official 6502 instruction TXS in implied
    addressing mode, with a base cost of 2 cycles, and it is not marked as taking an extra cycle
    on a page crossing. -/
theorem dec_9A : decode 0x9A = ⟨.TXS, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:408-408"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $9B as the unofficial (undocumented) 6502
    instruction TAS in absolute,Y-indexed addressing mode, with a base cost of 5 cycles, and it
    is not marked as taking an extra cycle on a page crossing. -/
theorem dec_9B : decode 0x9B = ⟨.TAS, .absy, 5, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:409-409"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $9C as the unofficial (undocumented) 6502
    instruction SHY in absolute,X-indexed addressing mode, with a base cost of 5 cycles, and it
    is not marked as taking an extra cycle on a page crossing. -/
theorem dec_9C : decode 0x9C = ⟨.SHY, .absx, 5, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:410-410"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $9D as the official 6502 instruction STA in
    absolute,X-indexed addressing mode, with a base cost of 5 cycles, and it is not marked as
    taking an extra cycle on a page crossing. -/
theorem dec_9D : decode 0x9D = ⟨.STA, .absx, 5, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:411-411"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $9E as the unofficial (undocumented) 6502
    instruction SHX in absolute,Y-indexed addressing mode, with a base cost of 5 cycles, and it
    is not marked as taking an extra cycle on a page crossing. -/
theorem dec_9E : decode 0x9E = ⟨.SHX, .absy, 5, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:412-412"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $9F as the unofficial (undocumented) 6502
    instruction AHX in absolute,Y-indexed addressing mode, with a base cost of 5 cycles, and it
    is not marked as taking an extra cycle on a page crossing. -/
theorem dec_9F : decode 0x9F = ⟨.AHX, .absy, 5, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:414-414"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $A1 as the official 6502 instruction LDA in
    indexed-indirect (zero-page,X) addressing mode, with a base cost of 6 cycles, and it is not
    marked as taking an extra cycle on a page crossing. -/
theorem dec_A1 : decode 0xA1 = ⟨.LDA, .indx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:416-416"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $A3 as the unofficial (undocumented) 6502
    instruction LAX in indexed-indirect (zero-page,X) addressing mode, with a base cost of 6
    cycles, and it is not marked as taking an extra cycle on a page crossing. -/
theorem dec_A3 : decode 0xA3 = ⟨.LAX, .indx, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:417-417"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $A4 as the official 6502 instruction LDY in
    zero-page addressing mode, with a base cost of 3 cycles, and it is not marked as taking an
    extra cycle on a page crossing. -/
theorem dec_A4 : decode 0xA4 = ⟨.LDY, .zp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:419-419"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $A6 as the official 6502 instruction LDX in
    zero-page addressing mode, with a base cost of 3 cycles, and it is not marked as taking an
    extra cycle on a page crossing. -/
theorem dec_A6 : decode 0xA6 = ⟨.LDX, .zp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:420-420"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $A7 as the unofficial (undocumented) 6502
    instruction LAX in zero-page addressing mode, with a base cost of 3 cycles, and it is not
    marked as taking an extra cycle on a page crossing. -/
theorem dec_A7 : decode 0xA7 = ⟨.LAX, .zp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:421-421"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $A8 as the official 6502 instruction TAY in implied
    addressing mode, with a base cost of 2 cycles, and it is not marked as taking an extra cycle
    on a page crossing. -/
theorem dec_A8 : decode 0xA8 = ⟨.TAY, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:423-423"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $AA as the official 6502 instruction TAX in implied
    addressing mode, with a base cost of 2 cycles, and it is not marked as taking an extra cycle
    on a page crossing. -/
theorem dec_AA : decode 0xAA = ⟨.TAX, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:424-424"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $AB as the unofficial (undocumented) 6502
    instruction LAX in immediate addressing mode, with a base cost of 2 cycles, and it is not
    marked as taking an extra cycle on a page crossing. -/
theorem dec_AB : decode 0xAB = ⟨.LAX, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:425-425"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $AC as the official 6502 instruction LDY in
    absolute addressing mode, with a base cost of 4 cycles, and it is not marked as taking an
    extra cycle on a page crossing. -/
theorem dec_AC : decode 0xAC = ⟨.LDY, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:426-426"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $AD as the official 6502 instruction LDA in
    absolute addressing mode, with a base cost of 4 cycles, and it is not marked as taking an
    extra cycle on a page crossing. -/
theorem dec_AD : decode 0xAD = ⟨.LDA, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:427-427"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $AE as the official 6502 instruction LDX in
    absolute addressing mode, with a base cost of 4 cycles, and it is not marked as taking an
    extra cycle on a page crossing. -/
theorem dec_AE : decode 0xAE = ⟨.LDX, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:428-428"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $AF as the unofficial (undocumented) 6502
    instruction LAX in absolute addressing mode, with a base cost of 4 cycles, and it is not
    marked as taking an extra cycle on a page crossing. -/
theorem dec_AF : decode 0xAF = ⟨.LAX, .abs, 4, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:431-431"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $B2 as the unofficial (undocumented) 6502
    instruction JAM (halt the CPU) in implied addressing mode, with a base cost of 3 cycles, and
    it is not marked as taking an extra cycle on a page crossing. -/
theorem dec_B2 : decode 0xB2 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:432-432"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $B3 as the unofficial (undocumented) 6502
    instruction LAX in indirect-indexed (zero-page),Y addressing mode, with a base cost of 5
    cycles, and it is marked as taking one extra cycle when the effective address crosses a
    page. -/
theorem dec_B3 : decode 0xB3 = ⟨.LAX, .indy, 5, true, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:433-433"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $B4 as the official 6502 instruction LDY in
    zero-page,X-indexed addressing mode, with a base cost of 4 cycles, and it is not marked as
    taking an extra cycle on a page crossing. -/
theorem dec_B4 : decode 0xB4 = ⟨.LDY, .zpx, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:434-434"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $B5 as the official 6502 instruction LDA in
    zero-page,X-indexed addressing mode, with a base cost of 4 cycles, and it is not marked as
    taking an extra cycle on a page crossing. -/
theorem dec_B5 : decode 0xB5 = ⟨.LDA, .zpx, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:435-435"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $B6 as the official 6502 instruction LDX in
    zero-page,Y-indexed addressing mode, with a base cost of 4 cycles, and it is not marked as
    taking an extra cycle on a page crossing. -/
theorem dec_B6 : decode 0xB6 = ⟨.LDX, .zpy, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:436-436"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $B7 as the unofficial (undocumented) 6502
    instruction LAX in zero-page,Y-indexed addressing mode, with a base cost of 4 cycles, and it
    is not marked as taking an extra cycle on a page crossing. -/
theorem dec_B7 : decode 0xB7 = ⟨.LAX, .zpy, 4, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:437-437"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $B8 as the official 6502 instruction CLV in implied
    addressing mode, with a base cost of 2 cycles, and it is not marked as taking an extra cycle
    on a page crossing. -/
theorem dec_B8 : decode 0xB8 = ⟨.CLV, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:438-438"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $B9 as the official 6502 instruction LDA in
    absolute,Y-indexed addressing mode, with a base cost of 4 cycles, and it is marked as taking
    one extra cycle when the effective address crosses a page. -/
theorem dec_B9 : decode 0xB9 = ⟨.LDA, .absy, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:439-439"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $BA as the official 6502 instruction TSX in implied
    addressing mode, with a base cost of 2 cycles, and it is not marked as taking an extra cycle
    on a page crossing. -/
theorem dec_BA : decode 0xBA = ⟨.TSX, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:440-440"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $BB as the unofficial (undocumented) 6502
    instruction LAS in absolute,Y-indexed addressing mode, with a base cost of 4 cycles, and it
    is marked as taking one extra cycle when the effective address crosses a page. -/
theorem dec_BB : decode 0xBB = ⟨.LAS, .absy, 4, true, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:441-441"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $BC as the official 6502 instruction LDY in
    absolute,X-indexed addressing mode, with a base cost of 4 cycles, and it is marked as taking
    one extra cycle when the effective address crosses a page. -/
theorem dec_BC : decode 0xBC = ⟨.LDY, .absx, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:442-442"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $BD as the official 6502 instruction LDA in
    absolute,X-indexed addressing mode, with a base cost of 4 cycles, and it is marked as taking
    one extra cycle when the effective address crosses a page. -/
theorem dec_BD : decode 0xBD = ⟨.LDA, .absx, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:443-443"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $BE as the official 6502 instruction LDX in
    absolute,Y-indexed addressing mode, with a base cost of 4 cycles, and it is marked as taking
    one extra cycle when the effective address crosses a page. -/
theorem dec_BE : decode 0xBE = ⟨.LDX, .absy, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:444-444"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $BF as the unofficial (undocumented) 6502
    instruction LAX in absolute,Y-indexed addressing mode, with a base cost of 4 cycles, and it
    is marked as taking one extra cycle when the effective address crosses a page. -/
theorem dec_BF : decode 0xBF = ⟨.LAX, .absy, 4, true, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:445-445"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $C0 as the official 6502 instruction CPY in
    immediate addressing mode, with a base cost of 2 cycles, and it is not marked as taking an
    extra cycle on a page crossing. -/
theorem dec_C0 : decode 0xC0 = ⟨.CPY, .imm, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:446-446"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $C1 as the official 6502 instruction CMP in
    indexed-indirect (zero-page,X) addressing mode, with a base cost of 6 cycles, and it is not
    marked as taking an extra cycle on a page crossing. -/
theorem dec_C1 : decode 0xC1 = ⟨.CMP, .indx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:447-447"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $C2 as the unofficial (undocumented) 6502
    instruction NOP in immediate addressing mode, with a base cost of 2 cycles, and it is not
    marked as taking an extra cycle on a page crossing. -/
theorem dec_C2 : decode 0xC2 = ⟨.NOP, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:448-448"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $C3 as the unofficial (undocumented) 6502
    instruction DCP in indexed-indirect (zero-page,X) addressing mode, with a base cost of 8
    cycles, and it is not marked as taking an extra cycle on a page crossing. -/
theorem dec_C3 : decode 0xC3 = ⟨.DCP, .indx, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:449-449"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $C4 as the official 6502 instruction CPY in
    zero-page addressing mode, with a base cost of 3 cycles, and it is not marked as taking an
    extra cycle on a page crossing. -/
theorem dec_C4 : decode 0xC4 = ⟨.CPY, .zp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:451-451"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $C6 as the official 6502 instruction DEC in
    zero-page addressing mode, with a base cost of 5 cycles, and it is not marked as taking an
    extra cycle on a page crossing. -/
theorem dec_C6 : decode 0xC6 = ⟨.DEC, .zp, 5, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:452-452"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $C7 as the unofficial (undocumented) 6502
    instruction DCP in zero-page addressing mode, with a base cost of 5 cycles, and it is not
    marked as taking an extra cycle on a page crossing. -/
theorem dec_C7 : decode 0xC7 = ⟨.DCP, .zp, 5, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:456-456"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $CB as the unofficial (undocumented) 6502
    instruction SBX in immediate addressing mode, with a base cost of 2 cycles, and it is not
    marked as taking an extra cycle on a page crossing. -/
theorem dec_CB : decode 0xCB = ⟨.SBX, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:457-457"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $CC as the official 6502 instruction CPY in
    absolute addressing mode, with a base cost of 4 cycles, and it is not marked as taking an
    extra cycle on a page crossing. -/
theorem dec_CC : decode 0xCC = ⟨.CPY, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:458-458"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $CD as the official 6502 instruction CMP in
    absolute addressing mode, with a base cost of 4 cycles, and it is not marked as taking an
    extra cycle on a page crossing. -/
theorem dec_CD : decode 0xCD = ⟨.CMP, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:459-459"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $CE as the official 6502 instruction DEC in
    absolute addressing mode, with a base cost of 6 cycles, and it is not marked as taking an
    extra cycle on a page crossing. -/
theorem dec_CE : decode 0xCE = ⟨.DEC, .abs, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:460-460"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $CF as the unofficial (undocumented) 6502
    instruction DCP in absolute addressing mode, with a base cost of 6 cycles, and it is not
    marked as taking an extra cycle on a page crossing. -/
theorem dec_CF : decode 0xCF = ⟨.DCP, .abs, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:462-462"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $D1 as the official 6502 instruction CMP in
    indirect-indexed (zero-page),Y addressing mode, with a base cost of 5 cycles, and it is
    marked as taking one extra cycle when the effective address crosses a page. -/
theorem dec_D1 : decode 0xD1 = ⟨.CMP, .indy, 5, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:463-463"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $D2 as the unofficial (undocumented) 6502
    instruction JAM (halt the CPU) in implied addressing mode, with a base cost of 3 cycles, and
    it is not marked as taking an extra cycle on a page crossing. -/
theorem dec_D2 : decode 0xD2 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:464-464"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $D3 as the unofficial (undocumented) 6502
    instruction DCP in indirect-indexed (zero-page),Y addressing mode, with a base cost of 8
    cycles, and it is not marked as taking an extra cycle on a page crossing. -/
theorem dec_D3 : decode 0xD3 = ⟨.DCP, .indy, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:465-465"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $D4 as the unofficial (undocumented) 6502
    instruction NOP in zero-page,X-indexed addressing mode, with a base cost of 4 cycles, and it
    is not marked as taking an extra cycle on a page crossing. -/
theorem dec_D4 : decode 0xD4 = ⟨.NOP, .zpx, 4, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:466-466"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $D5 as the official 6502 instruction CMP in
    zero-page,X-indexed addressing mode, with a base cost of 4 cycles, and it is not marked as
    taking an extra cycle on a page crossing. -/
theorem dec_D5 : decode 0xD5 = ⟨.CMP, .zpx, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:467-467"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $D6 as the official 6502 instruction DEC in
    zero-page,X-indexed addressing mode, with a base cost of 6 cycles, and it is not marked as
    taking an extra cycle on a page crossing. -/
theorem dec_D6 : decode 0xD6 = ⟨.DEC, .zpx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:468-468"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $D7 as the unofficial (undocumented) 6502
    instruction DCP in zero-page,X-indexed addressing mode, with a base cost of 6 cycles, and it
    is not marked as taking an extra cycle on a page crossing. -/
theorem dec_D7 : decode 0xD7 = ⟨.DCP, .zpx, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:469-469"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $D8 as the official 6502 instruction CLD in implied
    addressing mode, with a base cost of 2 cycles, and it is not marked as taking an extra cycle
    on a page crossing. -/
theorem dec_D8 : decode 0xD8 = ⟨.CLD, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:470-470"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $D9 as the official 6502 instruction CMP in
    absolute,Y-indexed addressing mode, with a base cost of 4 cycles, and it is marked as taking
    one extra cycle when the effective address crosses a page. -/
theorem dec_D9 : decode 0xD9 = ⟨.CMP, .absy, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:471-471"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $DA as the unofficial (undocumented) 6502
    instruction NOP in implied addressing mode, with a base cost of 2 cycles, and it is not
    marked as taking an extra cycle on a page crossing. -/
theorem dec_DA : decode 0xDA = ⟨.NOP, .imp, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:472-472"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $DB as the unofficial (undocumented) 6502
    instruction DCP in absolute,Y-indexed addressing mode, with a base cost of 7 cycles, and it
    is not marked as taking an extra cycle on a page crossing. -/
theorem dec_DB : decode 0xDB = ⟨.DCP, .absy, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:473-473"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $DC as the unofficial (undocumented) 6502
    instruction NOP in absolute,X-indexed addressing mode, with a base cost of 4 cycles, and it
    is marked as taking one extra cycle when the effective address crosses a page. -/
theorem dec_DC : decode 0xDC = ⟨.NOP, .absx, 4, true, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:474-474"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $DD as the official 6502 instruction CMP in
    absolute,X-indexed addressing mode, with a base cost of 4 cycles, and it is marked as taking
    one extra cycle when the effective address crosses a page. -/
theorem dec_DD : decode 0xDD = ⟨.CMP, .absx, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:475-475"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $DE as the official 6502 instruction DEC in
    absolute,X-indexed addressing mode, with a base cost of 7 cycles, and it is not marked as
    taking an extra cycle on a page crossing. -/
theorem dec_DE : decode 0xDE = ⟨.DEC, .absx, 7, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:476-476"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $DF as the unofficial (undocumented) 6502
    instruction DCP in absolute,X-indexed addressing mode, with a base cost of 7 cycles, and it
    is not marked as taking an extra cycle on a page crossing. -/
theorem dec_DF : decode 0xDF = ⟨.DCP, .absx, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:477-477"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $E0 as the official 6502 instruction CPX in
    immediate addressing mode, with a base cost of 2 cycles, and it is not marked as taking an
    extra cycle on a page crossing. -/
theorem dec_E0 : decode 0xE0 = ⟨.CPX, .imm, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:478-478"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $E1 as the official 6502 instruction SBC in
    indexed-indirect (zero-page,X) addressing mode, with a base cost of 6 cycles, and it is not
    marked as taking an extra cycle on a page crossing. -/
theorem dec_E1 : decode 0xE1 = ⟨.SBC, .indx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:479-479"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $E2 as the unofficial (undocumented) 6502
    instruction NOP in immediate addressing mode, with a base cost of 2 cycles, and it is not
    marked as taking an extra cycle on a page crossing. -/
theorem dec_E2 : decode 0xE2 = ⟨.NOP, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:480-480"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $E3 as the unofficial (undocumented) 6502
    instruction ISC in indexed-indirect (zero-page,X) addressing mode, with a base cost of 8
    cycles, and it is not marked as taking an extra cycle on a page crossing. -/
theorem dec_E3 : decode 0xE3 = ⟨.ISC, .indx, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:481-481"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $E4 as the official 6502 instruction CPX in
    zero-page addressing mode, with a base cost of 3 cycles, and it is not marked as taking an
    extra cycle on a page crossing. -/
theorem dec_E4 : decode 0xE4 = ⟨.CPX, .zp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:482-482"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $E5 as the official 6502 instruction SBC in
    zero-page addressing mode, with a base cost of 3 cycles, and it is not marked as taking an
    extra cycle on a page crossing. -/
theorem dec_E5 : decode 0xE5 = ⟨.SBC, .zp, 3, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:483-483"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $E6 as the official 6502 instruction INC in
    zero-page addressing mode, with a base cost of 5 cycles, and it is not marked as taking an
    extra cycle on a page crossing. -/
theorem dec_E6 : decode 0xE6 = ⟨.INC, .zp, 5, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:484-484"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $E7 as the unofficial (undocumented) 6502
    instruction ISC in zero-page addressing mode, with a base cost of 5 cycles, and it is not
    marked as taking an extra cycle on a page crossing. -/
theorem dec_E7 : decode 0xE7 = ⟨.ISC, .zp, 5, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:487-487"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $EA as the official 6502 instruction NOP in implied
    addressing mode, with a base cost of 2 cycles, and it is not marked as taking an extra cycle
    on a page crossing. -/
theorem dec_EA : decode 0xEA = ⟨.NOP, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:488-488"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $EB as the unofficial (undocumented) 6502
    instruction SBC in immediate addressing mode, with a base cost of 2 cycles, and it is not
    marked as taking an extra cycle on a page crossing. -/
theorem dec_EB : decode 0xEB = ⟨.SBC, .imm, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:489-489"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $EC as the official 6502 instruction CPX in
    absolute addressing mode, with a base cost of 4 cycles, and it is not marked as taking an
    extra cycle on a page crossing. -/
theorem dec_EC : decode 0xEC = ⟨.CPX, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:490-490"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $ED as the official 6502 instruction SBC in
    absolute addressing mode, with a base cost of 4 cycles, and it is not marked as taking an
    extra cycle on a page crossing. -/
theorem dec_ED : decode 0xED = ⟨.SBC, .abs, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:491-491"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $EE as the official 6502 instruction INC in
    absolute addressing mode, with a base cost of 6 cycles, and it is not marked as taking an
    extra cycle on a page crossing. -/
theorem dec_EE : decode 0xEE = ⟨.INC, .abs, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:492-492"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $EF as the unofficial (undocumented) 6502
    instruction ISC in absolute addressing mode, with a base cost of 6 cycles, and it is not
    marked as taking an extra cycle on a page crossing. -/
theorem dec_EF : decode 0xEF = ⟨.ISC, .abs, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:494-494"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $F1 as the official 6502 instruction SBC in
    indirect-indexed (zero-page),Y addressing mode, with a base cost of 5 cycles, and it is
    marked as taking one extra cycle when the effective address crosses a page. -/
theorem dec_F1 : decode 0xF1 = ⟨.SBC, .indy, 5, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:495-495"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $F2 as the unofficial (undocumented) 6502
    instruction JAM (halt the CPU) in implied addressing mode, with a base cost of 3 cycles, and
    it is not marked as taking an extra cycle on a page crossing. -/
theorem dec_F2 : decode 0xF2 = ⟨.JAM, .imp, 3, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:496-496"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $F3 as the unofficial (undocumented) 6502
    instruction ISC in indirect-indexed (zero-page),Y addressing mode, with a base cost of 8
    cycles, and it is not marked as taking an extra cycle on a page crossing. -/
theorem dec_F3 : decode 0xF3 = ⟨.ISC, .indy, 8, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:497-497"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $F4 as the unofficial (undocumented) 6502
    instruction NOP in zero-page,X-indexed addressing mode, with a base cost of 4 cycles, and it
    is not marked as taking an extra cycle on a page crossing. -/
theorem dec_F4 : decode 0xF4 = ⟨.NOP, .zpx, 4, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:498-498"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $F5 as the official 6502 instruction SBC in
    zero-page,X-indexed addressing mode, with a base cost of 4 cycles, and it is not marked as
    taking an extra cycle on a page crossing. -/
theorem dec_F5 : decode 0xF5 = ⟨.SBC, .zpx, 4, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:499-499"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $F6 as the official 6502 instruction INC in
    zero-page,X-indexed addressing mode, with a base cost of 6 cycles, and it is not marked as
    taking an extra cycle on a page crossing. -/
theorem dec_F6 : decode 0xF6 = ⟨.INC, .zpx, 6, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:500-500"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $F7 as the unofficial (undocumented) 6502
    instruction ISC in zero-page,X-indexed addressing mode, with a base cost of 6 cycles, and it
    is not marked as taking an extra cycle on a page crossing. -/
theorem dec_F7 : decode 0xF7 = ⟨.ISC, .zpx, 6, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:501-501"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $F8 as the official 6502 instruction SED in implied
    addressing mode, with a base cost of 2 cycles, and it is not marked as taking an extra cycle
    on a page crossing. -/
theorem dec_F8 : decode 0xF8 = ⟨.SED, .imp, 2, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:502-502"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $F9 as the official 6502 instruction SBC in
    absolute,Y-indexed addressing mode, with a base cost of 4 cycles, and it is marked as taking
    one extra cycle when the effective address crosses a page. -/
theorem dec_F9 : decode 0xF9 = ⟨.SBC, .absy, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:503-503"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $FA as the unofficial (undocumented) 6502
    instruction NOP in implied addressing mode, with a base cost of 2 cycles, and it is not
    marked as taking an extra cycle on a page crossing. -/
theorem dec_FA : decode 0xFA = ⟨.NOP, .imp, 2, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:504-504"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $FB as the unofficial (undocumented) 6502
    instruction ISC in absolute,Y-indexed addressing mode, with a base cost of 7 cycles, and it
    is not marked as taking an extra cycle on a page crossing. -/
theorem dec_FB : decode 0xFB = ⟨.ISC, .absy, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:505-505"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $FC as the unofficial (undocumented) 6502
    instruction NOP in absolute,X-indexed addressing mode, with a base cost of 4 cycles, and it
    is marked as taking one extra cycle when the effective address crosses a page. -/
theorem dec_FC : decode 0xFC = ⟨.NOP, .absx, 4, true, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:506-506"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $FD as the official 6502 instruction SBC in
    absolute,X-indexed addressing mode, with a base cost of 4 cycles, and it is marked as taking
    one extra cycle when the effective address crosses a page. -/
theorem dec_FD : decode 0xFD = ⟨.SBC, .absx, 4, true, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:507-507"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $FE as the official 6502 instruction INC in
    absolute,X-indexed addressing mode, with a base cost of 7 cycles, and it is not marked as
    taking an extra cycle on a page crossing. -/
theorem dec_FE : decode 0xFE = ⟨.INC, .absx, 7, false, true⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:508-508"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- The emulator's opcode table decodes byte $FF as the unofficial (undocumented) 6502
    instruction ISC in absolute,X-indexed addressing mode, with a base cost of 7 cycles, and it
    is not marked as taking an extra cycle on a page crossing. -/
theorem dec_FF : decode 0xFF = ⟨.ISC, .absx, 7, false, false⟩ := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Logic.lean:71-85"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- Running n instructions of the 6502 model from a processor state and memory gives the same
    state and memory as applying the single-instruction step n times (cycle counts aside). -/
theorem steps_eq_repeat (n : Nat) (s : State) (m : Mem) :
    ((steps n s m).1, (steps n s m).2.1) =
      Nat.repeat (fun r : State × Mem => ((step r.1 r.2).1, (step r.1 r.2).2.1)) n (s, m) := sorry
end Hoare
end Nes
end
