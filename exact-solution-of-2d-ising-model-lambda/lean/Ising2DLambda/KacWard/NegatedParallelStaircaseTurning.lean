/- `claim_negated_parallel_staircase_turning_zero` の具体版の前半。
正の平行階段の点を同じ順で符号反転する。二区間の順序は反転しない。
歩の単位性・平行座標の負値と、回転の重みの循環隣接和が二区間の相殺で零になることを本文と対応させる。
射影の循環総回転数への接続は `NegatedParallelStaircaseProjectionTurning`。 -/
import Ising2DLambda.KacWard.ReversedParallelStaircaseTurning

namespace Ising2DLambda.KacWard


def negatedParallelStaircaseStep (L : ℕ) (wh wv : ℤ) (s : ℕ) : ℤ × ℤ :=
  -windingParallelStaircase L wh wv (s + 1) - (-windingParallelStaircase L wh wv s)

theorem negatedParallelStaircaseStep_difference (L : ℕ) (wh wv : ℤ) (s : ℕ) :
    negatedParallelStaircaseStep L wh wv s =
      -(windingParallelStaircase L wh wv (s + 1) - windingParallelStaircase L wh wv s) := by
  simp [negatedParallelStaircaseStep, sub_eq_add_neg, add_comm]

/-- 四つの単位歩の符号を反転し、同じ平行座標の差を読む。 -/
theorem negatedParallelStaircaseStep_unit_negative (L : ℕ) (wh wv : ℤ) (s : ℕ)
    (hs : s < L * wh.natAbs + L * wv.natAbs) :
    let u := negatedParallelStaircaseStep L wh wv s
    (u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0)) ∧
      windingParallelCoordinate wv wh u < 0 := by
  have hstep := windingParallelStaircase_step_increase L wh wv s hs
  dsimp only at hstep ⊢
  rw [negatedParallelStaircaseStep_difference]
  constructor
  · rcases hstep.1 with h | h | h | h <;> rw [h] <;> norm_num
  · rw [map_neg, map_sub]
    omega

/-- 本文の二区間の表。空区間の方向は実際の歩として使われない。 -/
theorem negatedParallelStaircaseStep_eq (L : ℕ) (wh wv : ℤ) (s : ℕ) :
    negatedParallelStaircaseStep L wh wv s =
      if 0 < wh * wv then
        twoBlockSequence (L * wh.natAbs) (- (0, Int.sign wh)) (- (Int.sign wv, 0)) s
      else
        twoBlockSequence (L * wv.natAbs) (- (Int.sign wv, 0)) (- (0, Int.sign wh)) s := by
  rw [negatedParallelStaircaseStep_difference]
  unfold windingParallelStaircase orderedTwoPhaseStaircase
  by_cases horder : 0 < wh * wv <;> simp only [horder, ite_true, ite_false]
  all_goals
    rw [twoPhaseStaircase_difference_concrete]
    unfold twoBlockSequence
    split <;> rfl

theorem negatedParallelStaircase_cyclicSum_eq (L : ℕ) (wh wv : ℤ) :
    cyclicAdjacentSum latticeStepTurning (L * wh.natAbs + L * wv.natAbs)
      (negatedParallelStaircaseStep L wh wv) =
    if 0 < wh * wv then
      cyclicAdjacentSum latticeStepTurning (L * wh.natAbs + L * wv.natAbs)
        (twoBlockSequence (L * wh.natAbs) (- (0, Int.sign wh)) (- (Int.sign wv, 0)))
    else
      cyclicAdjacentSum latticeStepTurning (L * wv.natAbs + L * wh.natAbs)
        (twoBlockSequence (L * wv.natAbs) (- (Int.sign wv, 0)) (- (0, Int.sign wh))) := by
  have hsteps := funext (negatedParallelStaircaseStep_eq L wh wv)
  rw [hsteps]
  by_cases horder : 0 < wh * wv
  · simp only [if_pos horder]
  · simp only [if_neg horder, Nat.add_comm (L * wv.natAbs) (L * wh.natAbs)]

theorem negatedParallelStaircase_latticeTurning_zero (L : ℕ) (wh wv : ℤ) :
    cyclicAdjacentSum latticeStepTurning (L * wh.natAbs + L * wv.natAbs)
      (negatedParallelStaircaseStep L wh wv) = 0 := by
  rw [negatedParallelStaircase_cyclicSum_eq]
  split <;> exact twoBlock_latticeTurning_zero _ _ _ _

end Ising2DLambda.KacWard
