/- 向き付き辺の集合へ必要十分版の標識付き対の入射判定と局所次数を適用する。
必要十分版の仮定「短い標識の付かない D の対は 𝒟₀ の対である」は、本文が引く
claim_nonzero_long_pair_reference（nonzeroLongPair_mem_referenceLongPairs）を二元集合で読んだものである。 -/
import Ising2DLambda.KacWard.TaggedSymmetricDifferenceDegree
import Ising2DLambda.KacWard.TaggedSymmetricDifferenceConcreteFromNecSuf
import Ising2DLambda.NecSuf.KacWard.TaggedSymmetricDifferenceDegree

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue
open scoped symmDiff

theorem taggedDifference_incident_iff_from_necSuf {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (e : OrientedEdge L) (q : Set (OrientedEdge L) × Bool) :
    let R : PerfectMatching (OrientedEdge L) :=
      ⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩
    (q ∈ (Ising2DLambda.NecSuf.KacWard.taggedEdges D (shortUnderlyingPairs t) ∆
      Ising2DLambda.NecSuf.KacWard.taggedEdges R ∅) ∧ e ∈ q.1) ↔
      let d := Ising2DLambda.NecSuf.KacWard.taggedPairAt D
        (shortUnderlyingPairs t) e
      let r := Ising2DLambda.NecSuf.KacWard.taggedPairAt R ∅ e
      d ≠ r ∧ (q = d ∨ q = r) := by
  exact Ising2DLambda.NecSuf.KacWard.taggedDifference_incident_iff
    D ⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩
    (shortUnderlyingPairs t) e q

/-- 非零項では、短い標識の付かない D の対は基準完全マッチング 𝒟₀ の対である
（claim_nonzero_long_pair_reference を昇順対から二元集合へ読み替える）。 -/
theorem taggedMatching_unlabelled_pair_mem_reference {L : ℕ} (z : Qbar)
    (s : SpinStructure) (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0) :
    ∀ q ∈ D.val, q ∉ shortUnderlyingPairs t → q ∈ referenceLongPairs L := by
  classical
  intro q hq hn
  obtain ⟨i, j, hij, hqij⟩ := D.property.1 q hq
  obtain ⟨p, hp, hip⟩ := matching_pair_cover D i
  have hpD : ({p.1, p.2} : Set (OrientedEdge L)) ∈ D.val :=
    (Finset.mem_filter.mp hp).2.2
  have hpi : i ∈ ({p.1, p.2} : Set (OrientedEdge L)) := by
    rcases hip with h | h <;> simp [h]
  have hqeq : q = ({p.1, p.2} : Set (OrientedEdge L)) :=
    (D.property.2 i).unique ⟨hq, by rw [hqij]; simp⟩ ⟨hpD, hpi⟩
  have hpt : p ∉ t := fun hpt => hn ⟨p, hpt, hqeq⟩
  have hpr := nonzeroLongPair_mem_referenceLongPairs z s D t hterm p
    (Finset.mem_sdiff.mpr ⟨hp, hpt⟩)
  rwa [hqeq]

theorem taggedDifference_local_degree_from_necSuf {L : ℕ} (z : Qbar)
    (s : SpinStructure) (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0)
    (e : OrientedEdge L) :
    let R : PerfectMatching (OrientedEdge L) :=
      ⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩
    let d := concreteTaggedPairAt D t e
    let r := concreteTaggedPairAt R ∅ e
    d = r ∨ (d ≠ r ∧ d.2 = true ∧ r.2 = false) := by
  dsimp only
  rw [concreteTaggedPairAt_eq_necSuf, concreteTaggedPairAt_eq_necSuf, shortUnderlyingPairs_empty]
  exact Ising2DLambda.NecSuf.KacWard.taggedDifference_local_degree D
    ⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩
    (shortUnderlyingPairs t) (taggedMatching_unlabelled_pair_mem_reference z s D t hterm) e

end Ising2DLambda.KacWard
