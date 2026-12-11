/- 具体版が必要十分版の四部分の有限路への特殊化として得られることの導出。 -/
import Ising2DLambda.KacWard.OneSidedPeriodicLiftClosure
import Ising2DLambda.KacWard.OneSidedClosurePeriodDifferenceTurning
import Ising2DLambda.NecSuf.KacWard.OneSidedPeriodicLiftClosure

namespace Ising2DLambda.KacWard

/-- `claim_one_sided_periodic_lift_closure_closed_unit_steps` を必要十分版から導いたもの。 -/
theorem oneSidedPeriodicLiftClosure_closed_unit_steps_from_necSuf
    (periodicLift upperStaircase parallelReturn lowerStaircase : ℕ → ℤ × ℤ)
    (periodLength transverseLength parallelLength : ℕ)
    (hperiodLength : 0 < periodLength)
    (htransverseLength : 0 < transverseLength)
    (hparallelLength : 0 < parallelLength)
    (h12 : periodicLift periodLength = upperStaircase 0)
    (h23 : upperStaircase transverseLength = parallelReturn 0)
    (h34 : parallelReturn parallelLength = lowerStaircase transverseLength)
    (h41 : lowerStaircase 0 = periodicLift 0)
    (hperiodicLift : ∀ i < periodLength,
      |(periodicLift (i + 1)).1 - (periodicLift i).1| +
        |(periodicLift (i + 1)).2 - (periodicLift i).2| = 1)
    (hupperStaircase : ∀ i < transverseLength,
      |(upperStaircase (i + 1)).1 - (upperStaircase i).1| +
        |(upperStaircase (i + 1)).2 - (upperStaircase i).2| = 1)
    (hparallelReturn : ∀ i < parallelLength,
      |(parallelReturn (i + 1)).1 - (parallelReturn i).1| +
        |(parallelReturn (i + 1)).2 - (parallelReturn i).2| = 1)
    (hlowerStaircase : ∀ i < transverseLength,
      |(lowerStaircase (i + 1)).1 - (lowerStaircase i).1| +
        |(lowerStaircase (i + 1)).2 - (lowerStaircase i).2| = 1) :
    oneSidedPeriodicLiftClosure periodicLift upperStaircase parallelReturn lowerStaircase
        periodLength transverseLength parallelLength 0 = periodicLift 0 ∧
      oneSidedPeriodicLiftClosure periodicLift upperStaircase parallelReturn lowerStaircase
        periodLength transverseLength parallelLength
          (periodLength + 2 * transverseLength + parallelLength) = periodicLift 0 ∧
      ∀ j < periodLength + 2 * transverseLength + parallelLength,
        |(oneSidedPeriodicLiftClosure periodicLift upperStaircase parallelReturn lowerStaircase
            periodLength transverseLength parallelLength (j + 1)).1 -
            (oneSidedPeriodicLiftClosure periodicLift upperStaircase parallelReturn lowerStaircase
              periodLength transverseLength parallelLength j).1| +
          |(oneSidedPeriodicLiftClosure periodicLift upperStaircase parallelReturn lowerStaircase
            periodLength transverseLength parallelLength (j + 1)).2 -
            (oneSidedPeriodicLiftClosure periodicLift upperStaircase parallelReturn lowerStaircase
              periodLength transverseLength parallelLength j).2| = 1 :=
  NecSuf.KacWard.one_sided_four_segments_closed_steps_necSuf
    (fun P Q : ℤ × ℤ => |Q.1 - P.1| + |Q.2 - P.2| = 1)
    periodicLift upperStaircase parallelReturn lowerStaircase
    periodLength transverseLength parallelLength
    hperiodLength htransverseLength hparallelLength h12 h23 h34 h41
    hperiodicLift hupperStaircase hparallelReturn
    (fun i hi => by
      have h := hlowerStaircase i hi
      rw [abs_sub_comm (lowerStaircase i).1, abs_sub_comm (lowerStaircase i).2]
      exact h)

/-- `claim_one_sided_periodic_lift_closure_closed_unit_steps` を、実際の一側閉包について
必要十分版 `one_sided_closure_point_closed_unit_steps_necSuf` から導いたもの。
周期の並進は `periodicPlaneLift_translate`、横断階段の一歩は `iteratedTransverseStaircase_unit_step`、
平行階段の一歩の逆向きは `negatedParallelStaircaseStep_unit_negative`、始点と終点の値は定義が与える。 -/
theorem oneSidedClosurePoint_unit_steps_from_necSuf
    (m L : ℕ) [NeZero m] (base : ℤ → ℤ × ℤ) (wv wh k₀ : ℤ) (t c : ℕ)
    (hlift : ∀ k : ℤ,
      let u := periodicPlaneLift m base L wv wh (k + 1) - periodicPlaneLift m base L wv wh k
      u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0))
    (hn : 0 < L * wh.natAbs + L * wv.natAbs)
    (hb : 0 < t * (wh.natAbs + wv.natAbs)) (hc : 0 < c) :
    ∀ j < oneSidedClosureLength m L wv wh t c,
      let u := oneSidedClosurePoint m L base wv wh k₀ t c (j + 1) -
        oneSidedClosurePoint m L base wv wh k₀ t c j
      u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0) := by
  have hm : 0 < m := NeZero.pos m
  have htrans : 0 < wh.natAbs + wv.natAbs := by
    by_contra hz
    have hz' : wh.natAbs + wv.natAbs = 0 := by omega
    simp [hz'] at hb
  have hwind : (wh, wv) ≠ (0, 0) := by
    intro h
    have hh : wh = 0 := congrArg Prod.fst h
    have hv : wv = 0 := congrArg Prod.snd h
    simp [hh, hv] at hb
  have key := NecSuf.KacWard.one_sided_closure_point_closed_unit_steps_necSuf
    (fun u : ℤ × ℤ => u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0))
    (by rintro u (rfl | rfl | rfl | rfl) <;> simp)
    (periodicPlaneLift m base L wv wh) m (windingShift L wv wh)
    (periodicPlaneLift_translate m L hm base wv wh) hlift
    (iteratedTransverseStaircase wh wv) (t * (wh.natAbs + wv.natAbs)) (t • (wh, -wv))
    (fun B => by
      simp [iteratedTransverseStaircase, iteratedStaircase,
        windingTransverseStaircase, twoPhaseStaircase])
    (fun B => by
      simp [iteratedTransverseStaircase, iteratedStaircase, Nat.mul_div_cancel _ htrans,
        windingTransverseStaircase, twoPhaseStaircase])
    (fun B i => by
      rcases iteratedTransverseStaircase_unit_step wh wv B hwind i with h | h | h | h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inr h))
      · exact Or.inl h
      · exact Or.inr (Or.inr (Or.inl h)))
    (windingParallelStaircase L wh wv) (L * wh.natAbs + L * wv.natAbs) hn
    (windingParallelStaircase_zero L wh wv) (windingParallelStaircase_end L wh wv)
    (fun i hi => by
      rw [← negatedParallelStaircaseStep_difference]
      exact (negatedParallelStaircaseStep_unit_negative L wh wv i hi).1)
    k₀ c hm hb hc
  intro j hj
  change j < c * m + t * (wh.natAbs + wv.natAbs) +
    c * (L * wh.natAbs + L * wv.natAbs) + t * (wh.natAbs + wv.natAbs) at hj
  have h := key.2.2 j (by omega)
  simp only [oneSidedClosurePoint, oneSidedPeriodicLiftClosure, oneSidedFourSegmentPath,
    NecSuf.KacWard.oneSidedFourSegmentPath, oneSidedParallelReturn, windingShift,
    Nat.cast_zero, add_zero] at h ⊢
  exact h

end Ising2DLambda.KacWard
