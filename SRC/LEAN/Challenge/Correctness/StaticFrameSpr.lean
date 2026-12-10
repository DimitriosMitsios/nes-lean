import Challenge.Definitions.CODE.Nes.Ppu.Registers
import Challenge.Definitions.CODE.Nes.Ppu.Sprites
import Challenge.Definitions.CODE.Nes.Ppu.Step
import Challenge.Definitions.CODE.Nes.Ppu.Timing
import Challenge.Definitions.PROOF.NesProofs.Ppu.Shifter
import Challenge.Definitions.PROOF.NesProofs.Ppu.StaticFrameSpr
import Challenge.Definitions.SPEC.NesSpec.Model.Ppu.Sprites

-- statement from "PROOF/NesProofs/Ppu/StaticFrameSpr.lean:436-436"
section
namespace Nes
namespace Ppu
namespace Proofs
namespace StaticSpr
open Nes.Ppu Nes.Ppu.Sprites Nes.Ppu.Proofs Nes.Ppu.Proofs.SpriteEval
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem SprEq.refl (s : State) : SprEq s s := sorry
end StaticSpr
end Proofs
end Ppu
end Nes
end

-- statement from "PROOF/NesProofs/Ppu/StaticFrameSpr.lean:67-67"
section
namespace Nes
namespace Ppu
namespace Proofs
namespace StaticSpr
open Nes.Ppu Nes.Ppu.Sprites Nes.Ppu.Proofs Nes.Ppu.Proofs.SpriteEval
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem and20_and20 : ∀ a : UInt8, a &&& 0x20 &&& 0x20 = a &&& 0x20 := sorry
end StaticSpr
end Proofs
end Ppu
end Nes
end

-- statement from "PROOF/NesProofs/Ppu/StaticFrameSpr.lean:99-99"
section
namespace Nes
namespace Ppu
namespace Proofs
namespace StaticSpr
open Nes.Ppu Nes.Ppu.Sprites Nes.Ppu.Proofs Nes.Ppu.Proofs.SpriteEval
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem height_st (a : State) (st : UInt8) : height { a with status := st } = height a := sorry
end StaticSpr
end Proofs
end Ppu
end Nes
end

-- statement from "PROOF/NesProofs/Ppu/StaticFrameSpr.lean:58-59"
section
namespace Nes
namespace Ppu
namespace Proofs
namespace StaticSpr
open Nes.Ppu Nes.Ppu.Sprites Nes.Ppu.Proofs Nes.Ppu.Proofs.SpriteEval
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem ite_and64 (c : Prop) [Decidable c] (x y k : UInt64) :
    (if c then x else y) &&& k = if c then x &&& k else y &&& k := sorry
end StaticSpr
end Proofs
end Ppu
end Nes
end

-- statement from "PROOF/NesProofs/Ppu/StaticFrameSpr.lean:64-65"
section
namespace Nes
namespace Ppu
namespace Proofs
namespace StaticSpr
open Nes.Ppu Nes.Ppu.Sprites Nes.Ppu.Proofs Nes.Ppu.Proofs.SpriteEval
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem ite_and8 (c : Prop) [Decidable c] (x y k : UInt8) :
    (if c then x else y) &&& k = if c then x &&& k else y &&& k := sorry
end StaticSpr
end Proofs
end Ppu
end Nes
end

-- statement from "PROOF/NesProofs/Ppu/StaticFrameSpr.lean:62-63"
section
namespace Nes
namespace Ppu
namespace Proofs
namespace StaticSpr
open Nes.Ppu Nes.Ppu.Sprites Nes.Ppu.Proofs Nes.Ppu.Proofs.SpriteEval
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem ite_bne64 (c : Prop) [Decidable c] (x y k : UInt64) :
    ((if c then x else y) != k) = if c then x != k else y != k := sorry
end StaticSpr
end Proofs
end Ppu
end Nes
end

-- statement from "PROOF/NesProofs/Ppu/StaticFrameSpr.lean:56-57"
section
namespace Nes
namespace Ppu
namespace Proofs
namespace StaticSpr
open Nes.Ppu Nes.Ppu.Sprites Nes.Ppu.Proofs Nes.Ppu.Proofs.SpriteEval
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem ite_shr (c : Prop) [Decidable c] (x y k : UInt64) :
    (if c then x else y) >>> k = if c then x >>> k else y >>> k := sorry
end StaticSpr
end Proofs
end Ppu
end Nes
end

-- statement from "PROOF/NesProofs/Ppu/StaticFrameSpr.lean:60-61"
section
namespace Nes
namespace Ppu
namespace Proofs
namespace StaticSpr
open Nes.Ppu Nes.Ppu.Sprites Nes.Ppu.Proofs Nes.Ppu.Proofs.SpriteEval
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem ite_toNat64 (c : Prop) [Decidable c] (x y : UInt64) :
    (if c then x else y).toNat = if c then x.toNat else y.toNat := sorry
end StaticSpr
end Proofs
end Ppu
end Nes
end

-- statement from "PROOF/NesProofs/Ppu/StaticFrameSpr.lean:54-55"
section
namespace Nes
namespace Ppu
namespace Proofs
namespace StaticSpr
open Nes.Ppu Nes.Ppu.Sprites Nes.Ppu.Proofs Nes.Ppu.Proofs.SpriteEval
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem ite_toUInt8 (c : Prop) [Decidable c] (x y : UInt64) :
    (if c then x else y).toUInt8 = if c then x.toUInt8 else y.toUInt8 := sorry
end StaticSpr
end Proofs
end Ppu
end Nes
end

-- statement from "PROOF/NesProofs/Ppu/StaticFrameSpr.lean:644-646"
section
namespace Nes
namespace Ppu
namespace Proofs
namespace StaticSpr
open Nes.Ppu Nes.Ppu.Sprites Nes.Ppu.Proofs Nes.Ppu.Proofs.SpriteEval
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem patAddr_eq (s : State) (i : Nat) :
    patAddr s i = sprAddr s.ctrl s.scanline (getByte s.secOam (4 * i)) (getByte s.secOam (4 * i + 1))
      (getByte s.secOam (4 * i + 2)) := sorry
end StaticSpr
end Proofs
end Ppu
end Nes
end
