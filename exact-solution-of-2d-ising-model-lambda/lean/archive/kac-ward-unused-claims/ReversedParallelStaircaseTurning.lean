/- 退避: 本文から参照用ノートへ移した主張「反転平行階段の循環総回転数は零である」（`claim_reversed_parallel_staircase_turning_zero`）の形式化で、どの主定理の具体版の依存にも入らないので退避した（元は Ising2DLambda/KacWard/ReversedParallelStaircaseTurning.lean の後半）。ビルドの対象ではない。 -/
import Ising2DLambda.KacWard.ReversedParallelStaircaseTurning

namespace Ising2DLambda.KacWard

def reversedParallelStaircaseStep (L : ℕ) (wh wv : ℤ) (s : ℕ) : ℤ × ℤ :=
  windingParallelStaircase L wh wv (L * wh.natAbs + L * wv.natAbs - 1 - s) -
    windingParallelStaircase L wh wv (L * wh.natAbs + L * wv.natAbs - s)

/-- 添字を逆順にすると、二段階の歩の順序と向きがともに反転する。 -/
theorem reversedTwoPhaseStaircase_difference_concrete
    (p q : ℕ) (a b : ℤ × ℤ) (s : ℕ) (hs : s < p + q) :
    twoPhaseStaircase p a b (p + q - 1 - s) -
      twoPhaseStaircase p a b (p + q - s) =
        twoBlockSequence q (-b) (-a) s := by
  have hindex : p + q - s = (p + q - 1 - s) + 1 := by omega
  rw [hindex, ← neg_sub, twoPhaseStaircase_difference_concrete]
  by_cases hsq : s < q
  · simp [twoBlockSequence, hsq, show ¬p + q - 1 - s < p by omega]
  · simp [twoBlockSequence, hsq, show p + q - 1 - s < p by omega]

theorem reversedParallelStaircaseStep_unit_negative (L : ℕ) (wh wv : ℤ) (s : ℕ)
    (hs : s < L * wh.natAbs + L * wv.natAbs) :
    let u := reversedParallelStaircaseStep L wh wv s
    (u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0)) ∧
      windingParallelCoordinate wv wh u < 0 := by
  have hindex : L * wh.natAbs + L * wv.natAbs - s =
      (L * wh.natAbs + L * wv.natAbs - 1 - s) + 1 := by omega
  have hstep := windingParallelStaircase_step_increase L wh wv
    (L * wh.natAbs + L * wv.natAbs - 1 - s) (by omega)
  dsimp only at hstep ⊢
  have heq : reversedParallelStaircaseStep L wh wv s =
      -(windingParallelStaircase L wh wv ((L * wh.natAbs + L * wv.natAbs - 1 - s) + 1) -
        windingParallelStaircase L wh wv (L * wh.natAbs + L * wv.natAbs - 1 - s)) := by
    unfold reversedParallelStaircaseStep
    rw [hindex, neg_sub]
  rw [heq]
  constructor
  · rcases hstep.1 with h | h | h | h <;> rw [h] <;> norm_num
  · rw [map_neg, map_sub]
    omega

/-- 反転すると区間の順序と各歩の符号がともに反転する。 -/
theorem reversedParallelStaircaseStep_eq (L : ℕ) (wh wv : ℤ) (s : ℕ)
    (hs : s < L * wh.natAbs + L * wv.natAbs) :
    reversedParallelStaircaseStep L wh wv s =
      if 0 < wh * wv then
        twoBlockSequence (L * wv.natAbs) (- (Int.sign wv, 0)) (- (0, Int.sign wh)) s
      else
        twoBlockSequence (L * wh.natAbs) (- (0, Int.sign wh)) (- (Int.sign wv, 0)) s := by
  unfold reversedParallelStaircaseStep windingParallelStaircase orderedTwoPhaseStaircase
  by_cases horder : 0 < wh * wv
  · simp only [if_pos horder]
    exact reversedTwoPhaseStaircase_difference_concrete _ _ _ _ _ hs
  · simp only [if_neg horder]
    have hs' : s < L * wv.natAbs + L * wh.natAbs := by omega
    simpa only [Nat.add_comm] using
      reversedTwoPhaseStaircase_difference_concrete
        (L * wv.natAbs) (L * wh.natAbs) (Int.sign wv, 0) (0, Int.sign wh) s hs'

theorem reversedParallelStaircase_cyclicSum_eq (L : ℕ) (wh wv : ℤ)
    (hn : 0 < L * wh.natAbs + L * wv.natAbs) :
    cyclicAdjacentSum latticeStepTurning (L * wh.natAbs + L * wv.natAbs)
      (reversedParallelStaircaseStep L wh wv) =
    if 0 < wh * wv then
      cyclicAdjacentSum latticeStepTurning (L * wv.natAbs + L * wh.natAbs)
        (twoBlockSequence (L * wv.natAbs) (- (Int.sign wv, 0)) (- (0, Int.sign wh)))
    else
      cyclicAdjacentSum latticeStepTurning (L * wh.natAbs + L * wv.natAbs)
        (twoBlockSequence (L * wh.natAbs) (- (0, Int.sign wh)) (- (Int.sign wv, 0))) := by
  have hlast : L * wh.natAbs + L * wv.natAbs - 1 <
      L * wh.natAbs + L * wv.natAbs := by omega
  unfold cyclicAdjacentSum
  rw [reversedParallelStaircaseStep_eq _ _ _ _ hlast,
    reversedParallelStaircaseStep_eq _ _ _ _ hn]
  by_cases horder : 0 < wh * wv
  · simp only [if_pos horder]
    rw [Nat.add_comm (L * wv.natAbs) (L * wh.natAbs)]
    congr 1
    apply Finset.sum_congr rfl
    intro s hs
    have hs' := Finset.mem_range.mp hs
    rw [reversedParallelStaircaseStep_eq _ _ _ _ (by omega),
      reversedParallelStaircaseStep_eq _ _ _ _ (by omega)]
    simp only [if_pos horder]
  · simp only [if_neg horder]
    congr 1
    apply Finset.sum_congr rfl
    intro s hs
    have hs' := Finset.mem_range.mp hs
    rw [reversedParallelStaircaseStep_eq _ _ _ _ (by omega),
      reversedParallelStaircaseStep_eq _ _ _ _ (by omega)]
    simp only [if_neg horder]

/-- `claim_reversed_parallel_staircase_turning_zero`。長さの正値性は末歩と始歩を読むために使う。 -/
theorem reversedParallelStaircase_latticeTurning_zero (L : ℕ) (wh wv : ℤ)
    (hn : 0 < L * wh.natAbs + L * wv.natAbs) :
    cyclicAdjacentSum latticeStepTurning (L * wh.natAbs + L * wv.natAbs)
      (reversedParallelStaircaseStep L wh wv) = 0 := by
  rw [reversedParallelStaircase_cyclicSum_eq L wh wv hn]
  split <;> exact twoBlock_latticeTurning_zero _ _ _ _

/-- `claim_reversed_parallel_staircase_turning_zero`。有効な回転の型の整数値の循環和。 -/
theorem reversedParallelStaircase_turning_zero (L : ℕ) (wh wv : ℤ)
    (hn : 0 < L * wh.natAbs + L * wv.natAbs) :
    cyclicAdjacentSum (fun u v => turnValue (latticeTurnOfSteps u v))
      (L * wh.natAbs + L * wv.natAbs) (reversedParallelStaircaseStep L wh wv) = 0 := by
  have hback (s t : ℕ) (hs : s < L * wh.natAbs + L * wv.natAbs)
      (ht : t < L * wh.natAbs + L * wv.natAbs) :
      reversedParallelStaircaseStep L wh wv t ≠ -reversedParallelStaircaseStep L wh wv s := by
    intro hrev
    have hnegative := (reversedParallelStaircaseStep_unit_negative L wh wv t ht).2
    rw [hrev, map_neg] at hnegative
    have := (reversedParallelStaircaseStep_unit_negative L wh wv s hs).2
    omega
  rw [cyclicTurnValue_sum_eq_latticeTurning _ _ hn
    (fun s hs => (reversedParallelStaircaseStep_unit_negative L wh wv s hs).1)
    (fun s hs => hback s (s + 1) (by omega) hs)
    (hback _ 0 (by omega) hn)]
  exact reversedParallelStaircase_latticeTurning_zero L wh wv hn

end Ising2DLambda.KacWard
