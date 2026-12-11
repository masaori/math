import Ising2DLambda.KacWard.ReferenceLongMate
import Ising2DLambda.KacWard.TaggedDifferenceAlternatingCycle

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue
attribute [local instance] Classical.propDecidable

/-- 本文 `claim_projected_edge_cycle_closure`: 交互閉路の第一色の始点 `m` から後続置換 `σ` で
    `c(r) := σ^[r](m)` と置くと、`n = 2k`（`k ≥ 1`）で、各 `r < k` について
    `c(2r+2) = ι(c(2r+1))`、また `c(2k) = c(0)` である。

    本文の段との対応:
    1. `claim_matching_pair_permutation` の置換 `σ`（`matchingPairPermutation`）。
       `claim_tagged_difference_alternating_cycle` により最小正周期 `n` は偶数で、
       `def_finite_permutation_minimal_period` の最小正周期は `claim_finite_permutation_positive_return` の
       正の帰還時刻の最小元なので `n` は正であり、`n = 2k`、`k ≥ 1`（`hcycle`・`hkpos`。正であることは
       定義の欄 lean: の `finitePermutationMinimalPeriod_spec` で読む）。
    2. `def_matching_pair_component_minimum` と `claim_matching_pair_component_basepoint` により
       `m` を含む合併の最小元は `m` 自身（`hcomponent`・`hbase`）。`def_finite_permutation_orbit` の
       零回の反復と `def_matching_pair_coloring` により `c(0) = m` は第一色（`hm`）。
    3. `claim_matching_pair_successor_color` と `claim_finite_map_iterate_add` による `r` の帰納法で、
       `c(2r)` は第一色、`c(2r+1)` は第二色（`heven`・`hodd`）。
    4. `c(2r+2) = σ(c(2r+1))`（`claim_finite_map_iterate_add`）`= m_{D_0}(c(2r+1))`
       （`def_matching_pair_successor`・`claim_matching_pair_successor_color`）`= ι(c(2r+1))`
       （`claim_reference_long_mate_reversal`）。
    5. `c(2k) = c(n) = c(0)`（`def_finite_permutation_minimal_period` の帰還等式）。

    Lean は主張の連言の順に段 5 を段 4 より先に示す。 -/
theorem taggedActive_projectedClosedEdgeCycle {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (i : {i : OrientedEdge L // i ∈
      concreteTaggedActiveVertices D t}) :
    let τ := concreteShortInvolution D t
    let υ := concreteLongInvolution D t
    let m := matchingPairComponentMinimum τ υ i
    let σ := matchingPairPermutation τ υ
    ∃ k : ℕ, 0 < k ∧ finiteMapIterate σ (2 * k) m = m ∧
      ∀ r : ℕ, r < k →
        (finiteMapIterate σ (2 * (r + 1)) m).val =
          reversal (finiteMapIterate σ (2 * r + 1) m).val := by
  dsimp
  let τ := concreteShortInvolution D t
  let υ := concreteLongInvolution D t
  let m := matchingPairComponentMinimum τ υ i
  let σ := matchingPairPermutation τ υ
  let C := matchingPairColor τ υ
  -- 本文の段 1: `claim_tagged_difference_alternating_cycle` により n は偶数で、周期で始点へ帰る。
  let n := finitePermutationMinimalPeriod σ m
  have hcycle := taggedActive_alternatingCycle_even_return D t i
  have hneven : Even n := hcycle.1
  have hnreturn : finiteMapIterate σ n m = m := hcycle.2
  obtain ⟨k, hk⟩ := hneven
  have hkpos : 0 < k := by
    -- 本文の段 1: `def_finite_permutation_minimal_period` の最小正周期は正である。
    have hnpos : 0 < n := (finitePermutationMinimalPeriod_spec σ m).1
    omega
  -- 本文の段 2: m を含む合併の最小元は m 自身。
  have hcomponent : m ∈ matchingPairComponent τ υ i :=
    matchingPairComponentMinimum_mem τ υ i
  have hbase : matchingPairComponentMinimum τ υ m = m := by
    exact matchingPairComponentMinimum_basepoint τ υ i m hcomponent
  have hm : m ∈ C := by
    change m ∈ finitePermutationOrbit (matchingPairStep τ υ)
      (matchingPairComponentMinimum τ υ m)
    rw [hbase]
    -- 本文の段 2: `def_finite_permutation_orbit` の零回の反復。
    exact ⟨0, Or.inl rfl⟩
  -- 本文の段 3: `claim_matching_pair_successor_color` による色の反転と、偶数番目の帰納法。
  have hflip (j : _) : σ j ∈ C ↔ j ∉ C := matchingPairSuccessor_color τ υ j
  have heven (r : ℕ) : finiteMapIterate σ (2 * r) m ∈ C := by
    induction r with
    | zero => simpa [finiteMapIterate, C] using hm
    | succ r ih =>
      let j := finiteMapIterate σ (2 * r) m
      have hodd : σ j ∉ C := by
        intro h
        exact (hflip j).mp h ih
      have hnext : σ (σ j) ∈ C := (hflip (σ j)).mpr hodd
      have hindex : 2 * (r + 1) = 2 + 2 * r := by omega
      rw [hindex, finiteMapIterate_add]
      exact hnext
  refine ⟨k, hkpos, ?_, ?_⟩
  · -- 本文の段 5: c(2k) = c(n) = c(0)。
    calc
      finiteMapIterate σ (2 * k) m = finiteMapIterate σ n m := by
        congr 1
        omega
      _ = m := hnreturn
  · intro r _
    -- 本文の段 3: 奇数番目は第二色。
    have hodd : finiteMapIterate σ (2 * r + 1) m ∉ C := by
      have hstep : finiteMapIterate σ (2 * r + 1) m =
          σ (finiteMapIterate σ (2 * r) m) := by
        rw [show 2 * r + 1 = 1 + 2 * r by omega, finiteMapIterate_add]
        rfl
      rw [hstep]
      intro h
      exact (hflip _).mp h (heven r)
    -- 本文の段 4: c(2r+2) = σ(c(2r+1)) = m_{D_0}(c(2r+1)) = ι(c(2r+1))。
    have hlong : υ.val (finiteMapIterate σ (2 * r + 1) m) =
        finiteMapIterate σ (2 * (r + 1)) m := by
      calc
        υ.val (finiteMapIterate σ (2 * r + 1) m) =
            σ (finiteMapIterate σ (2 * r + 1) m) := by
              change υ.val _ = matchingPairSuccessor τ υ _
              rw [matchingPairSuccessor, if_neg hodd]
        _ = finiteMapIterate σ (1 + (2 * r + 1)) m :=
          (finiteMapIterate_add σ 1 (2 * r + 1) m).symm
        _ = finiteMapIterate σ (2 * (r + 1)) m := by
          congr 1
          omega
    have hrev : (υ.val (finiteMapIterate σ (2 * r + 1) m)).val =
        reversal (finiteMapIterate σ (2 * r + 1) m).val := by
      change perfectMatchingMate
        (⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩ :
          PerfectMatching (OrientedEdge L))
        (finiteMapIterate σ (2 * r + 1) m).val = _
      exact referenceLongMate_eq_reversal _
    calc
      (finiteMapIterate σ (2 * (r + 1)) m).val =
          (υ.val (finiteMapIterate σ (2 * r + 1) m)).val := congrArg Subtype.val hlong.symm
      _ = reversal (finiteMapIterate σ (2 * r + 1) m).val := hrev

end Ising2DLambda.KacWard
