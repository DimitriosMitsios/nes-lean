import Challenge.Definitions.CODE.Nes.Apu.Dmc
import Challenge.Definitions.CODE.Nes.Apu.FrameCounter
import Challenge.Definitions.CODE.Nes.Apu.Mixer
import Challenge.Definitions.CODE.Nes.Apu.Units
import Challenge.Definitions.CODE.Nes.Bus.Dma
import Challenge.Definitions.CODE.Nes.Bus.Map
import Challenge.Definitions.CODE.Nes.Bus.OpenBus
import Challenge.Definitions.CODE.Nes.Cart.Ines
import Challenge.Definitions.CODE.Nes.Cart.Mappers.AxROM
import Challenge.Definitions.CODE.Nes.Cart.Mappers.MMC1
import Challenge.Definitions.CODE.Nes.Cart.Mappers.MMC3
import Challenge.Definitions.CODE.Nes.Cart.Mappers.NROM
import Challenge.Definitions.CODE.Nes.Cart.Mappers.UxROM
import Challenge.Definitions.CODE.Nes.Cpu.Core
import Challenge.Definitions.CODE.Nes.Input.Controller
import Challenge.Definitions.CODE.Nes.Ppu.Registers
import Challenge.Definitions.CODE.Nes.Ppu.Step
import Challenge.Definitions.CODE.Nes.Ppu.Timing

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
