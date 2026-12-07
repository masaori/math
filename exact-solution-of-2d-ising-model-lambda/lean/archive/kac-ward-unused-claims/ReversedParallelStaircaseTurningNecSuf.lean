/- 退避: 本文から参照用ノートへ移した主張「反転平行階段の循環総回転数は零である」の必要十分版の、反転にだけ使う補題（元は Ising2DLambda/NecSuf/KacWard/ReversedParallelStaircaseTurning.lean）。ビルドの対象ではない。 -/
import Ising2DLambda.NecSuf.KacWard.ReversedParallelStaircaseTurning

namespace Ising2DLambda.NecSuf.KacWard

theorem reversedTwoPhaseStaircase_difference_necSuf {G : Type*} [AddCommGroup G]
    (p q : ℕ) (a b : G) (s : ℕ) (hs : s < p + q) :
    twoPhaseStaircase p a b (p + q - 1 - s) -
        twoPhaseStaircase p a b (p + q - s) =
      twoBlockSequence q (-b) (-a) s := by
  have hindex : p + q - s = (p + q - 1 - s) + 1 := by omega
  rw [hindex, ← neg_sub, twoPhaseStaircase_difference_necSuf]
  by_cases hsq : s < q
  · simp [twoBlockSequence, hsq, show ¬p + q - 1 - s < p by omega]
  · simp [twoBlockSequence, hsq, show p + q - 1 - s < p by omega]

end Ising2DLambda.NecSuf.KacWard
