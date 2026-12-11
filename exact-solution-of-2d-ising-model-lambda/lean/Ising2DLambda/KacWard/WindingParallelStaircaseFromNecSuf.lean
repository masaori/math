/- 具体版が必要十分版の順序付き二段階階段の特殊化として得られることの導出。 -/
import Ising2DLambda.KacWard.WindingParallelStaircase
import Ising2DLambda.NecSuf.KacWard.WindingParallelStaircase

namespace Ising2DLambda.KacWard

/-- `claim_winding_parallel_staircase_step_increase` を必要十分版から導いたもの。 -/
theorem windingParallelStaircase_step_increase_from_necSuf (L : ℕ) (wh wv : ℤ) (s : ℕ)
    (hs : s < L * wh.natAbs + L * wv.natAbs) :
    let difference := windingParallelStaircase L wh wv (s + 1) -
      windingParallelStaircase L wh wv s
    (difference = (1, 0) ∨ difference = (-1, 0) ∨
      difference = (0, 1) ∨ difference = (0, -1)) ∧
    windingParallelCoordinate wv wh (windingParallelStaircase L wh wv s) <
      windingParallelCoordinate wv wh (windingParallelStaircase L wh wv (s + 1)) :=
  by
  have hpos : ∀ w : ℤ, 0 < L * w.natAbs → 0 < w.natAbs := by
    intro w h
    by_contra hnot
    have hz : w.natAbs = 0 := Nat.eq_zero_of_not_pos hnot
    simp [hz] at h
  have hfirst : 0 < L * wh.natAbs →
      0 < windingParallelCoordinate wv wh (0, Int.sign wh) := by
    intro h
    simp only [windingParallelCoordinate, AddMonoidHom.coe_mk, ZeroHom.coe_mk,
      mul_zero, zero_add]
    rw [mul_comm, Int.sign_mul_self]
    exact_mod_cast hpos wh h
  have hsecond : 0 < L * wv.natAbs →
      0 < windingParallelCoordinate wv wh (Int.sign wv, 0) := by
    intro h
    simp only [windingParallelCoordinate, AddMonoidHom.coe_mk, ZeroHom.coe_mk,
      mul_zero, add_zero]
    rw [mul_comm, Int.sign_mul_self]
    exact_mod_cast hpos wv h
  have hhorizontal : 0 < L * wh.natAbs →
      ((0 : ℤ), Int.sign wh) = (1, 0) ∨ ((0 : ℤ), Int.sign wh) = (-1, 0) ∨
        ((0 : ℤ), Int.sign wh) = (0, 1) ∨ ((0 : ℤ), Int.sign wh) = (0, -1) := by
    intro h
    rcases lt_or_gt_of_ne (Int.natAbs_ne_zero.mp (Nat.ne_of_gt (hpos wh h))) with hneg | hp
    · right; right; right
      rw [Int.sign_eq_neg_one_iff_neg.mpr hneg]
    · right; right; left
      rw [Int.sign_eq_one_iff_pos.mpr hp]
  have hvertical : 0 < L * wv.natAbs →
      (Int.sign wv, (0 : ℤ)) = (1, 0) ∨ (Int.sign wv, (0 : ℤ)) = (-1, 0) ∨
        (Int.sign wv, (0 : ℤ)) = (0, 1) ∨ (Int.sign wv, (0 : ℤ)) = (0, -1) := by
    intro h
    rcases lt_or_gt_of_ne (Int.natAbs_ne_zero.mp (Nat.ne_of_gt (hpos wv h))) with hneg | hp
    · right; left
      rw [Int.sign_eq_neg_one_iff_neg.mpr hneg]
    · left
      rw [Int.sign_eq_one_iff_pos.mpr hp]
  have hstep := NecSuf.KacWard.orderedTwoPhaseStaircase_step_necSuf (0 < wh * wv)
    (L * wh.natAbs) (L * wv.natAbs) ((0, Int.sign wh) : ℤ × ℤ) (Int.sign wv, 0)
    (windingParallelCoordinate wv wh) hfirst hsecond s hs
  dsimp [windingParallelStaircase]
  rw [show orderedTwoPhaseStaircase (0 < wh * wv) (L * wh.natAbs) (L * wv.natAbs)
      (0, Int.sign wh) (Int.sign wv, 0) =
    NecSuf.KacWard.orderedTwoPhaseStaircase (0 < wh * wv) (L * wh.natAbs) (L * wv.natAbs)
      (0, Int.sign wh) (Int.sign wv, 0) from rfl]
  constructor
  · rw [hstep.1]
    by_cases horder : 0 < wh * wv
    · simp only [if_pos horder]
      by_cases hphase : s < L * wh.natAbs
      · rw [if_pos hphase]
        exact hhorizontal (by omega)
      · rw [if_neg hphase]
        exact hvertical (by omega)
    · simp only [if_neg horder]
      by_cases hphase : s < L * wv.natAbs
      · rw [if_pos hphase]
        exact hvertical (by omega)
      · rw [if_neg hphase]
        exact hhorizontal (by omega)
  · exact hstep.2

end Ising2DLambda.KacWard
