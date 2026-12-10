import Challenge.Definitions.CODE_Nes_Apu_Dmc
import Challenge.Definitions.CODE_Nes_Apu_FrameCounter
import Challenge.Definitions.CODE_Nes_Apu_Mixer
import Challenge.Definitions.CODE_Nes_Apu_Units
import Challenge.Definitions.CODE_Nes_Bus_Dma
import Challenge.Definitions.CODE_Nes_Bus_Map
import Challenge.Definitions.CODE_Nes_Bus_OpenBus
import Challenge.Definitions.CODE_Nes_Cart_Ines
import Challenge.Definitions.CODE_Nes_Cart_Mappers_AxROM
import Challenge.Definitions.CODE_Nes_Cart_Mappers_MMC1
import Challenge.Definitions.CODE_Nes_Cart_Mappers_MMC3
import Challenge.Definitions.CODE_Nes_Cart_Mappers_NROM
import Challenge.Definitions.CODE_Nes_Cart_Mappers_UxROM
import Challenge.Definitions.CODE_Nes_Cpu_Core
import Challenge.Definitions.CODE_Nes_Input_Controller
import Challenge.Definitions.CODE_Nes_Ppu_Registers
import Challenge.Definitions.CODE_Nes_Ppu_Step
import Challenge.Definitions.CODE_Nes_Ppu_Timing

-- copied from "SPEC/NesSpec/Model/System/Dma.lean:7-11"
section
namespace Nes
namespace System
namespace Proofs
open Nes.System Nes.Ppu Nes.Bus
/-- The part of the machine a DMA cycle changes: the DMA unit, OAM and `OAMADDR`. -/
structure DmaView where
  dma : OamDma
  oam : ByteArray
  oamAddr : UInt8
end Proofs
end System
end Nes
end

-- copied from "SPEC/NesSpec/Model/System/Dma.lean:16-22"
section
namespace Nes
namespace System
namespace Proofs
open Nes.System Nes.Ppu Nes.Bus
/-- One DMA cycle on the view; `src a` is the byte the CPU bus returns for `a`. -/
def DmaView.step (src : UInt16 → UInt8) (x : DmaView) : DmaView :=
  match x.dma.op with
  | .idle => { x with dma := x.dma.complete 0 }
  | .read a => { x with dma := x.dma.complete (src a) }
  | .write v =>
    { dma := x.dma.complete v, oam := x.oam.set! x.oamAddr.toNat v, oamAddr := x.oamAddr + 1 }
end Proofs
end System
end Nes
end

-- copied from "SPEC/NesSpec/Model/System/Dma.lean:27-30"
section
namespace Nes
namespace System
namespace Proofs
open Nes.System Nes.Ppu Nes.Bus
/-- `k` DMA cycles. -/
def DmaView.run (src : UInt16 → UInt8) : Nat → DmaView → DmaView
  | 0, x => x
  | k + 1, x => DmaView.run src k (x.step src)
end Proofs
end System
end Nes
end

-- copied from "SPEC/NesSpec/Model/System/Dma.lean:35-38"
section
namespace Nes
namespace System
namespace Proofs
open Nes.System Nes.Ppu Nes.Bus
/-- OAM after writing `f 0, …, f (k-1)` through `$2004` from `OAMADDR = a`. -/
def oamFill (oam : ByteArray) (a : UInt8) (f : Nat → UInt8) : Nat → ByteArray
  | 0 => oam
  | k + 1 => (oamFill oam a f k).set! (a + k.toUInt8).toNat (f k)
end Proofs
end System
end Nes
end
