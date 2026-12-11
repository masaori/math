/-
具体版が必要十分版の特殊化として得られることの導出。

`claim_tagged_difference_cycle_cover` を、活動点の上の二つの相手写像（短い相手と長い相手）へ
必要十分版 `alternatingCycle_cover`・`alternatingCycle_pair_step` を適用して得る。
対の端点が二つの相手のどちらかで結ばれることは必要十分版 `tagged_difference_pair_endpoints_necSuf` を
同じ D・𝒟₀・短い標識の二元集合へ適用して得る。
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
  let A := concreteTaggedActiveVertices D t
  let τ := concreteShortInvolution D t
  let υ := concreteLongInvolution D t
  -- 被覆・一致か交わらないこと・二つの相手が同じ成分に在ることは、必要十分版
  -- `alternatingCycle_cover` を二つの相手写像へ適用して得る。
  obtain ⟨hself, hdisj, hmates⟩ := Ising2DLambda.NecSuf.KacWard.alternatingCycle_cover
    τ.val υ.val τ.property.2 υ.property.2
  -- 相手の対が後続写像の一方向の一歩であることは、必要十分版 `alternatingCycle_pair_step` を
  -- 色 `matchingPairColor τ υ` と二つの色反転へ適用して得る。
  have hstep := Ising2DLambda.NecSuf.KacWard.alternatingCycle_pair_step
    τ.val υ.val (fun j => j ∈ matchingPairColor τ υ) τ.property.2 υ.property.2
    (matchingPairColor_alternates τ υ) (matchingPairSecondColor_alternates τ υ)
  refine ⟨hself, hdisj, ?_⟩
  intro q hq i hi j hj hne
  -- 対の二端は、i と二つの相手のどちらかで結ばれる（必要十分版 `tagged_difference_pair_endpoints_necSuf`）。
  have hmate (M : PerfectMatching (OrientedEdge L)) :
      Ising2DLambda.NecSuf.AlgebraicEigenvalue.perfectMatchingMate M i =
        perfectMatchingMate M i :=
    (perfectMatchingMate_eq_of_pair M i _
      (Ising2DLambda.NecSuf.AlgebraicEigenvalue.perfectMatchingMate_spec M i).1
      (Ising2DLambda.NecSuf.AlgebraicEigenvalue.perfectMatchingMate_spec M i).2).symm
  have hpair :
      (j = i ∨ j = perfectMatchingMate D i) ∨
        (j = i ∨ j = perfectMatchingMate R i) := by
    have h := Ising2DLambda.NecSuf.KacWard.tagged_difference_pair_endpoints_necSuf D R
      (shortUnderlyingPairs t) q (concreteTaggedDifference_eq_necSuf D t ▸ hq) i j hi hj
    rwa [hmate D, hmate R] at h
  let ii : {k : OrientedEdge L // k ∈ A} := ⟨i, ⟨q, hq, hi⟩⟩
  let jj : {k : OrientedEdge L // k ∈ A} := ⟨j, ⟨q, hq, hj⟩⟩
  refine ⟨ii, jj, rfl, rfl, ?_, ?_⟩
  · rcases hpair with hd | hr
    · rcases hd with h | h
      · have hsub : jj = ii := Subtype.ext h
        rw [hsub]
        exact hself ii
      · have hsub : jj = τ.val ii := Subtype.ext h
        rw [hsub]
        exact (hmates ii).1
    · rcases hr with h | h
      · have hsub : jj = ii := Subtype.ext h
        rw [hsub]
        exact hself ii
      · have hsub : jj = υ.val ii := Subtype.ext h
        rw [hsub]
        exact (hmates ii).2
  · rcases hpair with hd | hr
    · rcases hd with h | h
      · exact False.elim (hne h.symm)
      · have hsub : jj = τ.val ii := Subtype.ext h
        rw [hsub]
        exact (hstep ii).1
    · rcases hr with h | h
      · exact False.elim (hne h.symm)
      · have hsub : jj = υ.val ii := Subtype.ext h
        rw [hsub]
        exact (hstep ii).2

end Ising2DLambda.KacWard
