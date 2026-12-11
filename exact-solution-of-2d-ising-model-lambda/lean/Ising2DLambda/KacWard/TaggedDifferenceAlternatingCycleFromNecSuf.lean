import Ising2DLambda.KacWard.TaggedDifferenceOrbitSeparation
import Ising2DLambda.NecSuf.KacWard.AlternatingCycleAtRepresentative
import Ising2DLambda.KacWard.TaggedDifferenceAlternatingCycle

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue
attribute [local instance] Classical.propDecidable

/-- 本文の主張 `taggedActive_alternatingCycle` を、必要十分版 `alternatingCycleAtRepresentative` から導く。
成分の代表を実際の成分最小元、比較を活動点の全順序に取り、最小元の所属と下界性を具体版の補題で供給する。
後続置換・最小正周期・反復・軌道とその列挙は、具体版の定義と必要十分版の定義が定義上一致する。 -/
theorem taggedActive_alternatingCycle_from_necSuf {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (i : {i : OrientedEdge L // i ∈ concreteTaggedActiveVertices D t}) :
    let τ := concreteShortInvolution D t
    let υ := concreteLongInvolution D t
    let m := matchingPairComponentMinimum τ υ i
    let σ := matchingPairPermutation τ υ
    let n := finitePermutationMinimalPeriod σ m
    Even n ∧
      Function.Bijective (finitePermutationOrbitEnumeration σ m) ∧
      finitePermutationOrbit σ m = matchingPairComponent τ υ i ∧
      finiteMapIterate σ n m = m ∧
      (∀ j, σ j ∈ matchingPairColor τ υ ↔ j ∉ matchingPairColor τ υ) ∧
      (∀ j, σ j = if j ∈ matchingPairColor τ υ then τ.val j else υ.val j) := by
  exact Ising2DLambda.NecSuf.KacWard.alternatingCycleAtRepresentative
    (concreteShortInvolution D t) (concreteLongInvolution D t) (· ≤ ·) (fun _ _ => le_antisymm)
    (matchingPairComponentMinimum (concreteShortInvolution D t) (concreteLongInvolution D t))
    (matchingPairComponentMinimum_mem (concreteShortInvolution D t) (concreteLongInvolution D t))
    (matchingPairComponentMinimum_le (concreteShortInvolution D t) (concreteLongInvolution D t)) i

/-- 本文の主張のうち周期が偶数であることと周期で始点へ帰ること
（`taggedActive_alternatingCycle_even_return`）を、必要十分版 `alternatingCycleAtRepresentative` から導く。
成分の代表を実際の成分最小元、比較を活動点の全順序に取り、最小元の所属と下界性を具体版の補題で供給する。
後続置換・最小正周期・反復は、具体版の定義と必要十分版の定義が定義上一致する。 -/
theorem taggedActive_alternatingCycle_even_return_from_necSuf {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (i : {i : OrientedEdge L // i ∈ concreteTaggedActiveVertices D t}) :
    let τ := concreteShortInvolution D t
    let υ := concreteLongInvolution D t
    let m := matchingPairComponentMinimum τ υ i
    let σ := matchingPairPermutation τ υ
    let n := finitePermutationMinimalPeriod σ m
    Even n ∧ finiteMapIterate σ n m = m := by
  have h := Ising2DLambda.NecSuf.KacWard.alternatingCycleAtRepresentative
    (concreteShortInvolution D t) (concreteLongInvolution D t) (· ≤ ·) (fun _ _ => le_antisymm)
    (matchingPairComponentMinimum (concreteShortInvolution D t) (concreteLongInvolution D t))
    (matchingPairComponentMinimum_mem (concreteShortInvolution D t) (concreteLongInvolution D t))
    (matchingPairComponentMinimum_le (concreteShortInvolution D t) (concreteLongInvolution D t)) i
  exact ⟨h.1, h.2.2.2.1⟩

end Ising2DLambda.KacWard
