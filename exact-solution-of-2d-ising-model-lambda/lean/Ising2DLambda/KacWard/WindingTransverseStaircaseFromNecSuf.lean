/-
具体版が必要十分版の横断階段（線形順序可換環 `R` の上）を `R = ℤ` へ特殊化したものとして得られることの導出。
-/
import Ising2DLambda.KacWard.WindingTransverseStaircase
import Ising2DLambda.NecSuf.KacWard.WindingTransverseStaircase

namespace Ising2DLambda.KacWard

/-- 整数の符号 `Int.sign` は、本文の三場合の符号 `ε` を `ℤ` で読んだものである。 -/
theorem intSign_eq_threeCaseSign (w : ℤ) :
    Int.sign w = NecSuf.KacWard.threeCaseSign w := by
  unfold NecSuf.KacWard.threeCaseSign
  rcases lt_trichotomy w 0 with h | h | h
  · simp [h, not_lt_of_gt h, Int.sign_eq_neg_one_iff_neg.mpr h]
  · simp [h]
  · simp [h, Int.sign_eq_one_iff_pos.mpr h]

/-- 整数横断座標は、必要十分版の横断座標を `ℤ` で読んだものである。 -/
theorem windingTransverseCoordinate_eq_necSuf (wh wv : ℤ) :
    windingTransverseCoordinate wh wv = NecSuf.KacWard.transverseCoordinateOf wh wv :=
  AddMonoidHom.ext fun _ => rfl

/-- `claim_winding_transverse_staircase_step_increase` を必要十分版から導いたもの。 -/
theorem windingTransverseStaircase_step_increase_from_necSuf (wh wv : ℤ) (s : ℕ)
    (hs : s < wh.natAbs + wv.natAbs) :
    let difference := windingTransverseStaircase wh wv (s + 1) -
      windingTransverseStaircase wh wv s
    (difference = (1, 0) ∨ difference = (-1, 0) ∨
      difference = (0, 1) ∨ difference = (0, -1)) ∧
    windingTransverseCoordinate wh wv (windingTransverseStaircase wh wv s) <
      windingTransverseCoordinate wh wv (windingTransverseStaircase wh wv (s + 1)) := by
  have hstair : windingTransverseStaircase wh wv =
      NecSuf.KacWard.twoPhaseStaircase wh.natAbs
        (NecSuf.KacWard.threeCaseSign wh, (0 : ℤ)) (0, -NecSuf.KacWard.threeCaseSign wv) := by
    simp only [windingTransverseStaircase, intSign_eq_threeCaseSign]
    rfl
  rw [hstair, windingTransverseCoordinate_eq_necSuf]
  exact NecSuf.KacWard.windingTransverseStaircase_step_increase_necSuf wh wv
    wh.natAbs wv.natAbs (Int.natCast_natAbs wh) (Int.natCast_natAbs wv) s hs

end Ising2DLambda.KacWard
