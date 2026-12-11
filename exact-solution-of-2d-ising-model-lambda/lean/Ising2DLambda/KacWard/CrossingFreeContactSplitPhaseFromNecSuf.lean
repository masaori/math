/-
「接触点分割の回転位相は交差形式で更新される」（`claim_crossing_free_contact_split_phase`）と
「接触点分割の循環総回転数のずれは交換した二接続の回転数差に等しい」（`claim_contact_split_turning_update`）の
具体版が、必要十分版 `crossing_free_contact_split_phase_necSuf`・`contact_split_turning_update_necSuf` の
特殊化として得られることの記録。

添字の集合を `Fin (m + 1)`、辺を `γ`、巡回後続を `closedWalkSuccessor`、交換後の出辺を `smoothedExitEdge`、
接続の関係を非後退の後続、一歩の回転数を `stepTurning`、方向番号を `directionNumber`、軸を `directionAxis`、
方向差の回転数を `directionStepTurn 0`、位相の住処を `Qbar`、`s = −1` に取る。二本 `γ_A`・`γ_B` の位置から
添字への写像は `smoothedSplitIndexA`・`smoothedSplitIndexB`。
-/
import Ising2DLambda.KacWard.CrossingFreeContactSplitPhase
import Ising2DLambda.NecSuf.KacWard.CrossingFreeContactSplitPhase
import Ising2DLambda.NecSuf.KacWard.ContactSplitTurningUpdate

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial
open Ising2DLambda.AlgebraicEigenvalue

variable {L m : ℕ} [NeZero L]

/-- 方向番号による一歩の回転数は、方向番号の差だけで決まる。 -/
theorem directionStepTurn_eq_sub (d d' : ZMod 4) :
    directionStepTurn d d' = directionStepTurn 0 (d' - d) := by
  revert d d'
  unfold directionStepTurn
  decide

/-- 具体版 `crossing_free_contact_split_phase` が必要十分版の特殊化として得られること。 -/
theorem crossing_free_contact_split_phase_from_necSuf {z : Qbar} (hz4 : z ^ 4 = -1)
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) (hinj : Function.Injective fun r => (γ r).1)
    (hzero : closedWalkCrossingNumber γ hγ = 0)
    {k l : Fin (m + 1)} (hkl : k < l) (hcontact : orientedTarget (γ k) = orientedTarget (γ l)) :
    z ^ cyclicTotalTurning γ hγ =
      (-1 : Qbar) ^ (1 + evenEdgeChainIntersection L
          (closedWalkSupport (smoothedSplitWalkA γ hγ k l))
          (closedWalkSupport (smoothedSplitWalkB γ hγ k l))).val *
        z ^ (cyclicTotalTurning (smoothedSplitWalkA γ hγ k l)
              (contactSplitWalkA_closed γ hγ hinj hkl hcontact)
            + cyclicTotalTurning (smoothedSplitWalkB γ hγ k l)
              (contactSplitWalkB_closed γ hγ hinj hkl hcontact)) := by
  classical
  have hne : k ≠ l := ne_of_lt hkl
  have hA := contactSplitWalkA_closed γ hγ hinj hkl hcontact
  have hB := contactSplitWalkB_closed γ hγ hinj hkl hcontact
  have hz : z ≠ 0 := by
    intro h
    rw [h] at hz4
    norm_num at hz4
  have hturn1 : directionStepTurn 0 1 = 1 := by decide
  have hs : z ^ (4 * directionStepTurn 0 1) = -1 := by
    rw [hturn1, mul_one, show (4 : ℤ) = ((4 : ℕ) : ℤ) from rfl, zpow_natCast, hz4]
  have hexit_k : smoothedExitEdge γ k l k = γ (closedWalkSuccessor l) := by
    unfold smoothedExitEdge
    rw [if_pos rfl]
  have hexit_l : smoothedExitEdge γ k l l = γ (closedWalkSuccessor k) := by
    unfold smoothedExitEdge
    rw [if_neg (Ne.symm hne), if_pos rfl]
  have hI := closedWalkMutualCrossingNumber_eq_intersection
    (smoothedSplitWalkA γ hγ k l) hA (smoothedSplitWalkB γ hγ k l) hB
    (smoothedSplitWalkA_edge_injective γ hγ hinj hkl)
    (smoothedSplitWalkB_edge_injective γ hγ hinj hkl)
    (smoothedSplitWalks_edge_disjoint γ hγ hinj hkl)
  unfold closedWalkMutualCrossingNumber at hI
  exact Ising2DLambda.NecSuf.KacWard.crossing_free_contact_split_phase_necSuf hz
    (fun x => directionStepTurn 0 x) (by decide) (by decide) hs (by norm_num)
    directionAxis (by unfold directionAxis; decide) (by unfold directionAxis; decide)
    (fun x y => y ∈ nonbacktrackingSuccessors x) orientedTarget stepTurning directionNumber
    γ (smoothedExitEdge γ k l) closedWalkSuccessor hne hcontact
    hexit_k hexit_l (fun r hrk hrl => smoothedExitEdge_of_ne γ hrk hrl)
    (closedWalkPass_valid γ hγ)
    (contactSwappedExit_mem_nonbacktrackingSuccessors γ hγ hinj hcontact)
    (contactSwappedExit_mem_nonbacktrackingSuccessors γ hγ hinj hcontact.symm)
    (fun x y h => stepTurning_eq_zero_iff x y h)
    (fun x y h => (stepTurning_eq_directionStepTurn h).trans (directionStepTurn_eq_sub _ _))
    (pass_halfEdges_ne γ hγ)
    (fun d h1 h2 => hne (pass_shared_halfEdge_eq γ hγ hinj k l d hcontact h1 h2))
    (contact_vertex_passes γ hγ hinj hne hcontact)
    (fun r s hrs => crossing_free_no_index_pair_crossing γ hγ hzero hrs)
    (smoothingIndexBlockA γ hγ k l) (smoothingIndexBlockB γ hγ k l)
    (smoothingIndexBlocks_nonempty γ hγ hkl).1 (smoothingIndexBlocks_nonempty γ hγ hkl).2
    (fun _ hrA hrB => hrB hrA)
    (smoothedSplitWalkA γ hγ k l) closedWalkSuccessor (smoothedSplitIndexA k l)
    (smoothedSplitIndexA_injective hkl) (smoothedSplitIndexA_range γ hγ hkl) (fun _ => rfl)
    (smoothedSplitWalkA_successor γ hγ hkl)
    (smoothedSplitWalkB γ hγ k l) closedWalkSuccessor (smoothedSplitIndexB k l)
    (smoothedSplitIndexB_injective hkl) (smoothedSplitIndexB_range γ hγ hkl) (fun _ => rfl)
    (smoothedSplitWalkB_successor γ hγ hkl)
    _ _ _ (contact_split_walk_turning_update γ hγ hkl hA hB) _ hI

omit [NeZero L] in
/-- 具体版 `contact_split_walk_turning_update` が必要十分版 `contact_split_turning_update_necSuf` の
特殊化として得られること。区間の位置の次の添字が巡回後続であること、区間の末と先頭の添字、
位置から添字への写像の像を与える。 -/
theorem contact_split_walk_turning_update_from_necSuf (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) {k l : Fin (m + 1)} (hkl : k < l)
    (hA : closedNonbacktrackingWalk (smoothedSplitWalkA γ hγ k l))
    (hB : closedNonbacktrackingWalk (smoothedSplitWalkB γ hγ k l)) :
    cyclicTotalTurning (smoothedSplitWalkA γ hγ k l) hA
        + cyclicTotalTurning (smoothedSplitWalkB γ hγ k l) hB - cyclicTotalTurning γ hγ =
      (stepTurning (γ k) (γ (closedWalkSuccessor l)) + stepTurning (γ l) (γ (closedWalkSuccessor k)))
        - (stepTurning (γ k) (γ (closedWalkSuccessor k))
          + stepTurning (γ l) (γ (closedWalkSuccessor l))) := by
  classical
  have hne : k ≠ l := ne_of_lt hkl
  have hk : k.val < l.val := hkl
  have hl := l.isLt
  have hexit_k : smoothedExitEdge γ k l k = γ (closedWalkSuccessor l) := by
    unfold smoothedExitEdge
    rw [if_pos rfl]
  have hexit_l : smoothedExitEdge γ k l l = γ (closedWalkSuccessor k) := by
    unfold smoothedExitEdge
    rw [if_neg (Ne.symm hne), if_pos rfl]
  have hsucc_self (x : Fin (m + 1)) :
      closedWalkSuccessor x = ⟨(x.val + 1) % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩ := by
    have h := closedWalkSuccessor_mod (m := m) x.val
    rwa [show (⟨x.val % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩ : Fin (m + 1)) = x from
      Fin.ext (Nat.mod_eq_of_lt x.isLt)] at h
  have hstepA : ∀ j : Fin (l.val - k.val - 1),
      smoothedSplitIndexA k l j.succ = closedWalkSuccessor (smoothedSplitIndexA k l j.castSucc) := by
    intro j
    unfold smoothedSplitIndexA
    rw [closedWalkSuccessor_mod]
    apply Fin.ext
    simp only [Fin.val_succ, Fin.val_castSucc]
    rw [show k.val + 1 + (j.val + 1) = k.val + 1 + j.val + 1 by omega]
  have hlastA : smoothedSplitIndexA k l (Fin.last _) = l := by
    apply Fin.ext
    simp only [smoothedSplitIndexA, Fin.val_last]
    rw [show k.val + 1 + (l.val - k.val - 1) = l.val by omega]
    exact Nat.mod_eq_of_lt l.isLt
  have hfirstA : smoothedSplitIndexA k l 0 = closedWalkSuccessor k := by
    rw [hsucc_self]
    apply Fin.ext
    simp [smoothedSplitIndexA]
  have hstepB : ∀ j : Fin (m - l.val + k.val),
      smoothedSplitIndexB k l j.succ = closedWalkSuccessor (smoothedSplitIndexB k l j.castSucc) := by
    intro j
    unfold smoothedSplitIndexB
    rw [closedWalkSuccessor_mod]
    apply Fin.ext
    simp only [Fin.val_succ, Fin.val_castSucc]
    rw [show l.val + 1 + (j.val + 1) = l.val + 1 + j.val + 1 by omega]
  have hlastB : smoothedSplitIndexB k l (Fin.last _) = k := by
    apply Fin.ext
    simp only [smoothedSplitIndexB, Fin.val_last]
    rw [show l.val + 1 + (m - l.val + k.val) = (m + 1) + k.val by omega, Nat.add_mod_left]
    exact Nat.mod_eq_of_lt k.isLt
  have hfirstB : smoothedSplitIndexB k l 0 = closedWalkSuccessor l := by
    rw [hsucc_self]
    apply Fin.ext
    simp [smoothedSplitIndexB]
  rw [← cyclicTotalTurning_eq_sum_successor γ hγ]
  exact Ising2DLambda.NecSuf.KacWard.contact_split_turning_update_necSuf γ (smoothedExitEdge γ k l)
    stepTurning closedWalkSuccessor hne hexit_k hexit_l
    (fun r hrk hrl => smoothedExitEdge_of_ne γ hrk hrl)
    (Finset.univ.filter fun r => r ∈ smoothingIndexBlockA γ hγ k l)
    (smoothedSplitIndexA k l) (smoothedSplitIndexA_injective hkl) hstepA hlastA hfirstA
    (smoothedSplitIndexA_image γ hγ hkl)
    (smoothedSplitIndexB k l) (smoothedSplitIndexB_injective hkl) hstepB hlastB hfirstB
    (smoothedSplitIndexB_image γ hγ hkl)

end Ising2DLambda.KacWard
