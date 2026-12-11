/-
「対称差に接する点は短い標識の対に属する点に限る」の具体版が必要十分版の特殊化として得られることの導出。
必要十分版 `taggedDifference_active_iff_short` を、非零項の D、基準完全マッチング 𝒟₀、
短い標識の二元集合 `shortUnderlyingPairs t` へ適用する。
-/
import Ising2DLambda.KacWard.TaggedSymmetricDifferenceActiveVertices
import Ising2DLambda.KacWard.TaggedSymmetricDifferenceDegreeFromNecSuf
import Ising2DLambda.NecSuf.KacWard.TaggedSymmetricDifferenceActiveVertices

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue
open scoped symmDiff

theorem taggedDifference_active_iff_short_from_necSuf {L : ℕ} (z : Qbar)
    (s : SpinStructure) (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0)
    (e : OrientedEdge L) :
    e ∈ concreteTaggedActiveVertices D t ↔
        ({e, perfectMatchingMate D e} : Set (OrientedEdge L)) ∈ shortUnderlyingPairs t := by
  classical
  change (∃ q ∈ concreteTaggedDifference D t, e ∈ q.1) ↔ _
  have hmate : perfectMatchingMate D e =
      Ising2DLambda.NecSuf.AlgebraicEigenvalue.perfectMatchingMate D e :=
    perfectMatchingMate_eq_of_pair D e _
      (Ising2DLambda.NecSuf.AlgebraicEigenvalue.perfectMatchingMate_spec D e).1
      (Ising2DLambda.NecSuf.AlgebraicEigenvalue.perfectMatchingMate_spec D e).2
  rw [concreteTaggedDifference_eq_necSuf, hmate]
  exact Ising2DLambda.NecSuf.KacWard.taggedDifference_active_iff_short D
    ⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩
    (shortUnderlyingPairs t) (matchingOrientedPairs D) t
    (fun p hp => (Finset.mem_filter.mp hp).2.2) (matching_pair_cover D)
    (fun p hp => ⟨p, hp, rfl⟩) (nonzeroLongPair_mem_referenceLongPairs z s D t hterm) e

end Ising2DLambda.KacWard
