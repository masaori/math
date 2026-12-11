/- 具体版が必要十分版の特殊化として得られることの導出。 -/
import Ising2DLambda.KacWard.TaggedMatchingEvenComplement
import Ising2DLambda.NecSuf.KacWard.TaggedMatchingEvenComplement

namespace Ising2DLambda.KacWard

open Finset Ising2DLambda.AlgebraicEigenvalue Ising2DLambda.FisherZero
  Ising2DLambda.PartitionPolynomial

/-- The generic partition statement specializes to oriented edges and their sources. -/
theorem taggedMatching_local_pair_unique_from_necSuf {L : ℕ} (z : Qbar)
    (s : SpinStructure) (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0)
    (v : Vertex L) (h : OrientedEdge L) :
    (h.1 ∈ taggedComplementEdges D t ∧ orientedSource h = v) ↔
      ∃! p : OrientedEdge L × OrientedEdge L,
        p ∈ t ∧ orientedSource p.1 = v ∧ (h = p.1 ∨ h = p.2) := by
  classical
  obtain ⟨hLong, hShort⟩ := taggedMatching_nonzero_term_support z s D t hterm
  exact Ising2DLambda.NecSuf.KacWard.local_pair_unique_of_partition
    t Prod.fst Prod.snd orientedSource
    (fun h => h.1 ∈ taggedComplementEdges D t)
    (fun h => complement_iff_short_endpoint D t ht hLong h)
    (fun p hp => (hShort p hp).1.symm)
    (by
      intro p hp q hq x hxp hxq
      have hxp' : x ∈ [p.1, p.2] := by rcases hxp with rfl | rfl <;> simp
      have hxq' : x ∈ [q.1, q.2] := by rcases hxq with rfl | rfl <;> simp
      exact matchingOrientedPairs_disjoint D (ht hp) (ht hq) hxp' hxq')
    v h

/-- The concrete statement is obtained from the endpoint partition argument. -/
theorem taggedMatching_mate_outside_complement_from_necSuf {L : ℕ} (z : Qbar)
    (s : SpinStructure) (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0)
    (h : OrientedEdge L) (hh : h.1 ∉ taggedComplementEdges D t) :
    perfectMatchingMate D h = reversal h := by
  classical
  obtain ⟨hLong, _⟩ := taggedMatching_nonzero_term_support z s D t hterm
  exact Ising2DLambda.NecSuf.KacWard.mate_outside_selected_eq_reverse
    (matchingOrientedPairs D) t Prod.fst Prod.snd
    (perfectMatchingMate D) reversal
    (fun k => k.1 ∈ taggedComplementEdges D t)
    (matching_pair_cover D)
    (by
      intro p hp
      have hp' := (Finset.mem_filter.mp hp).2
      exact perfectMatchingMate_eq_of_pair D p.1 p.2 hp'.1.ne' hp'.2)
    (perfectMatchingMate_involutive D) reversal_involutive
    (by
      intro p hpt
      exact ⟨(complement_iff_short_endpoint D t ht hLong p.1).2
        ⟨p, hpt, Or.inl rfl⟩,
        (complement_iff_short_endpoint D t ht hLong p.2).2
        ⟨p, hpt, Or.inr rfl⟩⟩)
    hLong h hh

/-- 完全マッチングの昇順対による全体の和の分割（具体版の同名の補助補題と同じ証明）。 -/
private theorem matching_sum_by_pairs_for_derivation {J : Type*} [Fintype J] [LinearOrder J]
    (D : PerfectMatching J) (f : J → ℕ) :
    (∑ x : J, f x) =
      ∑ p ∈ matchingOrientedPairs D, (f p.1 + f p.2) := by
  classical
  let pairSet : J × J → Finset J := fun p => {p.1, p.2}
  have hdisj : (↑(matchingOrientedPairs D) : Set (J × J)).PairwiseDisjoint pairSet := by
    intro p hp q hq hpq
    apply Finset.disjoint_left.mpr
    intro x hxp hxq
    have hpq' := matchingOrientedPairs_disjoint D hp hq
      (by simpa [pairSet] using hxp) (by simpa [pairSet] using hxq)
    exact hpq hpq'
  have hcover : (matchingOrientedPairs D).biUnion pairSet = Finset.univ := by
    ext x
    simp only [Finset.mem_biUnion, Finset.mem_univ, iff_true]
    obtain ⟨p, hp, hx⟩ := matching_pair_cover D x
    refine ⟨p, hp, ?_⟩
    rcases hx with rfl | rfl <;> simp [pairSet]
  calc
    (∑ x : J, f x) = ∑ x ∈ (matchingOrientedPairs D).biUnion pairSet, f x := by
      rw [hcover]
    _ = ∑ p ∈ matchingOrientedPairs D, ∑ x ∈ pairSet p, f x :=
      Finset.sum_biUnion hdisj
    _ = ∑ p ∈ matchingOrientedPairs D, (f p.1 + f p.2) := by
      apply Finset.sum_congr rfl
      intro p hp
      have hlt := (Finset.mem_filter.mp hp).2.1
      simp [pairSet, hlt.ne]

/-- `claim_tagged_matching_even_complement`: 各頂点の接続数を向き付き辺の和に書き、
昇順対による分割と各対の寄与の偶数性を必要十分版 `even_of_pair_contributions` へ渡す。 -/
theorem taggedMatching_even_complement_from_necSuf {L : ℕ} (z : Qbar) (s : SpinStructure)
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0) :
    IsEvenEdgeSubset L (taggedComplementEdges D t) := by
  classical
  obtain ⟨hLong, hShort⟩ := taggedMatching_nonzero_term_support z s D t hterm
  intro v
  rw [incidence_as_oriented_sum]
  let weight : OrientedEdge L → ℕ := fun h =>
    if h.1 ∈ taggedComplementEdges D t ∧ orientedSource h = v then 1 else 0
  refine Ising2DLambda.NecSuf.KacWard.even_of_pair_contributions
    (matchingOrientedPairs D) Prod.fst Prod.snd weight
    (matching_sum_by_pairs_for_derivation D weight) ?_
  intro p hp
  by_cases hpt : p ∈ t
  · have hp₁ : p.1.1 ∈ taggedComplementEdges D t :=
      (complement_iff_short_endpoint D t ht hLong p.1).2 ⟨p, hpt, Or.inl rfl⟩
    have hp₂ : p.2.1 ∈ taggedComplementEdges D t :=
      (complement_iff_short_endpoint D t ht hLong p.2).2 ⟨p, hpt, Or.inr rfl⟩
    have hs := (hShort p hpt).1
    by_cases hv : orientedSource p.1 = v
    · simp [weight, hp₁, hp₂, hs, hv]
    · simp [weight, hp₁, hp₂, hs, hv]
  · have hpl : p ∈ matchingOrientedPairs D \ t :=
      Finset.mem_sdiff.mpr ⟨hp, hpt⟩
    have hrev := hLong p hpl
    have hp₁ : p.1.1 ∉ taggedComplementEdges D t := by
      intro hP
      exact (Finset.mem_filter.mp hP).2 ⟨p, hpl, rfl, by simp [hrev, reversal]⟩
    have hp₂ : p.2.1 ∉ taggedComplementEdges D t := by
      simpa [hrev, reversal] using hp₁
    simp [weight, hp₁, hp₂]

end Ising2DLambda.KacWard
