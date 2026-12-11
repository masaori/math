/- 符号反転階段の必要十分版（線形順序可換環 `R` の上）を、本文の整数格子と回転表へ特殊化する導出。 -/
import Ising2DLambda.KacWard.NegatedParallelStaircaseTurning
import Ising2DLambda.KacWard.WindingParallelStaircaseFromNecSuf
import Ising2DLambda.NecSuf.KacWard.NegatedParallelStaircaseTurning

namespace Ising2DLambda.KacWard

/-- `claim_negated_parallel_staircase_turning_zero` を必要十分版から導いたもの。
照合の仮定は、一歩の回転型の読み取り（`claim_lattice_turning_weight_step_turning_agreement` の各項）で与える。 -/
theorem negatedParallelStaircase_turning_zero_from_necSuf (L : ℕ) (wh wv : ℤ)
    (hn : 0 < L * wh.natAbs + L * wv.natAbs) :
    cyclicAdjacentSum (fun u v => turnValue (latticeTurnOfSteps u v))
      (L * wh.natAbs + L * wv.natAbs) (negatedParallelStaircaseStep L wh wv) = 0 := by
  have hsteps : negatedParallelStaircaseStep L wh wv =
      fun s => -(NecSuf.KacWard.orderedTwoPhaseStaircase (0 < wh * wv)
        (L * wh.natAbs) (L * wv.natAbs)
        ((0 : ℤ), NecSuf.KacWard.threeCaseSign wh)
        (NecSuf.KacWard.threeCaseSign wv, (0 : ℤ)) (s + 1)) -
        -(NecSuf.KacWard.orderedTwoPhaseStaircase (0 < wh * wv)
        (L * wh.natAbs) (L * wv.natAbs)
        ((0 : ℤ), NecSuf.KacWard.threeCaseSign wh)
        (NecSuf.KacWard.threeCaseSign wv, (0 : ℤ)) s) := by
    funext s
    rw [negatedParallelStaircaseStep, windingParallelStaircase_eq_threeCaseSign_necSuf]
  rw [hsteps]
  exact NecSuf.KacWard.negatedParallelStaircase_turning_zero_necSuf
    (fun u v => turnValue (latticeTurnOfSteps u v))
    (fun u v hu hv hback => (latticeTurnOfSteps_spec u v hu hv hback).2)
    L wh.natAbs wv.natAbs wh wv (Int.natCast_natAbs wh) (Int.natCast_natAbs wv) hn

end Ising2DLambda.KacWard
