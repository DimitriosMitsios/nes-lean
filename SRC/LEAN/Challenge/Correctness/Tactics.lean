import Challenge.Definitions.PROOF_NesProofs_Hoare_Logic
import Challenge.Definitions.SPEC_NesSpec_Model_Hoare_Rules
import Challenge.Definitions.SPEC_NesSpec_Model_Hoare_Tactics

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:174-176"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- A 6502 processor state built from arbitrary A, X, Y, stack pointer, PC and halted values but with the status byte of a state s has the same carry (C) flag as s. -/
theorem mk_p_c (a x y sp : UInt8) (pc : UInt16) (h : Bool) (s : State) :
    (State.mk a x y sp pc s.p h).c = s.c := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:181-182"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- A 6502 processor state built from arbitrary A, X, Y, stack pointer, PC and halted values but with the status byte of a state s has the same decimal (D) flag as s. -/
theorem mk_p_d (a x y sp : UInt8) (pc : UInt16) (h : Bool) (s : State) :
    (State.mk a x y sp pc s.p h).d = s.d := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:179-180"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- A 6502 processor state built from arbitrary A, X, Y, stack pointer, PC and halted values but with the status byte of a state s has the same interrupt-disable (I) flag as s. -/
theorem mk_p_i (a x y sp : UInt8) (pc : UInt16) (h : Bool) (s : State) :
    (State.mk a x y sp pc s.p h).i = s.i := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:185-186"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- A 6502 processor state built from arbitrary A, X, Y, stack pointer, PC and halted values but with the status byte of a state s has the same negative (N) flag as s. -/
theorem mk_p_n (a x y sp : UInt8) (pc : UInt16) (h : Bool) (s : State) :
    (State.mk a x y sp pc s.p h).n = s.n := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:183-184"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- A 6502 processor state built from arbitrary A, X, Y, stack pointer, PC and halted values but with the status byte of a state s has the same overflow (V) flag as s. -/
theorem mk_p_v (a x y sp : UInt8) (pc : UInt16) (h : Bool) (s : State) :
    (State.mk a x y sp pc s.p h).v = s.v := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:177-178"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- A 6502 processor state built from arbitrary A, X, Y, stack pointer, PC and halted values but with the status byte of a state s has the same zero (Z) flag as s. -/
theorem mk_p_z (a x y sp : UInt8) (pc : UInt16) (h : Bool) (s : State) :
    (State.mk a x y sp pc s.p h).z = s.z := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:47-47"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the carry flag (C) in the 6502 processor state leaves the accumulator A unchanged. -/
theorem setC_a (s : State) (b : Bool) : (s.setC b).a = s.a := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:52-52"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the carry flag (C) in the 6502 processor state leaves the halted flag unchanged. -/
theorem setC_halted (s : State) (b : Bool) : (s.setC b).halted = s.halted := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:51-51"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the carry flag (C) in the 6502 processor state leaves the program counter unchanged. -/
theorem setC_pc (s : State) (b : Bool) : (s.setC b).pc = s.pc := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:50-50"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the carry flag (C) in the 6502 processor state leaves the stack pointer unchanged. -/
theorem setC_sp (s : State) (b : Bool) : (s.setC b).sp = s.sp := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:48-48"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the carry flag (C) in the 6502 processor state leaves the X register unchanged. -/
theorem setC_x (s : State) (b : Bool) : (s.setC b).x = s.x := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:49-49"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the carry flag (C) in the 6502 processor state leaves the Y register unchanged. -/
theorem setC_y (s : State) (b : Bool) : (s.setC b).y = s.y := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:101-101"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the decimal flag (D) in the 6502 processor state leaves the accumulator A unchanged. -/
theorem setD_a (s : State) (b : Bool) : (s.setD b).a = s.a := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:106-106"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the decimal flag (D) in the 6502 processor state leaves the halted flag unchanged. -/
theorem setD_halted (s : State) (b : Bool) : (s.setD b).halted = s.halted := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:105-105"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the decimal flag (D) in the 6502 processor state leaves the program counter unchanged. -/
theorem setD_pc (s : State) (b : Bool) : (s.setD b).pc = s.pc := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:104-104"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the decimal flag (D) in the 6502 processor state leaves the stack pointer unchanged. -/
theorem setD_sp (s : State) (b : Bool) : (s.setD b).sp = s.sp := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:102-102"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the decimal flag (D) in the 6502 processor state leaves the X register unchanged. -/
theorem setD_x (s : State) (b : Bool) : (s.setD b).x = s.x := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:103-103"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the decimal flag (D) in the 6502 processor state leaves the Y register unchanged. -/
theorem setD_y (s : State) (b : Bool) : (s.setD b).y = s.y := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:83-83"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the interrupt-disable flag (I) in the 6502 processor state leaves the accumulator A unchanged. -/
theorem setI_a (s : State) (b : Bool) : (s.setI b).a = s.a := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:88-88"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the interrupt-disable flag (I) in the 6502 processor state leaves the halted flag unchanged. -/
theorem setI_halted (s : State) (b : Bool) : (s.setI b).halted = s.halted := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:87-87"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the interrupt-disable flag (I) in the 6502 processor state leaves the program counter unchanged. -/
theorem setI_pc (s : State) (b : Bool) : (s.setI b).pc = s.pc := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:86-86"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the interrupt-disable flag (I) in the 6502 processor state leaves the stack pointer unchanged. -/
theorem setI_sp (s : State) (b : Bool) : (s.setI b).sp = s.sp := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:84-84"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the interrupt-disable flag (I) in the 6502 processor state leaves the X register unchanged. -/
theorem setI_x (s : State) (b : Bool) : (s.setI b).x = s.x := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:85-85"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the interrupt-disable flag (I) in the 6502 processor state leaves the Y register unchanged. -/
theorem setI_y (s : State) (b : Bool) : (s.setI b).y = s.y := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:137-137"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the negative flag (N) in the 6502 processor state leaves the accumulator A unchanged. -/
theorem setN_a (s : State) (b : Bool) : (s.setN b).a = s.a := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:142-142"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the negative flag (N) in the 6502 processor state leaves the halted flag unchanged. -/
theorem setN_halted (s : State) (b : Bool) : (s.setN b).halted = s.halted := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:141-141"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the negative flag (N) in the 6502 processor state leaves the program counter unchanged. -/
theorem setN_pc (s : State) (b : Bool) : (s.setN b).pc = s.pc := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:140-140"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the negative flag (N) in the 6502 processor state leaves the stack pointer unchanged. -/
theorem setN_sp (s : State) (b : Bool) : (s.setN b).sp = s.sp := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:138-138"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the negative flag (N) in the 6502 processor state leaves the X register unchanged. -/
theorem setN_x (s : State) (b : Bool) : (s.setN b).x = s.x := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:139-139"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the negative flag (N) in the 6502 processor state leaves the Y register unchanged. -/
theorem setN_y (s : State) (b : Bool) : (s.setN b).y = s.y := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:119-119"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the overflow flag (V) in the 6502 processor state leaves the accumulator A unchanged. -/
theorem setV_a (s : State) (b : Bool) : (s.setV b).a = s.a := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:124-124"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the overflow flag (V) in the 6502 processor state leaves the halted flag unchanged. -/
theorem setV_halted (s : State) (b : Bool) : (s.setV b).halted = s.halted := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:123-123"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the overflow flag (V) in the 6502 processor state leaves the program counter unchanged. -/
theorem setV_pc (s : State) (b : Bool) : (s.setV b).pc = s.pc := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:122-122"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the overflow flag (V) in the 6502 processor state leaves the stack pointer unchanged. -/
theorem setV_sp (s : State) (b : Bool) : (s.setV b).sp = s.sp := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:120-120"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the overflow flag (V) in the 6502 processor state leaves the X register unchanged. -/
theorem setV_x (s : State) (b : Bool) : (s.setV b).x = s.x := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:121-121"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the overflow flag (V) in the 6502 processor state leaves the Y register unchanged. -/
theorem setV_y (s : State) (b : Bool) : (s.setV b).y = s.y := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:155-155"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Updating the zero and negative flags from a result byte in the 6502 processor state leaves the accumulator A unchanged. -/
theorem setZN_a (s : State) (r : UInt8) : (s.setZN r).a = s.a := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:160-160"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Updating the zero and negative flags from a result byte in the 6502 processor state leaves the halted flag unchanged. -/
theorem setZN_halted (s : State) (r : UInt8) : (s.setZN r).halted = s.halted := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:159-159"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Updating the zero and negative flags from a result byte in the 6502 processor state leaves the program counter unchanged. -/
theorem setZN_pc (s : State) (r : UInt8) : (s.setZN r).pc = s.pc := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:158-158"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Updating the zero and negative flags from a result byte in the 6502 processor state leaves the stack pointer unchanged. -/
theorem setZN_sp (s : State) (r : UInt8) : (s.setZN r).sp = s.sp := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:156-156"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Updating the zero and negative flags from a result byte in the 6502 processor state leaves the X register unchanged. -/
theorem setZN_x (s : State) (r : UInt8) : (s.setZN r).x = s.x := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:157-157"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Updating the zero and negative flags from a result byte in the 6502 processor state leaves the Y register unchanged. -/
theorem setZN_y (s : State) (r : UInt8) : (s.setZN r).y = s.y := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:65-65"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the zero flag (Z) in the 6502 processor state leaves the accumulator A unchanged. -/
theorem setZ_a (s : State) (b : Bool) : (s.setZ b).a = s.a := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:70-70"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the zero flag (Z) in the 6502 processor state leaves the halted flag unchanged. -/
theorem setZ_halted (s : State) (b : Bool) : (s.setZ b).halted = s.halted := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:69-69"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the zero flag (Z) in the 6502 processor state leaves the program counter unchanged. -/
theorem setZ_pc (s : State) (b : Bool) : (s.setZ b).pc = s.pc := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:68-68"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the zero flag (Z) in the 6502 processor state leaves the stack pointer unchanged. -/
theorem setZ_sp (s : State) (b : Bool) : (s.setZ b).sp = s.sp := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:66-66"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the zero flag (Z) in the 6502 processor state leaves the X register unchanged. -/
theorem setZ_x (s : State) (b : Bool) : (s.setZ b).x = s.x := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:67-67"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
namespace FlagLemmas
/-- Setting or clearing the zero flag (Z) in the 6502 processor state leaves the Y register unchanged. -/
theorem setZ_y (s : State) (b : Bool) : (s.setZ b).y = s.y := sorry
end FlagLemmas
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:273-277"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- For example, the two-instruction program LDA #5; STA $10 placed at $8000 runs from $8000 to $8004 on a CPU that is not halted, leaves 5 at memory address $10, and takes exactly 5 cycles. -/
theorem ex_lda_sta_cycles :
    CTriple (fun s m => s.halted = false ∧ codeAt m 0x8000 exCode) 0x8000 0x8004
      (fun _ m => m.read 0x10 = 5) 5 := sorry
end Hoare
end Nes
end

-- statement from "PROOF/NesProofs/Hoare/Tactics.lean:267-271"
section
namespace Nes
namespace Hoare
open Nes Nes.Cpu Nes.Cpu.Proofs
/-- For example, the two-instruction program LDA #5; STA $10 placed at $8000 runs from $8000 to $8004 on a CPU that is not halted and leaves 5 at memory address $10. -/
theorem ex_lda_sta_run :
    Triple (fun s m => s.halted = false ∧ codeAt m 0x8000 exCode) 0x8000 0x8004
      (fun _ m => m.read 0x10 = 5) := sorry
end Hoare
end Nes
end
