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
  have habs : ∀ z : ℤ, |z| * z.sign = z := fun z => by
    rw [mul_comm]
    exact Int.sign_mul_abs z
  -- 横断階段の終点は横断移動ベクトル `(w_h, -w_v)`
  have hE : NecSuf.KacWard.twoPhaseStaircase wh.natAbs ((Int.sign wh, 0) : ℤ × ℤ)
      (0, -Int.sign wv) (wh.natAbs + wv.natAbs) = (wh, -wv) := by
    by_cases hV : wv = 0
    · subst wv
      simp [NecSuf.KacWard.twoPhaseStaircase, habs]
    · have hnotle : ¬wh.natAbs + wv.natAbs ≤ wh.natAbs := by
        have : 0 < wv.natAbs := Int.natAbs_pos.mpr hV
        omega
      simp [NecSuf.KacWard.twoPhaseStaircase, hnotle, habs]
  -- 横断移動ベクトルの平行座標は零
  have hperiod : windingParallelCoordinate wv wh (wh, -wv) = 0 := by
    simp [windingParallelCoordinate]
    ring
  -- `H·c(first) = w_h w_v`
  have hA : ((wh.natAbs : ℕ) : ℤ) * windingParallelCoordinate wv wh (Int.sign wh, 0) = wh * wv := by
    simp only [windingParallelCoordinate, AddMonoidHom.coe_mk, ZeroHom.coe_mk, mul_zero,
      add_zero, Int.natCast_natAbs]
    rw [show |wh| * (wv * wh.sign) = wv * (|wh| * wh.sign) by ring, habs]
    ring
  have h := NecSuf.KacWard.iteratedTwoPhaseStaircase_coordinate_between_necSuf
    wh.natAbs wv.natAbs ((Int.sign wh, 0) : ℤ × ℤ) (0, -Int.sign wv) base
    (windingParallelCoordinate wv wh) hn (by rw [hE]; exact hperiod) s
  rw [hE, hA] at h
  exact h

end Ising2DLambda.KacWard
