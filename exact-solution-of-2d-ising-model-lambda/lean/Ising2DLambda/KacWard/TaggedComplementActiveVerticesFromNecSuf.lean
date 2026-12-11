/-
「補辺の両向きはちょうど活動点である」の具体版が必要十分版の特殊化として得られることの導出。
必要十分版 `tagged_complement_iff_active_necSuf` を、台 = 辺、反転、昇順対 = matchingOrientedPairs D、
相手 = D の相手写像、T = 短い標識の二元集合、活動 = 対の比較による活動点（taggedActiveByLabels）へ適用する。
活動点と短い標識の同値は、本文が引く対称差の活動点の主張（その導出）と、対の比較による読み
（taggedActiveByLabels_eq_concreteTaggedActiveVertices）が与える。
-/
import Ising2DLambda.KacWard.TaggedComplementActiveVertices
import Ising2DLambda.KacWard.TaggedMatchingEvenComplementFromNecSuf
import Ising2DLambda.KacWard.TaggedSymmetricDifferenceActiveVerticesFromNecSuf
import Ising2DLambda.NecSuf.KacWard.TaggedComplementActiveVertices

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue

theorem taggedComplement_iff_active_from_necSuf {L : ℕ} (z : Qbar) (s : SpinStructure)
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0)
    (e : OrientedEdge L) :
    e.1 ∈ taggedComplementEdges D t ↔ e ∈ taggedActiveByLabels D t := by
  classical
  obtain ⟨hLong, _⟩ := taggedMatching_nonzero_term_support z s D t hterm
  exact Ising2DLambda.NecSuf.KacWard.tagged_complement_iff_active_necSuf
    (fun x : OrientedEdge L => x.1) reversal (matchingOrientedPairs D) t
    (taggedComplementEdges D t) (perfectMatchingMate D) (shortUnderlyingPairs t)
    (fun x => x ∈ taggedActiveByLabels D t) (fun _ => rfl)
    orientedEdge_same_base_or_reverse ht (matching_pair_cover D)
    (matchingOrientedPairs_disjoint_list D) hLong (taggedComplementEdges_mem_iff D t)
    (by
      intro p hp
      have hp' := (Finset.mem_filter.mp hp).2
      exact perfectMatchingMate_eq_of_pair D p.1 p.2 hp'.1.ne' hp'.2)
    (perfectMatchingMate_involutive D) (fun p hp => shortUnderlyingPairs_iff D t ht p hp)
    (fun x => by
      rw [taggedActiveByLabels_eq_concreteTaggedActiveVertices]
      exact taggedDifference_active_iff_short_from_necSuf z s D t hterm x) e

end Ising2DLambda.KacWard
