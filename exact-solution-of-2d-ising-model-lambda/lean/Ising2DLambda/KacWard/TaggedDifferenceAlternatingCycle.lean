import Ising2DLambda.KacWard.TaggedDifferenceOrbitSeparation
import Ising2DLambda.AlgebraicEigenvalue.MatchingPairReconstructedOrbit
import Ising2DLambda.AlgebraicEigenvalue.MatchingPairEvenOrbit

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue
attribute [local instance] Classical.propDecidable

/-- 実際の活動点上の長短二対を、標識を保って交互閉路に並べる。 -/
theorem taggedActive_alternatingCycle {L : ℕ}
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
  dsimp
  -- 本文の第一段: `claim_reference_long_matching` により `𝒟₀` は完全マッチングで、
  -- `claim_perfect_matching_involution` を `D` と `𝒟₀` に適用すると相手写像は不動点のない対合である。
  -- `claim_tagged_difference_active_mate_restrictions` の制限は活動点で同じ値を取るので、
  -- `def_fixed_point_free_involution` の意味で活動点上の不動点のない二つの対合である。
  let D₀ : PerfectMatching (OrientedEdge L) :=
    ⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩
  let τ : FixedPointFreeInvolution {i : OrientedEdge L // i ∈ concreteTaggedActiveVertices D t} :=
    ⟨taggedConcreteShortMate D t,
      (fun i h => perfectMatchingMate_ne D i.1 (congrArg Subtype.val h)),
      (fun i => Subtype.ext (perfectMatchingMate_involutive D i.1))⟩
  let υ : FixedPointFreeInvolution {i : OrientedEdge L // i ∈ concreteTaggedActiveVertices D t} :=
    ⟨taggedConcreteLongMate D t,
      (fun i h => perfectMatchingMate_ne D₀ i.1 (congrArg Subtype.val h)),
      (fun i => Subtype.ext (perfectMatchingMate_involutive D₀ i.1))⟩
  have hτ : concreteShortInvolution D t = τ := rfl
  have hυ : concreteLongInvolution D t = υ := rfl
  rw [hτ, hυ]
  have hm : matchingPairComponentMinimum τ υ i ∈ matchingPairComponent τ υ i :=
    matchingPairComponentMinimum_mem τ υ i
  -- 本文の第二段: `claim_matching_pair_permutation` により `σ` は置換であり、
  -- `claim_matching_pair_even_orbit` により軌道長は偶数である（最小正周期と軌道長の一致は
  -- `claim_finite_permutation_orbit_enumeration`）。
  constructor
  · rw [finitePermutationMinimalPeriod_eq_orbitLength]
    exact matchingPairPermutation_even_orbit τ υ _
  -- 同じ段: `claim_finite_permutation_orbit_enumeration` により、最小正周期未満の反復回数と
  -- 軌道上の点は一対一に対応する。
  constructor
  · exact finitePermutationOrbitEnumeration_bijective _ _
  -- 同じ段: `claim_matching_pair_reconstructed_orbit` により軌道は `m` を含む二歩軌道の合併と一致し、
  -- `def_matching_pair_component_minimum` と `claim_matching_pair_component_basepoint` により
  -- その合併は活動点 `i` を含む合併と一致する。
  constructor
  · calc
      finitePermutationOrbit (matchingPairPermutation τ υ)
          (matchingPairComponentMinimum τ υ i) =
          matchingPairComponent τ υ (matchingPairComponentMinimum τ υ i) :=
        matchingPairPermutation_orbit_eq_component τ υ _
      _ = matchingPairComponent τ υ i :=
        matchingPairComponent_basepoint τ υ i _ hm
  -- 本文の第三段: `def_finite_permutation_minimal_period` の帰還により `c(n) = c(0) = m`。
  constructor
  -- `def_finite_permutation_minimal_period` の最小周期は、`claim_finite_permutation_positive_return` が
  -- 空でないとした正の帰還時刻の集合の最小元なので、その集合に属し帰還する。
  -- （最小元を取る判定は、定義と同じく帰還の等式を古典論理で判定する。）
  · exact (@Nat.find_spec _
      (fun _ => @instDecidableAnd _ _ (Nat.decLt _ _) (Classical.propDecidable _))
      (finitePermutation_positive_return (matchingPairPermutation τ υ)
        (matchingPairComponentMinimum τ υ i))).2
  -- 本文の第四段: `claim_matching_pair_successor_color` により後続のたびに色が反転し、
  -- `def_matching_pair_successor` により第一色の次は短い相手、第二色の次は長い相手である。
  constructor
  · exact matchingPairSuccessor_color τ υ
  · intro j
    change matchingPairSuccessor τ υ j = _
    rw [matchingPairSuccessor]

/-- 本文の主張のうち、周期が偶数であることと周期で始点へ帰ることだけを取り出す。
引く側が軌道の列挙を使わないとき、列挙の全単射を結論の型に持ち込まないためにこちらを引く。 -/
theorem taggedActive_alternatingCycle_even_return {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (i : {i : OrientedEdge L // i ∈ concreteTaggedActiveVertices D t}) :
    let τ := concreteShortInvolution D t
    let υ := concreteLongInvolution D t
    let m := matchingPairComponentMinimum τ υ i
    let σ := matchingPairPermutation τ υ
    let n := finitePermutationMinimalPeriod σ m
    Even n ∧ finiteMapIterate σ n m = m :=
  ⟨(taggedActive_alternatingCycle D t i).1, (taggedActive_alternatingCycle D t i).2.2.2.1⟩

end Ising2DLambda.KacWard
