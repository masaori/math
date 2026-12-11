import Ising2DLambda.KacWard.TaggedSymmetricDifferenceDegree
import Ising2DLambda.NecSuf.KacWard.TaggedDifferenceActiveVertices

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue
open scoped symmDiff

theorem concreteTaggedPairAt_eq_necSuf {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (e : OrientedEdge L) :
    concreteTaggedPairAt D t e =
      Ising2DLambda.NecSuf.KacWard.taggedPairAt D (shortUnderlyingPairs t) e := by
  rfl

theorem concreteTaggedDifference_eq_necSuf {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) :
    concreteTaggedDifference D t =
      Ising2DLambda.NecSuf.KacWard.taggedEdges D (shortUnderlyingPairs t) ∆
        Ising2DLambda.NecSuf.KacWard.taggedEdges
          (⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩ :
            PerfectMatching (OrientedEdge L)) ∅ := by
  classical
  ext q
  simp [concreteTaggedDifference, concreteTaggedPairs,
    concreteReferenceTaggedPairs, Ising2DLambda.NecSuf.KacWard.taggedEdges]

theorem concreteTaggedActiveVertices_eq_necSuf {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) :
    concreteTaggedActiveVertices D t =
      Ising2DLambda.NecSuf.KacWard.activeVertices D
        (⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩ :
          PerfectMatching (OrientedEdge L)) (shortUnderlyingPairs t) := by
  classical
  ext e
  change (∃ q ∈ concreteTaggedDifference D t, e ∈ q.1) ↔
    ∃ q ∈ Ising2DLambda.NecSuf.KacWard.taggedEdges D (shortUnderlyingPairs t) ∆
      Ising2DLambda.NecSuf.KacWard.taggedEdges
        (⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩ :
          PerfectMatching (OrientedEdge L)) ∅, e ∈ q.1
  rw [concreteTaggedDifference_eq_necSuf]

end Ising2DLambda.KacWard
