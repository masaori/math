/-
`claim_periodic_plane_lift_period_turning` を、実際の閉じた非後退辺列 `γ` の周期持ち上げについて述べる具体版。
本文の証明と同じ根拠を通る: 任意の一歩を元の辺の変位として読み
（`periodicPlaneLiftFromWalk_step_edgeDisplacement`）、
その変位を方向の単位ベクトルとして読み（`orientedEdgeLatticeStep_eq_directionUnitVector`）、
巡回移動（`cyclicShift_adjacent_integer_sum`）で基点を零へ戻し、隣接対ごとに
`claim_unit_step_direction_pair_turning`（`unitStep_stepTurning`）で一歩の回転数へ移して、
全体の回転数と循環総回転数の定義で閉じる。
-/
import Ising2DLambda.KacWard.PeriodicPlaneLiftStepDisplacement
import Ising2DLambda.KacWard.WalkBoundaryVertexTurnSum
import Ising2DLambda.KacWard.ProjectedWalkCyclicTotalTurning

namespace Ising2DLambda.KacWard

theorem unitStepDirection_directionUnitVector (d : ZMod 4) :
    unitStepDirection (directionUnitVector d) = d := by
  fin_cases d <;> decide

/-- `claim_periodic_plane_lift_period_turning`。実際の閉じた非後退辺列の周期持ち上げの
任意の一周期の循環隣接和は、その辺列の循環総回転数である。 -/
theorem periodicPlaneLiftFromWalk_periodTurning {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L) (hγ : closedNonbacktrackingWalk γ) (k₀ : ℤ) :
    cyclicAdjacentSum latticeStepTurning (m + 1)
        (fun j => periodicPlaneLiftFromWalk γ (k₀ + j + 1) -
          periodicPlaneLiftFromWalk γ (k₀ + j)) =
      cyclicTotalTurning γ hγ := by
  let γz : ZMod (m + 1) → OrientedEdge L := fun j => γ ⟨j.val, ZMod.val_lt j⟩
  let W : ℕ → ℤ × ℤ := fun j => periodicPlaneLiftFromWalk γ (k₀ + j)
  -- 任意の一歩は辺 `γ_{[k₀+j]}` の変位で（`claim_periodic_plane_lift_step_displacement`）、
  -- その方向の単位ベクトルである
  have hu (j : ℕ) : W (j + 1) - W j =
      directionUnitVector (directionNumber (γz ((j : ZMod (m + 1)) + (k₀ : ZMod (m + 1))))) := by
    have h := periodicPlaneLiftFromWalk_step_edgeDisplacement γ hγ (k₀ + j)
    rw [← orientedEdgeLatticeStep_eq_directionUnitVector]
    have hk : ((k₀ + (j : ℤ) : ℤ) : ZMod (m + 1)) =
        (j : ZMod (m + 1)) + (k₀ : ZMod (m + 1)) := by
      push_cast
      ring
    rw [← hk]
    simpa [W, Nat.cast_add, add_assoc] using h
  let D : ZMod (m + 1) → ℤ × ℤ := fun i => directionUnitVector (directionNumber (γz i))
  -- 循環する隣接辺対は非後退なので、各対で回転表が一致する（`claim_unit_step_direction_pair_turning`）
  have hpair (j : Fin (m + 1)) :
      stepTurning (γ j) (γ (finRotate (m + 1) j)) =
        latticeStepTurning (directionUnitVector (directionNumber (γ j)))
          (directionUnitVector (directionNumber (γ (finRotate (m + 1) j)))) :=
    unitStep_stepTurning _ _ (closedNonbacktrackingWalk_finRotate_successor γ hγ j) _ _
      (directionUnitVector_unit _) (directionUnitVector_unit _)
      (unitStepDirection_directionUnitVector _).symm (unitStepDirection_directionUnitVector _).symm
  calc
    _ = cyclicAdjacentSum latticeStepTurning (m + 1) (fun j => W (j + 1) - W j) := by
      congr 1
      funext j
      simp only [W, Nat.cast_add, Nat.cast_one, add_assoc]
    _ = cyclicAdjacentSum latticeStepTurning (m + 1)
        (fun j : ℕ => D ((j : ZMod (m + 1)) + (k₀ : ZMod (m + 1)))) := by
      congr 1
      funext j
      exact hu j
    _ = ∑ j : ZMod (m + 1), latticeStepTurning (D (j + (k₀ : ZMod (m + 1))))
        (D ((j + 1) + (k₀ : ZMod (m + 1)))) :=
      cyclicAdjacentSum_zmod latticeStepTurning (m + 1)
        (fun j => D (j + (k₀ : ZMod (m + 1))))
    _ = ∑ j : ZMod (m + 1), latticeStepTurning (D j) (D (j + 1)) :=
      cyclicShift_adjacent_integer_sum (k₀ : ZMod (m + 1))
        (fun i j => latticeStepTurning (D i) (D j))
    _ = ∑ j : Fin (m + 1), stepTurning (γ j) (γ (finRotate (m + 1) j)) := by
      change ∑ j : Fin (m + 1), latticeStepTurning (D (show ZMod (m + 1) from j))
        (D ((show ZMod (m + 1) from j) + 1)) = _
      refine Finset.sum_congr rfl (fun j _ => ?_)
      rw [hpair j, finRotate_apply]
      rfl
    _ = cyclicTotalTurning γ hγ := by
      -- 最後以外の歩の和（`def_total_turning`）と閉じ目の一歩（`def_cyclic_total_turning`）に分ける
      rw [cyclicTotalTurning_eq, edgeSequenceTotalTurning_eq, Fin.sum_univ_castSucc, finRotate_last]
      simp only [finRotate_castSucc_eq_succ]

end Ising2DLambda.KacWard
