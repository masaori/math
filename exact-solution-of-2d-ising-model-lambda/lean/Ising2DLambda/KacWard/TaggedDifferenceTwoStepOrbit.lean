/-
活動点の二つの相手写像をそれぞれ制限し、自分自身を逆写像に持つ置換にする。
標識は活動点の定義に残るので、端点が同じ長短の対も区別される。
-/
import Ising2DLambda.KacWard.TaggedDifferenceActiveVertices
import Ising2DLambda.AlgebraicEigenvalue.FinitePermutationMinimalPeriod

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue

/-- Both matching mates preserve the active edges defined by the actual labels. -/
theorem concreteTaggedActiveVertices_mates {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (i : OrientedEdge L) (hi : i ∈ concreteTaggedActiveVertices D t) :
    perfectMatchingMate D i ∈ concreteTaggedActiveVertices D t ∧
      perfectMatchingMate
        (⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩ :
          PerfectMatching (OrientedEdge L)) i ∈ concreteTaggedActiveVertices D t := by
  exact taggedDifference_active_mates D t i hi

/-- The short matching mate on the concretely labelled active edges. -/
noncomputable def taggedConcreteShortMate {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) :
    Equiv.Perm {i : OrientedEdge L // i ∈ concreteTaggedActiveVertices D t} where
  toFun i := ⟨perfectMatchingMate D i.1,
    (concreteTaggedActiveVertices_mates D t i.1 i.2).1⟩
  invFun i := ⟨perfectMatchingMate D i.1,
    (concreteTaggedActiveVertices_mates D t i.1 i.2).1⟩
  left_inv i := Subtype.ext (perfectMatchingMate_involutive D i.1)
  right_inv i := Subtype.ext (perfectMatchingMate_involutive D i.1)

/-- The reference long matching mate on the same concrete active edges. -/
noncomputable def taggedConcreteLongMate {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) :
    Equiv.Perm {i : OrientedEdge L // i ∈ concreteTaggedActiveVertices D t} where
  toFun i := ⟨perfectMatchingMate
    (⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩ :
      PerfectMatching (OrientedEdge L)) i.1,
    (concreteTaggedActiveVertices_mates D t i.1 i.2).2⟩
  invFun i := ⟨perfectMatchingMate
    (⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩ :
      PerfectMatching (OrientedEdge L)) i.1,
    (concreteTaggedActiveVertices_mates D t i.1 i.2).2⟩
  left_inv i := Subtype.ext (perfectMatchingMate_involutive
    (⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩ :
      PerfectMatching (OrientedEdge L)) i.1)
  right_inv i := Subtype.ext (perfectMatchingMate_involutive
    (⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩ :
      PerfectMatching (OrientedEdge L)) i.1)

end Ising2DLambda.KacWard
