-- copied from "CODE/Nes/Bus/OpenBus.lean:29-31"
section
namespace Nes
namespace Bus
/-- Combine a partially driven read: `mask` bits from `value`, the others from `bus`. -/
@[inline] def mergeOpen (mask value bus : UInt8) : UInt8 :=
  (value &&& mask) ||| (bus &&& ~~~mask)
end Bus
end Nes
end
