/- 退避: 本文から消えた主張「周期並進は平行座標を正の定数だけ増やす」の形式化で、どの主定理の具体版の依存にも入らないので退避した（元は Ising2DLambda/KacWard/PeriodicPlaneLiftParallelIncrease.lean の定理二つ。定義はそのファイルに残る）。ビルドの対象ではない。 -/
import Ising2DLambda.KacWard.PeriodicPlaneLiftParallelIncrease
import Mathlib.Tactic

namespace Ising2DLambda.KacWard

/-- `claim_periodic_plane_lift_parallel_period_increase` の座標等式。 -/
theorem periodicPlaneLift_parallelCoordinate_add_period
    (m L : ℕ) (hm : 0 < m) (base : ℤ → ℤ × ℤ) (wv wh k : ℤ) :
    windingParallelCoordinate wv wh (periodicPlaneLift m base L wv wh (k + m)) =
      windingParallelCoordinate wv wh (periodicPlaneLift m base L wv wh k) +
        (L : ℤ) * (wv ^ 2 + wh ^ 2) := by
  have hm0 : (m : ℤ) ≠ 0 := by omega
  have hquot : (k + (m : ℤ)) / (m : ℤ) = k / (m : ℤ) + 1 := by
    calc
      (k + (m : ℤ)) / (m : ℤ) = k / (m : ℤ) + (m : ℤ) / (m : ℤ) :=
        Int.add_ediv_of_dvd_right dvd_rfl
      _ = k / (m : ℤ) + 1 := by rw [Int.ediv_self hm0]
  have hrem : (k + (m : ℤ)) % (m : ℤ) = k % (m : ℤ) := by
    exact Int.add_emod_right k (m : ℤ)
  rw [show (k + m : ℤ) = k + (m : ℤ) by rfl]
  simp only [periodicPlaneLift, hquot, hrem]
  rw [add_smul, one_smul, ← add_assoc, map_add,
    windingParallelCoordinate_windingShift]

/-- 非零巻き付きと正の格子幅の下で、一周期の平行座標の増分は正である。 -/
theorem windingParallelCoordinate_windingShift_pos
    (L : ℕ) (hL : 0 < L) (wv wh : ℤ) (hwind : wv ≠ 0 ∨ wh ≠ 0) :
    1 ≤ (L : ℤ) * (wv ^ 2 + wh ^ 2) := by
  have hwvSq : 0 ≤ wv ^ 2 := sq_nonneg wv
  have hwhSq : 0 ≤ wh ^ 2 := sq_nonneg wh
  have hsum : 1 ≤ wv ^ 2 + wh ^ 2 := by
    rcases hwind with hwv | hwh
    · have hwvPos : 0 < wv ^ 2 := sq_pos_of_ne_zero hwv
      have : 1 ≤ wv ^ 2 := by omega
      omega
    · have hwhPos : 0 < wh ^ 2 := sq_pos_of_ne_zero hwh
      have : 1 ≤ wh ^ 2 := by omega
      omega
  have hLz : 1 ≤ (L : ℤ) := by omega
  nlinarith

end Ising2DLambda.KacWard
