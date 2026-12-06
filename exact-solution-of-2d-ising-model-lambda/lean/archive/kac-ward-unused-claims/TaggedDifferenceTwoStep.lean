import Ising2DLambda.KacWard.TaggedDifferenceTwoStepOrbit
import Ising2DLambda.AlgebraicEigenvalue.FinitePermutationPositiveReturn

namespace Ising2DLambda.KacWard

/-- One short step followed by one reference long step. -/
noncomputable def taggedConcreteTwoStep {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) :
    Equiv.Perm {i : OrientedEdge L // i ∈ concreteTaggedActiveVertices D t} :=
  (taggedConcreteShortMate D t).trans (taggedConcreteLongMate D t)

theorem taggedConcreteTwoStep_apply {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (i : {i : OrientedEdge L // i ∈ concreteTaggedActiveVertices D t}) :
    (taggedConcreteTwoStep D t i).1 = perfectMatchingMate
      (⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩ :
        PerfectMatching (OrientedEdge L)) (perfectMatchingMate D i.1) := rfl

theorem taggedConcreteTwoStep_periodic {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (i : {i : OrientedEdge L // i ∈ concreteTaggedActiveVertices D t}) :
    ∃ n : ℕ, 0 < n ∧ (taggedConcreteTwoStep D t)^[n] i = i := by
  classical
  simpa only [finiteMapIterate] using
    finitePermutation_positive_return (taggedConcreteTwoStep D t) i

end Ising2DLambda.KacWard
