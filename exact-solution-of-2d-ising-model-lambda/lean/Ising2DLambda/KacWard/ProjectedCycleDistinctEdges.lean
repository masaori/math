import Ising2DLambda.KacWard.ProjectedCycleNonbacktracking
import Ising2DLambda.KacWard.TaggedDifferenceAlternatingCycle

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue
attribute [local instance] Classical.propDecidable

/-- 本文の「一つの無向辺の向きは二つだけ」の段: `def_oriented_edges` の向き付き辺 `(e,d)` と
    `def_edge_reversal` の反転を、向きの二つの場合で照合する。 -/
private theorem same_edge_eq_or_reversal {L : ℕ}
    (e f : OrientedEdge L) (h : e.1 = f.1) :
    e = f ∨ e = reversal f := by
  rcases e with ⟨edge, direction⟩
  rcases f with ⟨other, otherDirection⟩
  cases h
  cases direction <;> cases otherDirection <;>
    simp [reversal]

/-- 実際の交互閉路の第一色の点の相異なる位置は、相異なる無向の格子辺を使う。
    射影した閉辺列が一歩だけの場合も含む。 -/
theorem taggedActive_projectedCycle_distinctEdges {L : ℕ}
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
  dsimp
  let τ := concreteShortInvolution D t
  let υ := concreteLongInvolution D t
  let m := matchingPairComponentMinimum τ υ i
  -- 本文の第一段: `claim_matching_pair_permutation` により `σ` は置換であり、
  -- `claim_tagged_difference_alternating_cycle` により最小正周期は偶数で `n = 2k` である。
  let σ := matchingPairPermutation τ υ
  let C := matchingPairColor τ υ
  let n := finitePermutationMinimalPeriod σ m
  let k := n / 2
  have hneven : Even n := (taggedActive_alternatingCycle D t i).1
  have hnk : n = 2 * k := by
    obtain ⟨a, ha⟩ := hneven
    dsimp [k]
    omega
  -- 本文の第二段: `def_matching_pair_component_minimum` により `m` は活動点を含む合併に属し、
  -- `claim_matching_pair_component_basepoint` によりその合併の最小元は `m` 自身である。
  have hcomponent : m ∈ matchingPairComponent τ υ i :=
    matchingPairComponentMinimum_mem τ υ i
  have hbase : matchingPairComponentMinimum τ υ m = m :=
    matchingPairComponentMinimum_basepoint τ υ i m hcomponent
  -- 同じ段: `def_finite_permutation_orbit` の零回の反復と `def_matching_pair_coloring` により
  -- `c(0) = m` は第一色である。
  have hm : m ∈ matchingPairColor τ υ := by
    change m ∈ finitePermutationOrbit (matchingPairStep τ υ)
      (matchingPairComponentMinimum τ υ m)
    rw [hbase]
    exact ⟨0, Or.inl rfl⟩
  -- 同じ段: `claim_matching_pair_successor_color` により一歩ごとに色が反転し、
  -- `claim_finite_map_iterate_add` により `c(r+1) = σ(c(r))` なので、帰納法で `e_r = c(2r)` は第一色である。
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
  intro r s hr hs hprojection
  change r < k at hr
  change s < k at hs
  -- 本文の第三段と第四段: `def_edge_reversal` により反転は台の辺を保つので、
  -- `p(w_r) = p(w_s)` から `p(e_r) = p(e_s)` を得る。
  have hsupport : (finiteMapIterate σ (2 * r) m).val.1 =
      (finiteMapIterate σ (2 * s) m).val.1 := by
    simpa only [reversal] using hprojection
  -- 第四段: 一つの無向辺の向きは二つだけなので `e_r = e_s` か `e_r = ι(e_s)` であり、
  -- `claim_reference_long_mate_reversal` により `ι(e_s)` は `e_s` の長い相手である。
  have hfibre (j l : {e : OrientedEdge L // e ∈ concreteTaggedActiveVertices D t})
      (h : j.val.1 = l.val.1) : j = l ∨ j = υ.val l := by
    rcases same_edge_eq_or_reversal j.val l.val h with heq | heq
    · exact Or.inl (Subtype.ext heq)
    · right
      apply Subtype.ext
      change j.val = perfectMatchingMate
        (⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩ :
          PerfectMatching (OrientedEdge L)) l.val
      rw [referenceLongMate_eq_reversal]
      exact heq
  have hpair := hfibre _ _ hsupport
  -- 本文の第五段: 後者なら `e_r` は第一色であると同時に、`e_s` の長い相手として
  -- `claim_matching_pair_second_coloring_alternates` により第二色となり矛盾する。従って `e_r = e_s`。
  have heq : finiteMapIterate σ (2 * r) m = finiteMapIterate σ (2 * s) m := by
    rcases hpair with h | h
    · exact h
    · exfalso
      have hnot : υ.val (finiteMapIterate σ (2 * s) m) ∉ C := by
        intro hc
        exact (matchingPairSecondColor_alternates τ υ _).mp hc (heven s)
      exact hnot (h ▸ heven r)
  -- 同じ段: `2r, 2s < n` だから `claim_finite_permutation_orbit_enumeration` の最小正周期未満の
  -- 一意性から `2r = 2s`、自然数の乗法の消去により `r = s`。
  have hrn : 2 * r < n := by omega
  have hsn : 2 * s < n := by omega
  have hindex : (⟨2 * r, hrn⟩ : Fin n) = ⟨2 * s, hsn⟩ :=
    (finitePermutationOrbitEnumeration_bijective σ m).1 (Subtype.ext heq)
  have hval := congrArg Fin.val hindex
  dsimp at hval
  omega

end Ising2DLambda.KacWard
