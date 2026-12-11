/-
補辺についての三つの主張（偶部分グラフ・局所的な短い対の一意性・非選択辺の相手は反転辺）の具体版が
必要十分版の特殊化として得られることの導出。台 = 辺、反転、昇順対 = matchingOrientedPairs D、
始点 = orientedSource と取る。非零項の支持（長い対は反転対、短い対の二辺は同じ始点）は
taggedMatching_nonzero_term_support が与える。
-/
import Ising2DLambda.KacWard.TaggedMatchingEvenComplement
import Ising2DLambda.NecSuf.KacWard.TaggedMatchingEvenComplement

namespace Ising2DLambda.KacWard

open Finset Ising2DLambda.AlgebraicEigenvalue Ising2DLambda.FisherZero
  Ising2DLambda.PartitionPolynomial

/-- 一つの辺の向き付き辺は二つで、互いに反転である。 -/
theorem orientedEdge_same_base_or_reverse {L : ℕ} (x y : OrientedEdge L) (h : x.1 = y.1) :
    x = y ∨ x = reversal y := by
  rcases x with ⟨e, false | true⟩ <;> rcases y with ⟨e', false | true⟩ <;>
    change e = e' at h <;> subst e' <;> simp [reversal]

/-- 補辺の定義の読み替え。 -/
theorem taggedComplementEdges_mem_iff {L : ℕ} (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) (b : Edge L) :
    b ∈ taggedComplementEdges D t ↔
      ¬ ∃ p ∈ matchingOrientedPairs D \ t, p.1.1 = b ∧ p.2.1 = b := by
  simp [taggedComplementEdges]

theorem matchingOrientedPairs_disjoint_list {L : ℕ} (D : PerfectMatching (OrientedEdge L)) :
    ∀ p ∈ matchingOrientedPairs D, ∀ q ∈ matchingOrientedPairs D, ∀ x,
      x ∈ [p.1, p.2] → x ∈ [q.1, q.2] → p = q :=
  fun _ hp _ hq _ hxp hxq => matchingOrientedPairs_disjoint D hp hq hxp hxq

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
  exact Ising2DLambda.NecSuf.KacWard.tagged_local_pair_unique_necSuf
    (fun x : OrientedEdge L => x.1) reversal (matchingOrientedPairs D) t
    (taggedComplementEdges D t) orientedSource (fun _ => rfl)
    orientedEdge_same_base_or_reverse ht (matching_pair_cover D)
    (matchingOrientedPairs_disjoint_list D) hLong (fun p hp => (hShort p hp).1)
    (taggedComplementEdges_mem_iff D t) v h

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
  exact Ising2DLambda.NecSuf.KacWard.tagged_mate_outside_complement_necSuf
    (fun x : OrientedEdge L => x.1) reversal (matchingOrientedPairs D) t
    (taggedComplementEdges D t) (perfectMatchingMate D) (fun _ => rfl)
    orientedEdge_same_base_or_reverse ht (matching_pair_cover D)
    (matchingOrientedPairs_disjoint_list D) hLong (taggedComplementEdges_mem_iff D t)
    (by
      intro p hp
      have hp' := (Finset.mem_filter.mp hp).2
      exact perfectMatchingMate_eq_of_pair D p.1 p.2 hp'.1.ne' hp'.2)
    (perfectMatchingMate_involutive D) reversal_involutive h hh

/-- `claim_tagged_matching_even_complement`: 各頂点の接続数を向き付き辺の和に書き
（incidence_as_oriented_sum）、必要十分版 `tagged_even_complement_necSuf` を適用する。 -/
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
  convert Ising2DLambda.NecSuf.KacWard.tagged_even_complement_necSuf
    (fun x : OrientedEdge L => x.1) reversal (matchingOrientedPairs D) t
    (taggedComplementEdges D t) orientedSource v (fun _ => rfl)
    orientedEdge_same_base_or_reverse ht (matching_pair_cover D)
    (matchingOrientedPairs_disjoint_list D)
    (fun p hp => (Finset.mem_filter.mp hp).2.1.ne) hLong (fun p hp => (hShort p hp).1)
    (taggedComplementEdges_mem_iff D t)

end Ising2DLambda.KacWard
