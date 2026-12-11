/- 符号反転階段の必要十分版（線形順序可換環 `R` の上）を、本文の整数格子と循環総回転数へ特殊化する導出。 -/
import Ising2DLambda.KacWard.NegatedParallelStaircaseTurning
import Ising2DLambda.KacWard.ProjectedWalkCyclicTotalTurning
import Ising2DLambda.KacWard.WindingParallelStaircaseFromNecSuf
import Ising2DLambda.NecSuf.KacWard.NegatedParallelStaircaseTurning

namespace Ising2DLambda.KacWard

/-- `claim_negated_parallel_staircase_turning_zero` を必要十分版から導いたもの。
循環総回転数は `claim_plane_projection_cyclic_turning` で回転の重みの循環隣接和に読み替え、
必要十分版の照合の仮定は回転の重みそのもので満たす。 -/
theorem negatedParallelStaircase_turning_zero_from_necSuf (L : ℕ) [NeZero L] (wh wv : ℤ)
    (hn : 0 < L * wh.natAbs + L * wv.natAbs)
    (hR : closedNonbacktrackingWalk
        (planeUnitPathTorusProjection L (L * wh.natAbs + L * wv.natAbs - 1 + 1)
          (fun i : Fin (L * wh.natAbs + L * wv.natAbs - 1 + 1 + 1) =>
            -windingParallelStaircase L wh wv i.val))) :
    cyclicTotalTurning _ hR = 0 := by
  have hn1 : L * wh.natAbs + L * wv.natAbs - 1 + 1 = L * wh.natAbs + L * wv.natAbs :=
    Nat.sub_add_cancel hn
  have hunit : ∀ s < L * wh.natAbs + L * wv.natAbs - 1 + 1,
      let u := -windingParallelStaircase L wh wv (s + 1) - -windingParallelStaircase L wh wv s
      u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0) := by
    intro s hs
    exact (negatedParallelStaircaseStep_unit_negative L wh wv s (by omega)).1
  rw [planeProjection_cyclicTurning L _ (fun i => -windingParallelStaircase L wh wv i) hunit hR,
    hn1]
  have hsteps : (fun j => -windingParallelStaircase L wh wv (j + 1) -
      -windingParallelStaircase L wh wv j) =
      fun s => -(NecSuf.KacWard.orderedTwoPhaseStaircase (0 < wh * wv)
        (L * wh.natAbs) (L * wv.natAbs)
        ((0 : ℤ), NecSuf.KacWard.threeCaseSign wh)
        (NecSuf.KacWard.threeCaseSign wv, (0 : ℤ)) (s + 1)) -
        -(NecSuf.KacWard.orderedTwoPhaseStaircase (0 < wh * wv)
        (L * wh.natAbs) (L * wv.natAbs)
        ((0 : ℤ), NecSuf.KacWard.threeCaseSign wh)
        (NecSuf.KacWard.threeCaseSign wv, (0 : ℤ)) s) := by
    funext s
    rw [windingParallelStaircase_eq_threeCaseSign_necSuf]
  rw [hsteps]
  exact NecSuf.KacWard.negatedParallelStaircase_turning_zero_necSuf
    latticeStepTurning (fun _ _ _ _ _ => rfl)
    L wh.natAbs wv.natAbs wh wv (Int.natCast_natAbs wh) (Int.natCast_natAbs wv) hn

end Ising2DLambda.KacWard
