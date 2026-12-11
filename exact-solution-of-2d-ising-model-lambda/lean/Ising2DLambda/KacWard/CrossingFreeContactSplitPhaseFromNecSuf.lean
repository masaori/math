/-
「接触点分割の回転位相は交差形式で更新される」（`claim_crossing_free_contact_split_phase`）の具体版が、
必要十分版 `crossing_free_contact_split_phase_necSuf` の特殊化として得られることの記録。
位相の住処を `Qbar`、`s = −1`、一歩の回転数を `directionStepTurn 0`（方向番号の差による回転数）、
軸を `directionAxis`、方向番号を接触頂点の四つの辺の方向番号に取り、和の等式・混合横断数・交差形式は
具体版の各段（`contact_split_walk_turning_update`・`contact_split_mutual_crossing_eq_index`・
`contact_split_index_mutual_crossing_eq_indicator`・`closedWalkMutualCrossingNumber_eq_intersection`）で与える。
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

/-- 具体版が必要十分版の特殊化として得られること。 -/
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
  obtain ⟨d1, d2, d3, d4, d5, d6⟩ := contact_halfEdge_directions_ne γ hγ hinj hne hcontact
  have hupdate := contact_split_walk_turning_update γ hγ hkl hA hB
  have hkk : stepTurning (γ k) (γ (closedWalkSuccessor k)) = directionStepTurn
      (directionNumber (γ k)) (directionNumber (γ (closedWalkSuccessor k))) :=
    stepTurning_eq_directionStepTurn (closedWalkPass_valid γ hγ k)
  have hll : stepTurning (γ l) (γ (closedWalkSuccessor l)) = directionStepTurn
      (directionNumber (γ l)) (directionNumber (γ (closedWalkSuccessor l))) :=
    stepTurning_eq_directionStepTurn (closedWalkPass_valid γ hγ l)
  rw [hkk, hll,
    stepTurning_eq_directionStepTurn
      (contactSwappedExit_mem_nonbacktrackingSuccessors γ hγ hinj hcontact),
    stepTurning_eq_directionStepTurn
      (contactSwappedExit_mem_nonbacktrackingSuccessors γ hγ hinj hcontact.symm),
    directionStepTurn_eq_sub (directionNumber (γ k)),
    directionStepTurn_eq_sub (directionNumber (γ l)),
    directionStepTurn_eq_sub (directionNumber (γ k)),
    directionStepTurn_eq_sub (directionNumber (γ l))] at hupdate
  have hc := (contact_split_mutual_crossing_eq_index γ hγ hinj hkl hcontact hA hB).trans
    (contact_split_index_mutual_crossing_eq_indicator γ hγ hinj hzero hkl hcontact)
  exact Ising2DLambda.NecSuf.KacWard.crossing_free_contact_split_phase_necSuf hz
    (fun x => directionStepTurn 0 x) (by decide) (by decide) hs (by norm_num)
    directionAxis (by unfold directionAxis; decide) (by unfold directionAxis; decide)
    _ _ _ _ d1 d2 d3 d4 d5 d6 (contact_not_straight_straight γ hγ hzero hne hcontact)
    _ _ _ hupdate _ hc _
    (closedWalkMutualCrossingNumber_eq_intersection
      (smoothedSplitWalkA γ hγ k l) hA (smoothedSplitWalkB γ hγ k l) hB
      (smoothedSplitWalkA_edge_injective γ hγ hinj hkl)
      (smoothedSplitWalkB_edge_injective γ hγ hinj hkl)
      (smoothedSplitWalks_edge_disjoint γ hγ hinj hkl))

/-- 添字 `Fin (m + 1)` の値の列を、本文の添字 `1, …, m + 1` の自然数の列として読む（範囲の外は 0）。 -/
def finIndexToIoc {m : ℕ} (f : Fin (m + 1) → ℤ) (n : ℕ) : ℤ :=
  if h : n - 1 < m + 1 then f ⟨n - 1, h⟩ else 0

/-- `Fin (m + 1)` 上の和は、本文の添字 `Ioc 0 (m + 1)` 上の和に等しい。 -/
theorem sum_fin_eq_sum_Ioc_finIndexToIoc {m : ℕ} (f : Fin (m + 1) → ℤ) :
    ∑ r : Fin (m + 1), f r = ∑ n ∈ Finset.Ioc 0 (m + 1), finIndexToIoc f n := by
  refine Finset.sum_bij' (fun r _ => r.val + 1)
    (fun n hn => ⟨n - 1, by simp only [Finset.mem_Ioc] at hn; omega⟩) ?_ ?_ ?_ ?_ ?_
  · intro r _
    simp only [Finset.mem_Ioc]
    omega
  · intro n _
    exact Finset.mem_univ _
  · intro r _
    apply Fin.ext
    simp
  · intro n hn
    simp only [Finset.mem_Ioc] at hn
    simp only
    omega
  · intro r _
    have h : r.val + 1 - 1 < m + 1 := by omega
    simp only [finIndexToIoc, dif_pos h]
    congr 1

omit [NeZero L] in
/-- `claim_contact_split_turning_update` を実際の二本へ当てたもの（`contact_split_walk_turning_update`）を、
必要十分版 `two_point_sum_difference_necSuf` から導く。更新前の列を元の歩道の一歩の回転数、
更新後の列を交換した出辺による一歩の回転数とし、本文の添字 `1, …, m + 1` の自然数の列として渡す。 -/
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
  let updated : Fin (m + 1) → ℤ := fun r => stepTurning (γ r) (smoothedExitEdge γ k l r)
  let old : Fin (m + 1) → ℤ := fun r => stepTurning (γ r) (γ (closedWalkSuccessor r))
  have hexit_k : smoothedExitEdge γ k l k = γ (closedWalkSuccessor l) := by
    unfold smoothedExitEdge
    rw [if_pos rfl]
  have hexit_l : smoothedExitEdge γ k l l = γ (closedWalkSuccessor k) := by
    unfold smoothedExitEdge
    rw [if_neg (Ne.symm hne), if_pos rfl]
  have hk : k.val + 1 ∈ Finset.Ioc 0 (m + 1) := by
    simp only [Finset.mem_Ioc]
    omega
  have hl : l.val + 1 ∈ Finset.Ioc 0 (m + 1) := by
    simp only [Finset.mem_Ioc]
    omega
  have hkl' : k.val + 1 ≠ l.val + 1 := by
    intro h
    exact hne (Fin.ext (by omega))
  have hother : ∀ n ∈ Finset.Ioc 0 (m + 1), n ≠ k.val + 1 → n ≠ l.val + 1 →
      finIndexToIoc updated n = finIndexToIoc old n := by
    intro n hn hnk hnl
    simp only [Finset.mem_Ioc] at hn
    have h : n - 1 < m + 1 := by omega
    have hrk : (⟨n - 1, h⟩ : Fin (m + 1)) ≠ k := fun he => hnk (by
      have := congrArg Fin.val he
      simp only at this
      omega)
    have hrl : (⟨n - 1, h⟩ : Fin (m + 1)) ≠ l := fun he => hnl (by
      have := congrArg Fin.val he
      simp only at this
      omega)
    simp only [finIndexToIoc, dif_pos h, updated, old]
    rw [smoothedExitEdge_of_ne γ hrk hrl]
  have hval (f : Fin (m + 1) → ℤ) (r : Fin (m + 1)) : finIndexToIoc f (r.val + 1) = f r := by
    have h : r.val + 1 - 1 < m + 1 := by omega
    simp only [finIndexToIoc, dif_pos h]
    congr 1
  calc cyclicTotalTurning (smoothedSplitWalkA γ hγ k l) hA
        + cyclicTotalTurning (smoothedSplitWalkB γ hγ k l) hB - cyclicTotalTurning γ hγ
      = ∑ r : Fin (m + 1), updated r - ∑ r : Fin (m + 1), old r := by
        rw [contactSplitWalkA_cyclicTotalTurning γ hγ hkl hA,
          contactSplitWalkB_cyclicTotalTurning γ hγ hkl hB, Finset.sum_add_sum_compl,
          cyclicTotalTurning_eq_sum_successor γ hγ]
    _ = ∑ n ∈ Finset.Ioc 0 (m + 1), finIndexToIoc updated n
          - ∑ n ∈ Finset.Ioc 0 (m + 1), finIndexToIoc old n := by
        rw [sum_fin_eq_sum_Ioc_finIndexToIoc, sum_fin_eq_sum_Ioc_finIndexToIoc]
    _ = (finIndexToIoc updated (k.val + 1) + finIndexToIoc updated (l.val + 1))
          - (finIndexToIoc old (k.val + 1) + finIndexToIoc old (l.val + 1)) :=
        Ising2DLambda.NecSuf.KacWard.two_point_sum_difference_necSuf
          (finIndexToIoc old) (finIndexToIoc updated) (m + 1) (k.val + 1) (l.val + 1)
          hk hl hkl' hother
    _ = (stepTurning (γ k) (γ (closedWalkSuccessor l)) + stepTurning (γ l) (γ (closedWalkSuccessor k)))
          - (stepTurning (γ k) (γ (closedWalkSuccessor k))
            + stepTurning (γ l) (γ (closedWalkSuccessor l))) := by
        rw [hval, hval, hval, hval]
        simp only [updated, old]
        rw [hexit_k, hexit_l]

end Ising2DLambda.KacWard
