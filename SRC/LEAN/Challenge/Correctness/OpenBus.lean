import Challenge.Definitions.CODE.Nes.Bus.OpenBus

-- statement from "CODE/Nes/Bus/OpenBus.lean:33-37"
section
namespace Nes
namespace Bus
/-- When a read drives all 8 data bits (mask $FF), the merged result is just the driven value,
    with no open-bus bits. -/
theorem mergeOpen_full (value bus : UInt8) : mergeOpen 0xFF value bus = value := sorry
end Bus
end Nes
end

-- statement from "CODE/Nes/Bus/OpenBus.lean:39-40"
section
namespace Nes
namespace Bus
/-- When a read drives no data bits (mask 0), the merged result is just the open-bus value left
    on the bus. -/
theorem mergeOpen_none (value bus : UInt8) : mergeOpen 0 value bus = bus := sorry
end Bus
end Nes
end
