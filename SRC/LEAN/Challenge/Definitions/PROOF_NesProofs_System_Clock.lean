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

-- copied from "PROOF/NesProofs/System/Clock.lean:73-80"
section
namespace Nes
namespace System
namespace Proofs
open Nes.System Nes.Ppu Nes.Bus
/-- Fields that the rendering half of a PPU dot leaves alone. -/
structure Keeps (s t : State) : Prop where
  dot : t.dot = s.dot
  scanline : t.scanline = s.scanline
  frameOdd : t.frameOdd = s.frameOdd
  oam : t.oam = s.oam
  oamAddr : t.oamAddr = s.oamAddr
  mask : t.mask = s.mask
end Proofs
end System
end Nes
end
