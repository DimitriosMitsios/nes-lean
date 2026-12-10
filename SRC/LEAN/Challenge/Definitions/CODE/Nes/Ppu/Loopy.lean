import Challenge.Definitions.CODE.Nes.Prelude.Bits

-- copied from "CODE/Nes/Ppu/Loopy.lean:64-65"
section
namespace Nes
namespace Ppu
namespace Loopy
/-- Bits moved by `copyX`: coarse X and the horizontal nametable bit. -/
@[inline] def maskX : UInt16 := 0x041F
end Loopy
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Loopy.lean:66-67"
section
namespace Nes
namespace Ppu
namespace Loopy
/-- Bits moved by `copyY`: coarse Y, fine Y and the vertical nametable bit. -/
@[inline] def maskY : UInt16 := 0x7BE0
end Loopy
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Loopy.lean:97-99"
section
namespace Nes
namespace Ppu
namespace Loopy
/-- Coarse X increment (nesdev): wrap at 31 and flip bit 10. -/
@[inline] def incX (v : UInt16) : UInt16 :=
  if v &&& 0x1F == 31 then (v &&& ~~~0x1F) ^^^ 0x0400 else v + 1
end Loopy
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Loopy.lean:101-109"
section
namespace Nes
namespace Ppu
namespace Loopy
/-- Fine/coarse Y increment (nesdev). -/
@[inline] def incY (v : UInt16) : UInt16 :=
  if v &&& 0x7000 != 0x7000 then v + 0x1000
  else
    let v := v &&& ~~~0x7000
    let y := v &&& 0x03E0
    if y == 0x03A0 then (v &&& ~~~0x03E0) ^^^ 0x0800      -- coarse Y = 29
    else if y == 0x03E0 then v &&& ~~~0x03E0              -- coarse Y = 31
    else v + 0x20
end Loopy
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Loopy.lean:111-112"
section
namespace Nes
namespace Ppu
namespace Loopy
/-- `v ← t` on coarse X and nametable bit 10. -/
@[inline] def copyX (v t : UInt16) : UInt16 := (v &&& ~~~maskX) ||| (t &&& maskX)
end Loopy
end Ppu
end Nes
end

-- copied from "CODE/Nes/Ppu/Loopy.lean:114-115"
section
namespace Nes
namespace Ppu
namespace Loopy
/-- `v ← t` on coarse Y, fine Y and nametable bit 11. -/
@[inline] def copyY (v t : UInt16) : UInt16 := (v &&& ~~~maskY) ||| (t &&& maskY)
end Loopy
end Ppu
end Nes
end
