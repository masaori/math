/-
具体版が必要十分版の反復階段の特殊化として得られることの導出。
-/
import Ising2DLambda.KacWard.IteratedTransverseStaircase
import Ising2DLambda.NecSuf.KacWard.IteratedTransverseStaircase

namespace Ising2DLambda.KacWard

/-- `claim_iterated_transverse_staircase_lower_bound` を必要十分版から導いたもの。 -/
theorem iteratedTransverseStaircase_lower_bound_from_necSuf (wh wv : ℤ)
    (base : ℤ × ℤ) (hwind : (wh, wv) ≠ (0, 0)) :
    (∀ s : ℕ, windingTransverseCoordinate wh wv (iteratedTransverseStaircase wh wv base s) <
      windingTransverseCoordinate wh wv (iteratedTransverseStaircase wh wv base (s + 1))) ∧
    (∀ s : ℕ, windingTransverseCoordinate wh wv base + (s : ℤ) ≤
      windingTransverseCoordinate wh wv (iteratedTransverseStaircase wh wv base s)) ∧
    Function.Injective (iteratedTransverseStaircase wh wv base) :=
  by
  have hn : 0 < wh.natAbs + wv.natAbs := by
    by_contra hnot
    have hparts : wh.natAbs = 0 ∧ wv.natAbs = 0 := Nat.add_eq_zero_iff.mp (by omega)
    exact hwind (Prod.ext (Int.natAbs_eq_zero.mp hparts.1) (Int.natAbs_eq_zero.mp hparts.2))
  have habs : ∀ z : ℤ, |z| * z.sign = z := fun z => by
    rw [mul_comm]
    exact Int.sign_mul_abs z
  have hend : windingTransverseStaircase wh wv (wh.natAbs + wv.natAbs) = (wh, -wv) := by
    by_cases hV : wv = 0
    · subst wv
      simp [windingTransverseStaircase, twoPhaseStaircase, habs]
    · have hnotle : ¬wh.natAbs + wv.natAbs ≤ wh.natAbs := by
        have : 0 < wv.natAbs := Int.natAbs_pos.mpr hV
        omega
      simp [windingTransverseStaircase, twoPhaseStaircase, hnotle, habs]
  exact NecSuf.KacWard.iteratedStaircase_coordinate_necSuf (wh.natAbs + wv.natAbs)
    (windingTransverseStaircase wh wv) (wh, -wv) base (windingTransverseCoordinate wh wv) hn
    (windingTransverseStaircase_zero wh wv) hend
    (fun r hr => by
      have h := (windingTransverseStaircase_step_increase wh wv r hr).2
      omega)

end Ising2DLambda.KacWard
