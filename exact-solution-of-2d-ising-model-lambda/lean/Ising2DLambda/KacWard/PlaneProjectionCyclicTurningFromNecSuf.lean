import Ising2DLambda.KacWard.DirectionSequenceFromNecSuf
import Ising2DLambda.KacWard.ProjectedWalkCyclicTotalTurning
import Ising2DLambda.NecSuf.KacWard.PlaneProjectionCyclicTurning

namespace Ising2DLambda.KacWard

open Ising2DLambda.NecSuf.KacWard

/-- `claim_plane_projection_cyclic_turning` を必要十分版から導いたもの。循環総回転数を隣接対の和に開き、
隣接対ごとの一致（`claim_unit_step_direction_pair_turning`）を内部和と閉じ目へ移す。 -/
theorem planeProjection_cyclicTurning_from_necSuf (L : ℕ) [NeZero L] (m : ℕ) (W : ℕ → ℤ × ℤ)
    (hunit : ∀ j < m + 1, let u := W (j + 1) - W j
      u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0))
    (hΓ : closedNonbacktrackingWalk
      (planeUnitPathTorusProjection L (m + 1) (fun i : Fin (m + 1 + 1) => W i.val))) :
    cyclicTotalTurning _ hΓ =
      cyclicAdjacentSum latticeStepTurning (m + 1) (fun j => W (j + 1) - W j) := by
  let u : ℕ → ℤ × ℤ := fun j => W (j + 1) - W j
  let E : ℕ → OrientedEdge L := fun j => projectedUnitStep L (W j) (u j)
  have hterm (j k : ℕ) (hj : j < m + 1) (hk : k < m + 1)
      (hf : E k ∈ nonbacktrackingSuccessors (E j)) :
      stepTurning (E j) (E k) = latticeStepTurning (u j) (u k) :=
    unitStep_stepTurning (E j) (E k) hf (u j) (u k) (hunit j hj) (hunit k hk)
      (projectedUnitStep_direction L (W j) (u j)) (projectedUnitStep_direction L (W k) (u k))
  have hsum : cyclicTotalTurning _ hΓ = cyclicAdjacentSum stepTurning (m + 1) E := by
    rw [cyclicTotalTurning_eq, edgeSequenceTotalTurning_eq]
    unfold cyclicAdjacentSum
    simp only [Nat.add_sub_cancel]
    rw [← Fin.sum_univ_eq_sum_range (fun s => stepTurning (E s) (E (s + 1))) m]
    rfl
  rw [hsum, cyclicAdjacentSum_eq_necSuf, cyclicAdjacentSum_eq_necSuf]
  apply cyclicAdjacentSum_transport_necSuf _ _ _ _ (m + 1)
  · intro j hj
    exact hterm j (j + 1) (by omega) (by omega) (hΓ.1 ⟨j, by omega⟩)
  · exact hterm m 0 (by omega) (by omega) hΓ.2

end Ising2DLambda.KacWard
