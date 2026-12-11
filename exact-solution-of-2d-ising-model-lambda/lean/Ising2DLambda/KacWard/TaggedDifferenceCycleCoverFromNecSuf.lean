/-
具体版が必要十分版の特殊化として得られることの導出。

`claim_tagged_difference_cycle_cover` を、必要十分版 `tagged_difference_cycle_cover_necSuf` を
D・𝒟₀・短い標識の二元集合、具体版の活動点、その上の二つの相手写像（短い相手と長い相手）と色へ
適用して得る。標識付き対称差と活動点は、具体版の定義を必要十分版の定義へ書き換えて渡す。
-/
import Ising2DLambda.KacWard.TaggedDifferenceCycleCover
import Ising2DLambda.KacWard.TaggedSymmetricDifferenceConcreteFromNecSuf
import Ising2DLambda.NecSuf.KacWard.TaggedDifferenceCycleCover

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue
open scoped symmDiff
attribute [local instance] Classical.propDecidable

theorem taggedActive_cycleCover_from_necSuf {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) :
    let A := concreteTaggedActiveVertices D t
    (∀ i : {i : OrientedEdge L // i ∈ A}, i ∈ concreteAlternatingComponent D t i) ∧
    (∀ i j : {i : OrientedEdge L // i ∈ A},
      concreteAlternatingComponent D t i = concreteAlternatingComponent D t j ∨
        Disjoint (concreteAlternatingComponent D t i)
          (concreteAlternatingComponent D t j)) ∧
    (∀ q ∈ concreteTaggedDifference D t,
      ∀ i ∈ q.1, ∀ j ∈ q.1, i ≠ j →
        ∃ (ii jj : {k : OrientedEdge L // k ∈ A}),
          ii.1 = i ∧ jj.1 = j ∧ jj ∈ concreteAlternatingComponent D t ii ∧
            (concreteAlternatingSuccessor D t ii = jj ∨
              concreteAlternatingSuccessor D t jj = ii)) := by
  dsimp
  let R : PerfectMatching (OrientedEdge L) :=
    ⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩
  let τ := concreteShortInvolution D t
  let υ := concreteLongInvolution D t
  -- 具体版の活動点は、必要十分版の標識付き対称差に接する点である。
  have hA (i : OrientedEdge L) : i ∈ concreteTaggedActiveVertices D t ↔
      ∃ q ∈ Ising2DLambda.NecSuf.KacWard.taggedEdges D (shortUnderlyingPairs t) ∆
        Ising2DLambda.NecSuf.KacWard.taggedEdges R ∅, i ∈ q.1 := by
    change (∃ q ∈ concreteTaggedDifference D t, i ∈ q.1) ↔ _
    rw [concreteTaggedDifference_eq_necSuf]
  -- 二つの相手写像の制限は、活動点で元の相手と同じ値を取る。
  have hmate (M : PerfectMatching (OrientedEdge L)) (i : OrientedEdge L) :
      perfectMatchingMate M i =
        Ising2DLambda.NecSuf.AlgebraicEigenvalue.perfectMatchingMate M i :=
    perfectMatchingMate_eq_of_pair M i _
      (Ising2DLambda.NecSuf.AlgebraicEigenvalue.perfectMatchingMate_spec M i).1
      (Ising2DLambda.NecSuf.AlgebraicEigenvalue.perfectMatchingMate_spec M i).2
  have h := Ising2DLambda.NecSuf.KacWard.tagged_difference_cycle_cover_necSuf D R
    (shortUnderlyingPairs t) (concreteTaggedActiveVertices D t) hA τ.val υ.val
    (fun i => hmate D i.1) (fun i => hmate R i.1) τ.property.2 υ.property.2
    (fun j => j ∈ matchingPairColor τ υ)
    (matchingPairColor_alternates τ υ) (matchingPairSecondColor_alternates τ υ)
  refine ⟨h.1, h.2.1, ?_⟩
  intro q hq
  exact h.2.2 q (concreteTaggedDifference_eq_necSuf D t ▸ hq)

end Ising2DLambda.KacWard
