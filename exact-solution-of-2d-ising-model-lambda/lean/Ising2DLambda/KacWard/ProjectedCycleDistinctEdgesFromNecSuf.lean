/-
具体版が必要十分版の特殊化として得られることの導出。

置換を交互閉路の一歩 `matchingPairPermutation`、第二の対合を長い対の対合、色を第一色、
射影を「反転した向き付き辺の台の辺」に取る。一歩で色が入れ替わること・第二の対合で色が
入れ替わること・同じ台の辺を持つ二点は等しいか第二の対合で移り合うことを渡して、必要十分版
`projectedCycle_edges_injective` を適用する。具体版の最小正周期 `finitePermutationMinimalPeriod` と
反復 `finiteMapIterate` は、必要十分版の `finiteInjectiveMinimalPeriod` と `σ^[n]` に定義から一致する。
-/
import Ising2DLambda.KacWard.ProjectedCycleDistinctEdges
import Ising2DLambda.NecSuf.KacWard.ProjectedCycleDistinctEdges

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue
attribute [local instance] Classical.propDecidable

/-- 台の辺が等しい二つの向き付き辺は、等しいか互いの反転である。 -/
theorem orientedEdge_eq_or_reversal_of_same_edge {L : ℕ}
    (e f : OrientedEdge L) (h : e.1 = f.1) :
    e = f ∨ e = reversal f := by
  rcases e with ⟨edge, direction⟩
  rcases f with ⟨other, otherDirection⟩
  cases h
  cases direction <;> cases otherDirection <;>
    simp [reversal]

/-- `claim_projected_cycle_distinct_edges` を必要十分版から導く。 -/
theorem taggedActive_projectedCycle_distinctEdges_from_necSuf {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (i : {i : OrientedEdge L // i ∈ concreteTaggedActiveVertices D t}) :
    let τ := concreteShortInvolution D t
    let υ := concreteLongInvolution D t
    let m := matchingPairComponentMinimum τ υ i
    let σ := matchingPairPermutation τ υ
    let k := finitePermutationMinimalPeriod σ m / 2
    ∀ r s : ℕ, r < k → s < k →
      (reversal (finiteMapIterate σ (2 * r) m).val).1 =
        (reversal (finiteMapIterate σ (2 * s) m).val).1 → r = s := by
  dsimp only
  let τ := concreteShortInvolution D t
  let υ := concreteLongInvolution D t
  let m := matchingPairComponentMinimum τ υ i
  have hcomponent : m ∈ matchingPairComponent τ υ i :=
    matchingPairComponentMinimum_mem τ υ i
  have hbase : matchingPairComponentMinimum τ υ m = m :=
    matchingPairComponentMinimum_basepoint τ υ i m hcomponent
  have hm : m ∈ matchingPairColor τ υ := by
    change m ∈ finitePermutationOrbit (matchingPairStep τ υ)
      (matchingPairComponentMinimum τ υ m)
    rw [hbase]
    exact ⟨0, Or.inl rfl⟩
  have hfibre (j l : {e : OrientedEdge L // e ∈ concreteTaggedActiveVertices D t})
      (h : (reversal j.val).1 = (reversal l.val).1) : j = l ∨ j = υ.val l := by
    rcases orientedEdge_eq_or_reversal_of_same_edge j.val l.val
        (by simpa only [reversal] using h) with heq | heq
    · exact Or.inl (Subtype.ext heq)
    · right
      apply Subtype.ext
      change j.val = perfectMatchingMate
        (⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩ :
          PerfectMatching (OrientedEdge L)) l.val
      rw [referenceLongMate_eq_reversal]
      exact heq
  exact Ising2DLambda.NecSuf.KacWard.projectedCycle_edges_injective
    (matchingPairPermutation τ υ) υ.val (fun j => j ∈ matchingPairColor τ υ)
    (fun j => matchingPairSuccessor_color τ υ j)
    (fun j => matchingPairSecondColor_alternates τ υ j)
    (fun j => (reversal j.val).1) hfibre m hm

end Ising2DLambda.KacWard
