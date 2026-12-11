/- 具体版が必要十分版の特殊化として得られることの導出。 -/
import Ising2DLambda.KacWard.SmoothingCyclicTurningInvarianceWalk
import Ising2DLambda.NecSuf.KacWard.SmoothingCyclicTurningInvarianceWalk
import Ising2DLambda.KacWard.CyclicTotalTurningFromNecSuf
import Ising2DLambda.KacWard.SmoothedCyclicTotalTurningFromNecSuf
import Ising2DLambda.KacWard.SmoothedSplitClosedWalksFromNecSuf
import Ising2DLambda.KacWard.SmoothingSplitWalkTurningSumFromNecSuf
import Ising2DLambda.KacWard.ClosedWalkPassesFromNecSuf

namespace Ising2DLambda.KacWard

open Finset Ising2DLambda.PartitionPolynomial

variable {L m : ℕ}

/-- 具体版 `cyclicTotalTurning_eq_sum_successor` を必要十分版 `cyclicTotalTurning_eq_sum_cyclicSuccessor_necSuf`
から導く（閉歩道の後続は巡回後続、循環総回転数は一歩の回転数についての必要十分版の循環総回転数）。 -/
theorem cyclicTotalTurning_eq_sum_successor_from_necSuf (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) :
    ∑ r : Fin (m + 1), stepTurning (γ r) (γ (closedWalkSuccessor r)) = cyclicTotalTurning γ hγ := by
  simp only [closedWalkSuccessor_from_necSuf]
  rw [cyclicTotalTurning_from_necSuf]
  exact Ising2DLambda.NecSuf.KacWard.cyclicTotalTurning_eq_sum_cyclicSuccessor_necSuf stepTurning γ

variable [NeZero L]

/-- 具体版 `edge_reconnection_turning_difference` を必要十分版 `reconnection_turning_difference_walk_necSuf`
から導く。辺を向き付き辺、方向を `ZMod 4` の方向番号、`π` を剰余への射影に取る。 -/
theorem edge_reconnection_turning_difference_from_necSuf {e e' f f' : OrientedEdge L}
    (hef : f ∈ nonbacktrackingSuccessors e) (he'f' : f' ∈ nonbacktrackingSuccessors e')
    (hef' : f' ∈ nonbacktrackingSuccessors e) (he'f : f ∈ nonbacktrackingSuccessors e') :
    (stepTurning e f + stepTurning e' f') - (stepTurning e f' + stepTurning e' f) = -4 ∨
      (stepTurning e f + stepTurning e' f') - (stepTurning e f' + stepTurning e' f) = 0 ∨
      (stepTurning e f + stepTurning e' f') - (stepTurning e f' + stepTurning e' f) = 4 :=
  Ising2DLambda.NecSuf.KacWard.reconnection_turning_difference_walk_necSuf
    (fun e f => f ∈ nonbacktrackingSuccessors e) stepTurning directionNumber
    (Int.castAddHom (ZMod 4))
    (fun D h => (ZMod.intCast_zmod_eq_zero_iff_dvd D 4).mp h)
    stepTurning_mem
    (fun e f hf => step_advances_direction e f hf) hef he'f' hef' he'f

/-- 具体版が必要十分版 `smoothing_cyclic_turning_invariance_walk_necSuf` の特殊化として得られること。
辺を向き付き辺、方向を `ZMod 4` の方向番号、`π` を剰余への射影に取る。 -/
theorem closedWalk_smoothing_cyclic_turning_invariance_from_necSuf
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) {k l : Fin (m + 1)}
    (hcross : indexPairCrossing γ hγ k l) :
    smoothedCyclicTotalTurning γ hγ k l = cyclicTotalTurning γ hγ := by
  rw [smoothedCyclicTotalTurning_from_necSuf, cyclicTotalTurning_from_necSuf]
  obtain ⟨hkl, hcr⟩ := hcross
  exact Ising2DLambda.NecSuf.KacWard.smoothing_cyclic_turning_invariance_walk_necSuf
    (fun e f => f ∈ nonbacktrackingSuccessors e) stepTurning directionNumber
    (Int.castAddHom (ZMod 4))
    (fun D h => (ZMod.intCast_zmod_eq_zero_iff_dvd D 4).mp h)
    stepTurning_mem
    (fun e f hf => step_advances_direction e f hf)
    γ hkl hcr.1 hcr.2.1
    (swappedExit_mem_nonbacktrackingSuccessors_from_necSuf hcr)
    (swappedExit_mem_nonbacktrackingSuccessors'_from_necSuf hcr) hcr.2.2.2.1 hcr.2.2.2.2.1

/-- 具体版 `closedWalk_smoothing_split_turning_sum` を、合わせる段（`smoothing_split_walk_turning_sum`）と
この主張の二つの導出の合成として得る。 -/
theorem closedWalk_smoothing_split_turning_sum_from_necSuf (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) {k l : Fin (m + 1)}
    (hcross : indexPairCrossing γ hγ k l) (hkl : k < l) :
    cyclicTotalTurning (smoothedSplitWalkA γ hγ k l) (smoothedSplitWalkA_closed γ hγ hcross hkl)
      + cyclicTotalTurning (smoothedSplitWalkB γ hγ k l)
          (smoothedSplitWalkB_closed γ hγ hcross hkl)
      = cyclicTotalTurning γ hγ := by
  rw [smoothing_split_walk_turning_sum_from_necSuf γ hγ hcross hkl,
    closedWalk_smoothing_cyclic_turning_invariance_from_necSuf γ hγ hcross]

end Ising2DLambda.KacWard
