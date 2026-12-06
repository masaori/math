import Mathlib.Data.ZMod.Basic

namespace Ising2DLambda.KacWard

/-- `def_direction_unit_vector`: the row and column increments for each direction. -/
def directionUnitVector (d : ZMod 4) : ℤ × ℤ :=
  if d = 0 then (0, 1) else if d = 1 then (1, 0)
  else if d = 2 then (0, -1) else (-1, 0)

end Ising2DLambda.KacWard
