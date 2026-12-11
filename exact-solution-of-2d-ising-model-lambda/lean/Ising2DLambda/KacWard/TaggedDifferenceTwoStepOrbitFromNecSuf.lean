/- 必要十分版 `activeMate` を非零項の D と基準長マッチングの相手写像へ適用し、活動点への
   二つの相手写像の制限を置換として得る導出。具体版は同じ写像を具体版の活動点
   concreteTaggedActiveVertices の上に置く（taggedConcreteShortMate・taggedConcreteLongMate）。 -/
import Ising2DLambda.KacWard.TaggedDifferenceTwoStepOrbit
import Ising2DLambda.KacWard.TaggedDifferenceActiveVerticesFromNecSuf
import Ising2DLambda.NecSuf.KacWard.TaggedDifferenceTwoStepOrbit

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue

noncomputable def taggedActiveShortMate {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) :
    Equiv.Perm {i : OrientedEdge L // i ∈
      Ising2DLambda.NecSuf.KacWard.activeVertices D
        ⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩
        (shortUnderlyingPairs t)} :=
  Ising2DLambda.NecSuf.KacWard.activeMate D
    ⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩
    (shortUnderlyingPairs t) D
    (fun i hi => (taggedDifference_active_mates_from_necSuf D t i hi).1)

noncomputable def taggedActiveLongMate {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) :
    Equiv.Perm {i : OrientedEdge L // i ∈
      Ising2DLambda.NecSuf.KacWard.activeVertices D
        ⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩
        (shortUnderlyingPairs t)} :=
  Ising2DLambda.NecSuf.KacWard.activeMate D
    ⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩
    (shortUnderlyingPairs t)
    ⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩
    (fun i hi => (taggedDifference_active_mates_from_necSuf D t i hi).2)

end Ising2DLambda.KacWard
