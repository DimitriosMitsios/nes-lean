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
/-- Any PPU state agrees with itself on all the fields that the sprite fetch reads or writes
    (the relation used for sprite fetching is reflexive). -/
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
/-- For any byte a, masking it with 0x20 twice gives the same result as masking it once. -/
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
/-- The sprite height (8 or 16 pixels) computed from a PPU state does not depend on the PPU
    status register: changing the status register leaves it unchanged. -/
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
/-- For 64-bit unsigned integers, a bitwise AND with k applied to a conditional value equals the
    conditional of the two ANDed branches. -/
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
/-- For 8-bit unsigned integers, a bitwise AND with k applied to a conditional value equals the
    conditional of the two ANDed branches. -/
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
/-- For 64-bit unsigned integers, testing whether a conditional value differs from k equals the
    conditional of the two branch tests. -/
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
/-- For 64-bit unsigned integers, a right shift by k applied to a conditional value equals the
    conditional of the two shifted branches. -/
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
/-- For 64-bit unsigned integers, converting a conditional value to a natural number equals the
    conditional of the two converted branches. -/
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
/-- Truncating a conditional 64-bit unsigned value to a byte equals the conditional of the two
    truncated branches. -/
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
/-- The low-plane pattern address the PPU model computes for sprite slot i equals the same
    address formula evaluated directly on the control register, the current scanline and the
    slot's Y, tile and attribute bytes in secondary sprite memory. -/
theorem patAddr_eq (s : State) (i : Nat) :
    patAddr s i = sprAddr s.ctrl s.scanline (getByte s.secOam (4 * i)) (getByte s.secOam (4 * i + 1))
      (getByte s.secOam (4 * i + 2)) := sorry
end StaticSpr
end Proofs
end Ppu
end Nes
end
