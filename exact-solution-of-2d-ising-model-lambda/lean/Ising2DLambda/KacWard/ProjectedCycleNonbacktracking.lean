import Ising2DLambda.KacWard.ProjectedClosedEdgeCycle
import Ising2DLambda.KacWard.TaggedShortPairSuccessor
import Ising2DLambda.KacWard.TaggedSymmetricDifferenceActiveVertices

namespace Ising2DLambda.KacWard

open Finset Ising2DLambda.AlgebraicEigenvalue

/-- 本文 `claim_projected_edge_cycle_nonbacktracking` の証明の最後の段落を、活動点 `e` とその `D` の相手について
    述べた補助定理: `m_D(e) ∈ Next(ι(e))`。

    本文の段との対応:
    1. `claim_tagged_symmetric_difference_active_vertices` により、`e` を含む `D` の唯一の対の標識は短い（`hshort`）。
    2. その対を昇順対 `p ∈ T` として取る（`matching_pair_cover`、`def_tagged_symmetric_difference`）。
       `claim_perfect_matching_involution` により相手の相手は自分なので、`{p.1, p.2} = {e, m_D(e)}`（`hset`）。
    3. `p = (e, m_D(e))` なら `claim_tagged_short_pair_successor`。
    4. `p = (m_D(e), e)` なら、`claim_tagged_matching_nonzero_support` の始点の共有と相異を、
       `claim_terminal_matrix_entries`（`tgt(ι(e)) = src(e)` と、`claim_reversal_is_involution` による
       `ι(ι(e)) = e`）と `def_nonbacktracking_successors` で読む。 -/
theorem taggedActive_shortMate_mem_nonbacktrackingSuccessors {L : ℕ} (z : Qbar) (s : SpinStructure)
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0)
    (e : OrientedEdge L)
    (he : e ∈ concreteTaggedActiveVertices D t) :
    perfectMatchingMate D e ∈ nonbacktrackingSuccessors (reversal e) := by
  classical
  -- 本文の段 1。
  have hshort := (taggedDifference_active_iff_short z s D t hterm e).mp he
  -- 本文の段 2。
  obtain ⟨p, hp, hcover⟩ := matching_pair_cover D e
  have hp' := (Finset.mem_filter.mp hp).2
  have hmate : perfectMatchingMate D p.1 = p.2 :=
    perfectMatchingMate_eq_of_pair D p.1 p.2 hp'.1.ne' hp'.2
  have hset : ({p.1, p.2} : Set (OrientedEdge L)) =
      {e, perfectMatchingMate D e} := by
    rcases hcover with rfl | rfl
    · rw [hmate]
    · have hback : perfectMatchingMate D p.2 = p.1 := by
        rw [← hmate]
        exact perfectMatchingMate_involutive D p.1
      rw [hback, Set.pair_comm]
  have hpt : p ∈ t := (shortUnderlyingPairs_iff D t ht p hp).mp (hset ▸ hshort)
  rcases hcover with rfl | rfl
  · -- 本文の段 3: 対の順序が (e, 相手) なら `claim_tagged_short_pair_successor` そのもの。
    rw [hmate]
    exact taggedShortPair_successor z s D t hterm p hpt
  · -- 本文の段 4: 順序が逆なら、`claim_tagged_matching_nonzero_support` の始点の共有と相異を
    -- `claim_terminal_matrix_entries` の端点計算で読む。
    have hlocal := (taggedMatching_nonzero_term_support z s D t hterm).2 p hpt
    apply (mem_nonbacktrackingSuccessors_reversal p.2 (perfectMatchingMate D p.2)).2
    have hback : perfectMatchingMate D p.2 = p.1 := by
      rw [← hmate]
      exact perfectMatchingMate_involutive D p.1
    rw [hback]
    exact ⟨hlocal.1.symm, hp'.1.ne⟩

attribute [local instance] Classical.propDecidable

/-- 本文 `claim_projected_edge_cycle_nonbacktracking`: `w_r := ι(e_r)`（`e_r = c(2r)`）について `w_k = w_0` であり、
    各 `r < k` で `w_{r+1} ∈ Next(w_r)` である。

    本文の段との対応:
    1. `w_k = ι(e_k) = ι(e_0) = w_0`（`claim_projected_edge_cycle_closure` の帰還等式）。
    2. `claim_matching_pair_permutation` の置換 `σ`。`def_matching_pair_component_minimum` と
       `claim_matching_pair_component_basepoint` により `m` を含む合併の最小元は `m` 自身で、
       `def_finite_permutation_orbit` の零回の反復と `def_matching_pair_coloring` により `c(0) = m` は第一色。
       `claim_matching_pair_successor_color` と `claim_finite_map_iterate_add` による帰納法で `c(2r)` は第一色。
    3. `def_matching_pair_successor` により、第一色の `c(2r)` の短い相手は `σ(c(2r)) = c(2r+1)`。
    4. `w_{r+1} = ι(c(2r+2)) = ι(ι(c(2r+1)))`（`claim_projected_edge_cycle_closure`）`= c(2r+1)`
       （`claim_reversal_is_involution`）。
    5. 活動点 `c(2r)` の短い相手について、上の補助定理（本文の最後の段落）で `c(2r+1) ∈ Next(ι(c(2r)))`。

    Lean は段 1 の帰還等式を `refine` の中で使い、段 4 を段 5 の後に置く。 -/
theorem taggedActive_projectedCycle_nonbacktracking {L : ℕ} (z : Qbar)
    (s : SpinStructure) (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0)
    (i : {i : OrientedEdge L // i ∈ concreteTaggedActiveVertices D t}) :
    let τ := concreteShortInvolution D t
    let υ := concreteLongInvolution D t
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
  let τ := concreteShortInvolution D t
  let υ := concreteLongInvolution D t
  let m := matchingPairComponentMinimum τ υ i
  let σ := matchingPairPermutation τ υ
  let C := matchingPairColor τ υ
  -- 本文の段 1・段 4 が使う `claim_projected_edge_cycle_closure`。
  obtain ⟨k, hk, hreturn, hlong⟩ := taggedActive_projectedClosedEdgeCycle D t i
  -- 本文の段 2: m を含む合併の最小元は m 自身で、c(0) = m は第一色。
  have hcomponent : m ∈ matchingPairComponent τ υ i :=
    matchingPairComponentMinimum_mem τ υ i
  have hbase : matchingPairComponentMinimum τ υ m = m :=
    matchingPairComponentMinimum_basepoint τ υ i m hcomponent
  have hm : m ∈ C := by
    change m ∈ finitePermutationOrbit (matchingPairStep τ υ)
      (matchingPairComponentMinimum τ υ m)
    rw [hbase]
    -- 本文の段 2: `def_finite_permutation_orbit` の零回の反復。
    exact ⟨0, Or.inl rfl⟩
  -- 本文の段 2: 色の反転と、偶数番目の帰納法。
  have hflip (j : _) : σ j ∈ C ↔ j ∉ C := matchingPairSuccessor_color τ υ j
  have heven (r : ℕ) : finiteMapIterate σ (2 * r) m ∈ C := by
    induction r with
    | zero => simpa [finiteMapIterate, C] using hm
    | succ r ih =>
      let j := finiteMapIterate σ (2 * r) m
      have hodd : σ j ∉ C := by
        intro h
        exact (hflip j).mp h ih
      have hnext : σ (σ j) ∈ C := (hflip (σ j)).mpr hodd
      have hindex : 2 * (r + 1) = 2 + 2 * r := by omega
      rw [hindex, finiteMapIterate_add]
      exact hnext
  refine ⟨k, hk, congrArg (fun j => reversal j.val) hreturn, ?_⟩
  intro r hr
  -- 本文の段 3: 第一色の c(2r) の短い相手は c(2r+1)。
  let e := finiteMapIterate σ (2 * r) m
  let f := finiteMapIterate σ (2 * r + 1) m
  have hshort : τ.val e = f := by
    have hstep : σ e = f := by
      change σ (finiteMapIterate σ (2 * r) m) = finiteMapIterate σ (2 * r + 1) m
      rw [show 2 * r + 1 = 1 + 2 * r by omega, finiteMapIterate_add]
      rfl
    calc
      τ.val e = σ e := by
        -- 本文の段 3: `def_matching_pair_successor` により、第一色の点では短い相手を取る。
        change τ.val e = matchingPairSuccessor τ υ e
        rw [matchingPairSuccessor, if_pos (heven r)]
      _ = f := hstep
  have hmate : perfectMatchingMate D e.val = f.val := congrArg Subtype.val hshort
  -- 本文の段 5。
  have hnext := taggedActive_shortMate_mem_nonbacktrackingSuccessors z s D t ht hterm e.val e.property
  rw [hmate] at hnext
  -- 本文の段 4: w_{r+1} = ι(ι(c(2r+1))) = c(2r+1)。
  have hrev : reversal (finiteMapIterate σ (2 * (r + 1)) m).val = f.val := by
    rw [hlong r hr, reversal_involutive]
  rw [hrev]
  exact hnext

end Ising2DLambda.KacWard
