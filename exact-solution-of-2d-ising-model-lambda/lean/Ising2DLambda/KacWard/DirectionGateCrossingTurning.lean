import Ising2DLambda.KacWard.TotalTurning
import Mathlib.Tactic

namespace Ising2DLambda.KacWard

/-- 方向番号の標準整数代表。対角ゲージの指数に用いる。 -/
def directionStandardRepresentative (d : ZMod 4) : ℤ := d.val

/-- `def_direction_axis`。偶数方向は水平、奇数方向は垂直。 -/
def directionAxis (d : ZMod 4) : ZMod 2 := (d.val : ZMod 2)

end Ising2DLambda.KacWard
