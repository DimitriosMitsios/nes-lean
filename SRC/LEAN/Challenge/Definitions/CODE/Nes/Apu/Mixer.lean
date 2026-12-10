-- copied from "CODE/Nes/Apu/Mixer.lean:36-37"
section
namespace Nes
namespace Apu
/-- `a / b` in `Rat` for naturals (the shape every spec quantity is put in). -/
def frac (a b : Nat) : Rat := (a : Rat) / (b : Rat)
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Mixer.lean:41-42"
section
namespace Nes
namespace Apu
/-- Pulse group output for `p = p1 + p2` (NESdev formula, closed form). -/
def pulseOut (p : Nat) : Rat := frac (9588 * p) (812800 + 10000 * p)
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Mixer.lean:44-45"
section
namespace Nes
namespace Apu
/-- `D = 8227 · 12241 · 22638`, common denominator of the tnd weights. -/
def tndDen : Nat := 8227 * 12241 * 22638
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Mixer.lean:47-48"
section
namespace Nes
namespace Apu
/-- `N` with `t/8227 + n/12241 + d/22638 = N / tndDen`. -/
def tndNum (t n d : Nat) : Nat := 12241 * 22638 * t + 8227 * 22638 * n + 8227 * 12241 * d
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Mixer.lean:50-51"
section
namespace Nes
namespace Apu
/-- Triangle/noise/DMC group output (NESdev formula, closed form). -/
def tndOut (t n d : Nat) : Rat := frac (15979 * tndNum t n d) (100 * tndDen + 10000 * tndNum t n d)
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Mixer.lean:53-54"
section
namespace Nes
namespace Apu
/-- Mixer output in `[0, 1]` (T-APU-2). -/
def mix (p1 p2 t n d : Nat) : Rat := pulseOut (p1 + p2) + tndOut t n d
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Mixer.lean:61-65"
section
namespace Nes
namespace Apu
/-- `round(65535 · pulseOut i)`, `i ∈ [0,30]`. -/
def pulseLevels : List Nat := [
    0, 764, 1509, 2237, 2947, 3641, 4320, 4982, 5630, 6264, 6884, 7490,
    8083, 8664, 9233, 9789, 10335, 10869, 11392, 11905, 12408, 12901, 13385, 13859,
    14324, 14781, 15228, 15668, 16100, 16524, 16940]
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Mixer.lean:67-85"
section
namespace Nes
namespace Apu
/-- `round(65535 · tndApprox k)`, `k ∈ [0,202]`. -/
def tndLevels : List Nat := [
    0, 439, 875, 1307, 1735, 2160, 2582, 3000, 3415, 3826, 4235, 4640,
    5042, 5441, 5836, 6229, 6619, 7005, 7389, 7770, 8148, 8523, 8895, 9264,
    9631, 9995, 10356, 10715, 11070, 11424, 11774, 12123, 12468, 12811, 13152, 13490,
    13826, 14159, 14490, 14819, 15145, 15469, 15791, 16110, 16428, 16743, 17056, 17366,
    17675, 17981, 18286, 18588, 18888, 19187, 19483, 19777, 20070, 20360, 20648, 20935,
    21220, 21502, 21783, 22062, 22340, 22615, 22889, 23161, 23431, 23699, 23966, 24231,
    24494, 24756, 25016, 25274, 25531, 25786, 26040, 26292, 26542, 26791, 27039, 27285,
    27529, 27772, 28013, 28253, 28492, 28729, 28964, 29198, 29431, 29663, 29893, 30122,
    30349, 30575, 30800, 31023, 31245, 31466, 31685, 31904, 32121, 32336, 32551, 32764,
    32976, 33187, 33397, 33605, 33813, 34019, 34224, 34428, 34630, 34832, 35032, 35232,
    35430, 35627, 35823, 36018, 36212, 36405, 36597, 36788, 36978, 37166, 37354, 37541,
    37727, 37912, 38095, 38278, 38460, 38641, 38821, 39000, 39178, 39355, 39531, 39707,
    39881, 40055, 40227, 40399, 40570, 40740, 40909, 41077, 41245, 41411, 41577, 41742,
    41906, 42069, 42232, 42394, 42554, 42714, 42874, 43032, 43190, 43347, 43503, 43658,
    43813, 43967, 44120, 44272, 44424, 44575, 44725, 44875, 45024, 45172, 45319, 45466,
    45612, 45757, 45902, 46046, 46189, 46331, 46473, 46615, 46755, 46895, 47035, 47173,
    47311, 47449, 47585, 47722, 47857, 47992, 48126, 48260, 48393, 48526, 48658]
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Mixer.lean:87-88"
section
namespace Nes
namespace Apu
/-- Pulse lookup table (31 × `UInt16`). -/
def pulseTable : Array UInt16 := (pulseLevels.map Nat.toUInt16).toArray
end Apu
end Nes
end

-- copied from "CODE/Nes/Apu/Mixer.lean:90-91"
section
namespace Nes
namespace Apu
/-- Tnd lookup table (203 × `UInt16`). -/
def tndTable : Array UInt16 := (tndLevels.map Nat.toUInt16).toArray
end Apu
end Nes
end
