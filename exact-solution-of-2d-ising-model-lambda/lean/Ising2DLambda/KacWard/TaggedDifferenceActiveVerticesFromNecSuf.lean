/- 「活動点の二つの相手は活動点である」の具体版が必要十分版の特殊化として得られることの導出。
具体版の活動点を必要十分版の活動点へ書き換え（concreteTaggedActiveVertices_eq_necSuf）、
必要十分版 `activeVertices_mates` を基準のマッチングと短い印の対の集合へ適用する。 -/
import Ising2DLambda.KacWard.TaggedDifferenceActiveVertices
import Ising2DLambda.KacWard.TaggedSymmetricDifferenceConcreteFromNecSuf
import Ising2DLambda.NecSuf.KacWard.TaggedDifferenceActiveVertices

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue
open scoped symmDiff

theorem taggedDifference_active_mates_from_necSuf {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (i : OrientedEdge L)
    (hi : i ∈ concreteTaggedActiveVertices D t) :
    perfectMatchingMate D i ∈ concreteTaggedActiveVertices D t ∧
    perfectMatchingMate
      (⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩ :
        PerfectMatching (OrientedEdge L)) i ∈
      concreteTaggedActiveVertices D t := by
  -- 具体版の相手と必要十分版の相手は、どちらも `i` を含む対の他方の端点である。
  have hmate (M : PerfectMatching (OrientedEdge L)) :
      perfectMatchingMate M i =
        Ising2DLambda.NecSuf.AlgebraicEigenvalue.perfectMatchingMate M i :=
    perfectMatchingMate_eq_of_pair M i _
      (Ising2DLambda.NecSuf.AlgebraicEigenvalue.perfectMatchingMate_spec M i).1
      (Ising2DLambda.NecSuf.AlgebraicEigenvalue.perfectMatchingMate_spec M i).2
  rw [concreteTaggedActiveVertices_eq_necSuf] at hi ⊢
  rw [hmate, hmate]
  exact Ising2DLambda.NecSuf.KacWard.activeVertices_mates D
    ⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩
    (shortUnderlyingPairs t) i hi

end Ising2DLambda.KacWard
