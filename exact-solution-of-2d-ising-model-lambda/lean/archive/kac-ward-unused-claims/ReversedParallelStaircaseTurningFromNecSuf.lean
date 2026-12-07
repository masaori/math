/- 退避: 本文から参照用ノートへ移した主張「反転平行階段の循環総回転数は零である」の導出で、どの主定理の具体版の依存にも入らないので退避した（元は Ising2DLambda/KacWard/ReversedParallelStaircaseTurningFromNecSuf.lean）。ビルドの対象ではない。 -/
/- 二区間の相殺を、整数格子の回転数へ特殊化する。 -/
import Ising2DLambda.KacWard.ReversedParallelStaircaseTurning
import Ising2DLambda.KacWard.DirectionSequenceFromNecSuf
import Ising2DLambda.NecSuf.KacWard.ReversedParallelStaircaseTurning

namespace Ising2DLambda.KacWard

open Ising2DLambda.NecSuf.KacWard

theorem reversedParallelStaircase_turning_zero_from_necSuf (L : ℕ) (wh wv : ℤ)
    (hn : 0 < L * wh.natAbs + L * wv.natAbs) :
    cyclicAdjacentSum (fun u v => turnValue (latticeTurnOfSteps u v))
      (L * wh.natAbs + L * wv.natAbs) (reversedParallelStaircaseStep L wh wv) = 0 := by
  rw [cyclicTurnValue_sum_eq_latticeTurning _ _ hn
    (fun s hs => (reversedParallelStaircaseStep_unit_negative L wh wv s hs).1)
    (fun s t hs ht hback => by
      have hnegative := (reversedParallelStaircaseStep_unit_negative L wh wv t ht).2
      rw [hback, map_neg] at hnegative
      have := (reversedParallelStaircaseStep_unit_negative L wh wv s hs).2
      omega)]
  rw [reversedParallelStaircase_cyclicSum_eq L wh wv hn]
  split <;>
    exact twoBlock_cyclicAdjacentSum_zero_necSuf latticeStepTurning _ _ _ _
      (latticeStepTurning_self _) (latticeStepTurning_self _)
      (latticeStepTurning_reverse_cancel _ _)

end Ising2DLambda.KacWard
