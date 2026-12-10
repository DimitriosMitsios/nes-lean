-- copied from "CODE/Nes/Apu/Dmc.lean:58-90"
section
namespace Nes
namespace Apu
/-- DMC channel state. -/
structure Dmc where
  /-- `$4010` bit 7. -/
  irqEnable : Bool := false
  /-- `$4010` bit 6. -/
  loop : Bool := false
  /-- Timer period in CPU cycles (from the `$4010` rate index). -/
  period : UInt16 := 428
  /-- Timer counter (CPU cycles until the next output clock). -/
  timer : UInt16 := 427
  /-- 7-bit output level. -/
  level : UInt8 := 0
  /-- `$4012` raw value. -/
  addrReg : UInt8 := 0
  /-- `$4013` raw value. -/
  lenReg : UInt8 := 0
  /-- Memory reader: current address. -/
  curAddr : UInt16 := 0xC000
  /-- Memory reader: bytes remaining (`0` = sample finished / channel disabled). -/
  bytesRemaining : UInt16 := 0
  /-- Sample buffer. -/
  buffer : UInt8 := 0
  /-- Sample buffer empty flag. -/
  bufferEmpty : Bool := true
  /-- Output unit shift register. -/
  shift : UInt8 := 0
  /-- Output unit bits-remaining counter. -/
  bitsRemaining : UInt8 := 8
  /-- Output unit silence flag. -/
  silence : Bool := true
  /-- DMC interrupt flag. -/
  irqFlag : Bool := false
  deriving Repr, DecidableEq, Inhabited
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Dmc.lean:94-100"
section
namespace Nes
namespace Apu
namespace Dmc
/-- NTSC rate table (CPU cycles), NESdev "APU DMC". -/
@[inline] def ratePeriod (i : UInt8) : UInt16 :=
  match i &&& 0x0F with
  | 0 => 428 | 1 => 380 | 2 => 340 | 3 => 320
  | 4 => 286 | 5 => 254 | 6 => 226 | 7 => 214
  | 8 => 190 | 9 => 160 | 10 => 142 | 11 => 128
  | 12 => 106 | 13 => 84 | 14 => 72 | _ => 54
end Dmc
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Dmc.lean:102-103"
section
namespace Nes
namespace Apu
namespace Dmc
/-- Sample start address `$C000 + A·64`. -/
@[inline] def startAddr (d : Dmc) : UInt16 := 0xC000 + d.addrReg.toUInt16 * 64
end Dmc
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Dmc.lean:105-106"
section
namespace Nes
namespace Apu
namespace Dmc
/-- Sample length `L·16 + 1`. -/
@[inline] def startLen (d : Dmc) : UInt16 := d.lenReg.toUInt16 * 16 + 1
end Dmc
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Dmc.lean:108-117"
section
namespace Nes
namespace Apu
namespace Dmc
/-- Register write; `reg` is the address low bits (`0..3` ↔ `$4010..$4013`). -/
@[inline] def write (d : Dmc) (reg : UInt8) (v : UInt8) : Dmc :=
  match reg &&& 3 with
  | 0 =>
    let ie := v &&& 0x80 != 0
    { d with irqEnable := ie, loop := v &&& 0x40 != 0, period := ratePeriod v,
             irqFlag := d.irqFlag && ie }
  | 1 => { d with level := v &&& 0x7F }
  | 2 => { d with addrReg := v }
  | _ => { d with lenReg := v }
end Dmc
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Dmc.lean:119-124"
section
namespace Nes
namespace Apu
namespace Dmc
/-- `$4015` write, DMC bit. Clears the DMC IRQ flag. -/
@[inline] def setEnabled (d : Dmc) (e : Bool) : Dmc :=
  if !e then { d with bytesRemaining := 0, irqFlag := false }
  else if d.bytesRemaining == 0 then
    { d with curAddr := d.startAddr, bytesRemaining := d.startLen, irqFlag := false }
  else { d with irqFlag := false }
end Dmc
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Dmc.lean:132-133"
section
namespace Nes
namespace Apu
namespace Dmc
/-- Channel output, `0..127`. -/
@[inline] def output (d : Dmc) : UInt8 := d.level &&& 0x7F
end Dmc
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Dmc.lean:135-139"
section
namespace Nes
namespace Apu
namespace Dmc
/-- Next level after one output clock (`±2`, clamped by skipping). -/
@[inline] def stepLevel (silence : Bool) (shift level : UInt8) : UInt8 :=
  if silence then level
  else if shift &&& 1 != 0 then (if level ≤ 125 then level + 2 else level)
  else (if level ≥ 2 then level - 2 else level)
end Dmc
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Dmc.lean:141-151"
section
namespace Nes
namespace Apu
namespace Dmc
/-- One output-unit clock (timer expiry), straight-line. -/
@[inline] def clockOutput (d : Dmc) : Dmc :=
  let bits := d.bitsRemaining - 1
  let fin := bits == 0
  { d with
    timer := d.period - 1
    level := stepLevel d.silence d.shift d.level
    shift := if fin then d.buffer else d.shift >>> 1
    bitsRemaining := if fin then 8 else bits
    silence := if fin then d.bufferEmpty else d.silence
    bufferEmpty := fin || d.bufferEmpty }
end Dmc
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Dmc.lean:153-155"
section
namespace Nes
namespace Apu
namespace Dmc
/-- One CPU cycle. -/
@[inline] def tick (d : Dmc) : Dmc :=
  if d.timer != 0 then { d with timer := d.timer - 1 } else clockOutput d
end Dmc
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Dmc.lean:163-164"
section
namespace Nes
namespace Apu
namespace Dmc
/-- Address after a fetch at `a`: `$FFFF` wraps to `$8000`. -/
@[inline] def nextAddr (a : UInt16) : UInt16 := if a == 0xFFFF then 0x8000 else a + 1
end Dmc
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Dmc.lean:166-178"
section
namespace Nes
namespace Apu
namespace Dmc
/-- Deliver the fetched byte `b`. -/
@[inline] def dmaComplete (d : Dmc) (b : UInt8) : Dmc :=
  if d.bytesRemaining == 0 then { d with buffer := b, bufferEmpty := false }
  else
    let r := d.bytesRemaining - 1
    let fin := r == 0
    let rst := fin && d.loop
    { d with
      buffer := b
      bufferEmpty := false
      curAddr := if rst then d.startAddr else nextAddr d.curAddr
      bytesRemaining := if rst then d.startLen else r
      irqFlag := d.irqFlag || (fin && !d.loop && d.irqEnable) }
end Dmc
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Dmc.lean:180-187"
section
namespace Nes
namespace Apu
namespace Dmc
/-- CPU cycles stolen by one DMC DMA fetch (NESdev "DMA", DMC DMA). `getCycle`: the request
cycle is an APU get cycle; `cpuWriting`: the CPU is writing on that cycle (the halt slips one
cycle, flipping parity; for consecutive writes pass the parity of the last write);
`oamActive`: OAM DMA is running. Halt on get → 3 (halt, dummy, get); halt on put → 4 (halt,
dummy, alignment, get); during OAM DMA → 2 (get + OAM realignment). -/
@[inline] def dmaStall (getCycle cpuWriting oamActive : Bool) : UInt8 :=
  if oamActive then 2
  else if (getCycle != cpuWriting) then 3 else 4
end Dmc
end Apu
end Nes
end
