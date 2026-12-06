/-
章「Onsager 閉形式への接続」の、巻き付きに平行な整数座標（`def_winding_parallel_coordinate`）と、
一周期の平面並進ベクトルの平行座標の値。住処は ℤ だけであり、ℝ / ℂ は現れない。
-/
import Ising2DLambda.KacWard.PeriodicPlaneLiftTransverseBounded
import Mathlib.Tactic

namespace Ising2DLambda.KacWard

/-- `def_winding_parallel_coordinate`。巻き付きベクトルに平行な整数座標。 -/
def windingParallelCoordinate (wv wh : ℤ) : (ℤ × ℤ) →+ ℤ where
  toFun p := wv * p.1 + wh * p.2
  map_zero' := by simp
  map_add' := by
    intro p p'
    dsimp
    ring

/-- 一周期の平面並進ベクトルの平行座標。 -/
lemma windingParallelCoordinate_windingShift
    (L : ℕ) (wv wh : ℤ) :
    windingParallelCoordinate wv wh (windingShift L wv wh) =
      (L : ℤ) * (wv ^ 2 + wh ^ 2) := by
  simp [windingParallelCoordinate, windingShift]
  ring

end Ising2DLambda.KacWard
