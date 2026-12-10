import Challenge.Definitions.CODE.Nes.Bus.OpenBus

-- statement from "CODE/Nes/Bus/OpenBus.lean:33-37"
section
namespace Nes
namespace Bus
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem mergeOpen_full (value bus : UInt8) : mergeOpen 0xFF value bus = value := sorry
end Bus
end Nes
end

-- statement from "CODE/Nes/Bus/OpenBus.lean:39-40"
section
namespace Nes
namespace Bus
/-- TODO: say in plain English what this theorem guarantees (the certificate shows it). -/
theorem mergeOpen_none (value bus : UInt8) : mergeOpen 0 value bus = bus := sorry
end Bus
end Nes
end
