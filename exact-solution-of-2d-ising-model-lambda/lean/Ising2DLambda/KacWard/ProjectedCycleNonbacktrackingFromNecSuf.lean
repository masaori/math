/- 反転した第一色の辺列が非後退であることの具体版が、必要十分版の交互閉路の計算の特殊化であることの導出。 -/
import Ising2DLambda.KacWard.ProjectedCycleNonbacktracking
import Ising2DLambda.KacWard.ProjectedClosedEdgeCycleFromNecSuf
import Ising2DLambda.NecSuf.KacWard.ProjectedCycleNonbacktracking

namespace Ising2DLambda.KacWard

open Finset Ising2DLambda.AlgebraicEigenvalue
attribute [local instance] Classical.propDecidable

/-- The general alternating-cycle calculation specializes to actual oriented edges. -/
theorem taggedActive_projectedCycle_nonbacktracking_from_necSuf {L : ℕ} (z : Qbar)
    (s : SpinStructure) (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0)
    (i : {i : OrientedEdge L // i ∈
      Ising2DLambda.NecSuf.KacWard.activeVertices D
        ⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩
        (shortUnderlyingPairs t)}) :
    let τ := shortInvolution D t
    let υ := longInvolution D t
    let m := matchingPairComponentMinimum τ υ i
    let σ := matchingPairPermutation τ υ
    ∃ k : ℕ, 0 < k ∧
      reversal (finiteMapIterate σ (2 * k) m).val = reversal m.val ∧
      ∀ r : ℕ, r < k →
        reversal (finiteMapIterate σ (2 * (r + 1)) m).val ∈
          nonbacktrackingSuccessors
            (reversal (finiteMapIterate σ (2 * r) m).val) := by
  classical
  dsimp
  let τ := shortInvolution D t
  let υ := longInvolution D t
  let m := matchingPairComponentMinimum τ υ i
  let σ := matchingPairPermutation τ υ
  let C := matchingPairColor τ υ
  have hcomponent : m ∈ matchingPairComponent τ υ i :=
    matchingPairComponentMinimum_mem τ υ i
  have hbase : matchingPairComponentMinimum τ υ m = m :=
    matchingPairComponentMinimum_basepoint τ υ i m hcomponent
  have hm : m ∈ C := by
    change m ∈ finitePermutationOrbit (matchingPairStep τ υ)
      (matchingPairComponentMinimum τ υ m)
    rw [hbase]
    exact finitePermutationOrbit_self_mem _ m
  have hrev (j : _) : (υ.val j).val = reversal j.val := by
    change perfectMatchingMate
      (⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩ :
        PerfectMatching (OrientedEdge L)) j.val = _
    exact referenceLongMate_eq_reversal _
  have hflip (j : _) : σ j ∈ C ↔ j ∉ C := matchingPairSuccessor_color τ υ j
  have hsecond (j : _) (hj : j ∉ C) : σ j = υ.val j := by
    change matchingPairSuccessor τ υ j = υ.val j
    rw [matchingPairSuccessor, if_neg hj]
  have hfirst (j : _) (hj : j ∈ C) : σ j = τ.val j := by
    change matchingPairSuccessor τ υ j = τ.val j
    rw [matchingPairSuccessor, if_pos hj]
  obtain ⟨k, hk, hreturn, hsteps⟩ :=
    Ising2DLambda.NecSuf.KacWard.projectedCycle_nonbacktracking
      σ τ.val υ.val (fun j => j ∈ C) hflip hsecond hfirst υ.val
      υ.property.2 (fun _ => rfl)
      Subtype.val reversal (perfectMatchingMate D) orientedSource orientedTarget
      (fun a b => b ∈ nonbacktrackingSuccessors a)
      hrev (fun _ => rfl)
      (fun a b => by simp only [nonbacktrackingSuccessors, mem_filter, mem_univ, true_and])
      reversal_involutive orientedTarget_reversal (perfectMatchingMate_involutive D)
      (fun g f => (g, f) ∈ matchingOrientedPairs D)
      (fun e => by
        obtain ⟨p, hp, hcov⟩ := matching_pair_cover D e
        exact ⟨p.1, p.2, hp, hcov⟩)
      (fun g f hp => by
        have hp' := (Finset.mem_filter.mp hp).2
        exact perfectMatchingMate_eq_of_pair D g f hp'.1.ne' hp'.2)
      (fun S => S ∈ shortUnderlyingPairs t) (fun g f => (g, f) ∈ t)
      (fun g f hp => shortUnderlyingPairs_iff D t ht (g, f) hp)
      (fun j => (taggedDifference_active_iff_short z s D t hterm j.val).mp (by
        have h : j.val ∈ concreteTaggedActiveVertices D t := by
          rw [concreteTaggedActiveVertices_eq_activeVertices D t]
          exact j.property
        exact h))
      (fun g f h => taggedShortPair_successor z s D t hterm (g, f) h)
      (fun g f h => (taggedMatching_nonzero_term_support z s D t hterm).2 (g, f) h)
      m hm
  refine ⟨k, hk, ?_, ?_⟩
  · change reversal (σ^[2 * k] m).val = reversal m.val
    simpa only [hrev] using congrArg Subtype.val hreturn
  · intro r hr
    have h := hsteps r hr
    change (υ.val (finiteMapIterate σ (2 * (r + 1)) m)).val ∈
      nonbacktrackingSuccessors
        (υ.val (finiteMapIterate σ (2 * r) m)).val at h
    rwa [hrev, hrev] at h

end Ising2DLambda.KacWard
