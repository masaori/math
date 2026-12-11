/-
具体版が必要十分版の二段階階段の特殊化として得られることの導出。
-/
import Ising2DLambda.KacWard.WindingTransverseStaircase
import Ising2DLambda.NecSuf.KacWard.WindingTransverseStaircase

namespace Ising2DLambda.KacWard

/-- `claim_winding_transverse_staircase_step_increase` を必要十分版から導いたもの。 -/
theorem windingTransverseStaircase_step_increase_from_necSuf (wh wv : ℤ) (s : ℕ)
    (hs : s < wh.natAbs + wv.natAbs) :
    let difference := windingTransverseStaircase wh wv (s + 1) -
      windingTransverseStaircase wh wv s
    (difference = (1, 0) ∨ difference = (-1, 0) ∨
      difference = (0, 1) ∨ difference = (0, -1)) ∧
    windingTransverseCoordinate wh wv (windingTransverseStaircase wh wv s) <
      windingTransverseCoordinate wh wv (windingTransverseStaircase wh wv (s + 1)) :=
  by
  have hstep := NecSuf.KacWard.twoPhaseStaircase_step_necSuf wh.natAbs wv.natAbs
    ((Int.sign wh, 0) : ℤ × ℤ) (0, -Int.sign wv) (windingTransverseCoordinate wh wv)
    (fun hH => by
      simp only [windingTransverseCoordinate, AddMonoidHom.coe_mk, ZeroHom.coe_mk,
        mul_zero, sub_zero]
      rw [mul_comm, Int.sign_mul_self]
      exact_mod_cast hH)
    (fun hV => by
      simp only [windingTransverseCoordinate, AddMonoidHom.coe_mk, ZeroHom.coe_mk,
        mul_zero, zero_sub, mul_neg, neg_neg]
      rw [mul_comm, Int.sign_mul_self]
      exact_mod_cast hV) s hs
  dsimp [windingTransverseStaircase]
  rw [show twoPhaseStaircase wh.natAbs (Int.sign wh, 0) (0, -Int.sign wv) =
    NecSuf.KacWard.twoPhaseStaircase wh.natAbs (Int.sign wh, 0) (0, -Int.sign wv) from rfl]
  constructor
  · by_cases hphase : s < wh.natAbs
    · rw [hstep.1, if_pos hphase]
      have hne : wh ≠ 0 := Int.natAbs_ne_zero.mp (by omega)
      rcases lt_or_gt_of_ne hne with hneg | hpos
      · right; left
        rw [Int.sign_eq_neg_one_iff_neg.mpr hneg]
      · left
        rw [Int.sign_eq_one_iff_pos.mpr hpos]
    · rw [hstep.1, if_neg hphase]
      have hne : wv ≠ 0 := Int.natAbs_ne_zero.mp (by omega)
      rcases lt_or_gt_of_ne hne with hneg | hpos
      · right; right; left
        rw [Int.sign_eq_neg_one_iff_neg.mpr hneg]
        norm_num
      · right; right; right
        rw [Int.sign_eq_one_iff_pos.mpr hpos]
  · exact hstep.2

end Ising2DLambda.KacWard
