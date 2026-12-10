-- copied from "CODE/Nes/Cart/Mirroring.lean:10-13"
section
namespace Nes
/-- How the four logical nametables map onto CIRAM. `fourScreen` uses cartridge VRAM. -/
inductive Mirroring where
  | horizontal | vertical | singleLow | singleHigh | fourScreen
  deriving DecidableEq, Repr, Inhabited
end Nes
end
