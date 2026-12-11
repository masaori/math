/- 具体版が必要十分版の平行階段（線形順序可換環 `R` の上）を `R = ℤ` へ特殊化したものとして得られることの導出。 -/
import Ising2DLambda.KacWard.WindingParallelStaircase
import Ising2DLambda.KacWard.WindingTransverseStaircaseFromNecSuf
import Ising2DLambda.NecSuf.KacWard.WindingParallelStaircase

namespace Ising2DLambda.KacWard

/-- 整数平行座標は、必要十分版の平行座標を `ℤ` で読んだものである。 -/
theorem windingParallelCoordinate_eq_necSuf (wv wh : ℤ) :
    windingParallelCoordinate wv wh = NecSuf.KacWard.parallelCoordinateOf wv wh :=
  AddMonoidHom.ext fun _ => rfl

/-- 正の平行階段は、必要十分版の順序付き二段階階段を、三場合の符号の歩で `ℤ` に読んだものである。 -/
theorem windingParallelStaircase_eq_threeCaseSign_necSuf (L : ℕ) (wh wv : ℤ) :
    windingParallelStaircase L wh wv =
      NecSuf.KacWard.orderedTwoPhaseStaircase (0 < wh * wv) (L * wh.natAbs) (L * wv.natAbs)
        ((0 : ℤ), NecSuf.KacWard.threeCaseSign wh) (NecSuf.KacWard.threeCaseSign wv, (0 : ℤ)) := by
  simp only [windingParallelStaircase, intSign_eq_threeCaseSign]
  rfl

/-- `claim_winding_parallel_staircase_step_increase` を必要十分版から導いたもの。 -/
theorem windingParallelStaircase_step_increase_from_necSuf (L : ℕ) (wh wv : ℤ) (s : ℕ)
    (hs : s < L * wh.natAbs + L * wv.natAbs) :
    let difference := windingParallelStaircase L wh wv (s + 1) -
      windingParallelStaircase L wh wv s
    (difference = (1, 0) ∨ difference = (-1, 0) ∨
      difference = (0, 1) ∨ difference = (0, -1)) ∧
    windingParallelCoordinate wv wh (windingParallelStaircase L wh wv s) <
      windingParallelCoordinate wv wh (windingParallelStaircase L wh wv (s + 1)) := by
  rw [windingParallelStaircase_eq_threeCaseSign_necSuf, windingParallelCoordinate_eq_necSuf]
  exact NecSuf.KacWard.windingParallelStaircase_step_increase_necSuf L wh.natAbs wv.natAbs
    wh wv (Int.natCast_natAbs wh) (Int.natCast_natAbs wv) s hs

end Ising2DLambda.KacWard
