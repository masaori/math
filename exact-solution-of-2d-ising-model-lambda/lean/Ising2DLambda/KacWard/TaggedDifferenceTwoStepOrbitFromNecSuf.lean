/- 必要十分版 `activeMate` を非零項の D と基準長マッチングの相手写像へ適用し、活動点への
   二つの相手写像の制限を置換として得る導出。活動点を保つことは必要十分版 `activeVertices_mates` が与える。
   具体版の制限 taggedConcreteShortMate・taggedConcreteLongMate は、具体版の活動点と必要十分版の活動点の
   等式（concreteTaggedActiveVertices_eq_necSuf）で移した必要十分版の制限に等しい。 -/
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
    (fun i hi => (Ising2DLambda.NecSuf.KacWard.activeVertices_mates D
      ⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩
      (shortUnderlyingPairs t) i hi).1)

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
    (fun i hi => (Ising2DLambda.NecSuf.KacWard.activeVertices_mates D
      ⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩
      (shortUnderlyingPairs t) i hi).2)

/-- 具体版の短い相手の制限は、活動点の等式で移した必要十分版の制限である。 -/
theorem taggedConcreteShortMate_eq_from_necSuf {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) :
    taggedConcreteShortMate D t =
      (Equiv.setCongr (concreteTaggedActiveVertices_eq_necSuf D t)).symm.permCongr
        (taggedActiveShortMate D t) := by
  ext i
  rfl

/-- 具体版の長い相手の制限は、活動点の等式で移した必要十分版の制限である。 -/
theorem taggedConcreteLongMate_eq_from_necSuf {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) :
    taggedConcreteLongMate D t =
      (Equiv.setCongr (concreteTaggedActiveVertices_eq_necSuf D t)).symm.permCongr
        (taggedActiveLongMate D t) := by
  ext i
  rfl

end Ising2DLambda.KacWard
