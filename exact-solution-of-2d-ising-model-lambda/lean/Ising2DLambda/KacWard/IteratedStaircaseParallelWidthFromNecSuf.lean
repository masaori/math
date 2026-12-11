/- 具体版が必要十分版の整数格子上の反復横断階段への特殊化であることの導出。 -/
import Ising2DLambda.KacWard.IteratedStaircaseParallelWidth
import Ising2DLambda.NecSuf.KacWard.IteratedStaircaseParallelWidth

namespace Ising2DLambda.KacWard

/-- `claim_iterated_staircase_parallel_width_bound` を必要十分版から導いたもの。 -/
theorem iteratedTransverseStaircase_parallel_width_bound_from_necSuf
    (wh wv : ℤ) (base : ℤ × ℤ) (hwind : (wh, wv) ≠ (0, 0)) (s : ℕ) :
    min 0 (wh * wv) ≤
        windingParallelCoordinate wv wh (iteratedTransverseStaircase wh wv base s) -
          windingParallelCoordinate wv wh base ∧
      windingParallelCoordinate wv wh (iteratedTransverseStaircase wh wv base s) -
          windingParallelCoordinate wv wh base ≤ max 0 (wh * wv) :=
  by
  have hn : 0 < wh.natAbs + wv.natAbs := by
    by_contra hnot
    have hparts : wh.natAbs = 0 ∧ wv.natAbs = 0 := Nat.add_eq_zero_iff.mp (by omega)
    exact hwind (Prod.ext (Int.natAbs_eq_zero.mp hparts.1) (Int.natAbs_eq_zero.mp hparts.2))
  have hperiod : windingParallelCoordinate wv wh (wh, -wv) = 0 := by
    simp [windingParallelCoordinate]
    ring
  exact NecSuf.KacWard.iteratedStaircase_coordinate_between_necSuf (wh.natAbs + wv.natAbs)
    (windingTransverseStaircase wh wv) (wh, -wv) base (windingParallelCoordinate wv wh)
    (min 0 (wh * wv)) (max 0 (wh * wv)) hn hperiod
    (fun r hr => windingTransverseStaircase_parallel_between wh wv r hr) s

end Ising2DLambda.KacWard
