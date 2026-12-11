/- 向き付き辺の集合へ必要十分版の標識付き対の入射判定と局所次数を適用する。
局所次数の必要十分版へは、D の昇順対 matchingOrientedPairs D とその被覆、短い標識の二元集合、
本文が引く claim_nonzero_long_pair_reference（nonzeroLongPair_mem_referenceLongPairs）を渡す。 -/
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
    (q ∈ concreteTaggedDifference D t ∧ e ∈ q.1) ↔
      let d := concreteTaggedPairAt D t e
      let r := concreteTaggedPairAt R ∅ e
      d ≠ r ∧ (q = d ∨ q = r) := by
  dsimp only
  rw [concreteTaggedDifference_eq_necSuf, concreteTaggedPairAt_eq_necSuf,
    concreteTaggedPairAt_eq_necSuf, shortUnderlyingPairs_empty]
  exact Ising2DLambda.NecSuf.KacWard.taggedDifference_incident_iff
    D ⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩
    (shortUnderlyingPairs t) e q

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
  classical
  dsimp only
  rw [concreteTaggedPairAt_eq_necSuf, concreteTaggedPairAt_eq_necSuf, shortUnderlyingPairs_empty]
  exact Ising2DLambda.NecSuf.KacWard.taggedDifference_local_degree D
    ⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩
    (shortUnderlyingPairs t) (matchingOrientedPairs D) t
    (fun p hp => (Finset.mem_filter.mp hp).2.2) (matching_pair_cover D)
    (fun p hp => ⟨p, hp, rfl⟩) (nonzeroLongPair_mem_referenceLongPairs z s D t hterm) e

end Ising2DLambda.KacWard
