import Ising2DLambda.KacWard.TaggedDifferenceTwoStepOrbit
import Ising2DLambda.AlgebraicEigenvalue.MatchingPairOrbitSeparation
import Ising2DLambda.AlgebraicEigenvalue.MatchingPairComponent
import Ising2DLambda.AlgebraicEigenvalue.MatchingPairPermutation

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue
attribute [local instance] Classical.propDecidable

/-- The short mate restricted to the active edges of the concrete tagged difference. -/
noncomputable def concreteShortInvolution {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) :
    FixedPointFreeInvolution {i : OrientedEdge L // i ∈ concreteTaggedActiveVertices D t} :=
  ⟨taggedConcreteShortMate D t,
    (fun i h => perfectMatchingMate_ne D i.1 (congrArg Subtype.val h)),
    (fun i => Subtype.ext (perfectMatchingMate_involutive D i.1))⟩

/-- The reference mate restricted to the same concretely active edges. -/
noncomputable def concreteLongInvolution {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) :
    FixedPointFreeInvolution {i : OrientedEdge L // i ∈ concreteTaggedActiveVertices D t} :=
  ⟨taggedConcreteLongMate D t,
    (fun i h => perfectMatchingMate_ne
      (⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩ :
        PerfectMatching (OrientedEdge L)) i.1 (congrArg Subtype.val h)),
    (fun i => Subtype.ext (perfectMatchingMate_involutive
      (⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩ :
        PerfectMatching (OrientedEdge L)) i.1))⟩

/-- The concrete alternating cycle through an active oriented edge. -/
noncomputable def concreteAlternatingComponent {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (i : {i : OrientedEdge L // i ∈ concreteTaggedActiveVertices D t}) :
    Set {i : OrientedEdge L // i ∈ concreteTaggedActiveVertices D t} :=
  matchingPairComponent (concreteShortInvolution D t) (concreteLongInvolution D t) i

/-- The successor permutation around the concrete alternating cycles. -/
noncomputable def concreteAlternatingSuccessor {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) :
    Equiv.Perm {i : OrientedEdge L // i ∈ concreteTaggedActiveVertices D t} :=
  matchingPairPermutation (concreteShortInvolution D t) (concreteLongInvolution D t)

end Ising2DLambda.KacWard
