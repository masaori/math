/-
「交互閉路ごとの向き直しが二つのマッチングの符号比を与える」（claim_alternating_cycle_matching_sign）の
具体版のうち、実際の交互閉路への接続の段と、「向き付き辺は交互閉路の点と両マッチングに共通する対の端点に
ちょうど一度ずつ分かれる」（claim_tagged_cycle_common_pair_partition）の具体版。符号の計算の段は
`alternatingCycleWords_matching_sign`（AlternatingCycleMatchingSign.lean）が持ち、このファイルはその前提を
実際の閉路から満たす。

claim_tagged_cycle_common_pair_partition の本文の段とこのファイル:
  一つ目（活動点でない e では m_𝒟₀(e) = m_D(e) かつ m_D(e) は活動点でない）
                                                        `inactive_mate_eq_reference`
  二つ目（共通対は昇順で、D の対であり 𝒟₀ の対でもある）  `taggedCommonPairs_spec`
  三つ目の閉路の部分（一つの閉路の点は相異なり、閉路の点は活動点で、相異なる閉路は点を共有せず、
    全ての活動点はいずれかの閉路に属する）                `taggedCyclePoints_nodup`・
                                                        `taggedCyclePoints_mem_component`・
                                                        `taggedCyclePoints_disjoint`・
                                                        `taggedCycleWords_flatten_nodup`
  三つ目の共通対の部分（端点は活動点でなく、相異なる二元は点を共有しない）
                                                        `taggedCommonPairs_inactive`・
                                                        `taggedCommonPairs_nodup`
  三つ目の結び（二つの部分は点を共有せず、連結した列は各元をちょうど一度ずつ含む）
                                                        `taggedCycleWords_complete`

claim_alternating_cycle_matching_sign の本文の段とこのファイル:
  準備（最小元 μ_C は自分の合併の最小元で第一色。最小正周期 n_C は正で、軌道長に等しく偶数）
                                                        `cycleMinimum_self_and_color`・
                                                        `taggedCycle_period`・`taggedCyclePoints_even`
  第二段（claim_tagged_cycle_common_pair_partition による連結した列と共通対）
                                                        `taggedCycleWords_complete`・
                                                        `taggedCommonPairs_spec`
  第三段（偶数番目は第一色、奇数番目は第二色で、(c(2r), c(2r+1)) は D の対、
    (c(2r+1), c(2r+2)) は 𝒟₀ の対）                       `iterate_color_parity`・`iterate_succ_val`・
                                                        `taggedCycle_pairs_D`・
                                                        `taggedCycle_pairs_reference`
  第四段以降（端点列の符号の計算）                         `alternatingCycleWords_matching_sign`
  本文の主張                                             `taggedAlternatingCycles_matching_sign`

閉路の点列 c_C(r) = σ^[r](μ_C) は `taggedCyclePoints`、閉路の集合 𝒞 は最小元の集合 `taggedCycleMinima` と
その昇順の点列の列 `taggedCycleWords`、共通対 𝒫_com は `taggedCommonPairs` である。
必要十分版は呼ばない。住処は有限集合と ℤ で、ℝ / ℂ は現れない。
-/
import Ising2DLambda.KacWard.AlternatingCycleMatchingSign
import Ising2DLambda.KacWard.TaggedDifferenceCycleCover

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue
attribute [local instance] Classical.propDecidable

section Lists

/-- 偶数長の点列 (f 0, …, f (2k-1)) の二つずつの区切りは (f(2r), f(2r+1)) の列である。 -/
theorem consecutivePairs_map_range {K : Type*} :
    ∀ (k : ℕ) (f : ℕ → K),
      consecutivePairs ((List.range (2 * k)).map f) =
        (List.range k).map (fun r => (f (2 * r), f (2 * r + 1)))
  | 0, _ => rfl
  | k + 1, f => by
      have h2 : 2 * (k + 1) = 2 * k + 1 + 1 := by ring
      rw [h2, List.range_succ_eq_map, List.map_cons, List.map_map, List.range_succ_eq_map,
        List.map_cons, List.map_map]
      change (f 0, (f ∘ Nat.succ) 0) ::
          consecutivePairs ((List.range (2 * k)).map ((f ∘ Nat.succ) ∘ Nat.succ)) = _
      rw [consecutivePairs_map_range k, List.range_succ_eq_map, List.map_cons, List.map_map]
      congr 1

/-- 周期 n の点列を一つ左へ巡回移動すると、(f 1, …, f n) になる。 -/
theorem rotate_one_map_range {K : Type*} (n : ℕ) (f : ℕ → K) (hn : 0 < n) (hper : f n = f 0) :
    ((List.range n).map f).rotate 1 = (List.range n).map (fun r => f (r + 1)) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hn
  simp only [zero_add] at hper ⊢
  conv_lhs => rw [List.range_succ_eq_map, List.map_cons, List.map_map, List.rotate_cons_succ,
    List.rotate_zero]
  rw [List.range_succ, List.map_append, List.map_singleton, hper]
  rfl

end Lists

variable {L : ℕ}

/-- 実際の活動点の型。 -/
abbrev TaggedActive (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) :=
  {i : OrientedEdge L // i ∈ concreteTaggedActiveVertices D t}

/-- 第一色の最小元 m から読んだ交互閉路の点列 c(r) = σ^[r](m)（0 ≤ r < 周期）。 -/
noncomputable def taggedCyclePoints (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) (m : TaggedActive D t) :
    List (OrientedEdge L) :=
  (List.range (finitePermutationMinimalPeriod (concreteAlternatingSuccessor D t) m)).map
    (fun r => (finiteMapIterate (concreteAlternatingSuccessor D t) r m).1)

/-- 交互閉路ごとの最小元の集合。閉路の集合 𝒞 と一対一に対応する。 -/
noncomputable def taggedCycleMinima (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) : Finset (TaggedActive D t) :=
  Finset.univ.image
    (matchingPairComponentMinimum (concreteShortInvolution D t) (concreteLongInvolution D t))

/-- 閉路を最小元の昇順に並べた点列の列。 -/
noncomputable def taggedCycleWords (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) : List (List (OrientedEdge L)) :=
  ((taggedCycleMinima D t).sort (· ≤ ·)).map (taggedCyclePoints D t)

/-- 両マッチングに共通する対を、第一端点の昇順に昇順の向きで並べた列。 -/
noncomputable def taggedCommonPairs (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) : List (OrientedEdge L × OrientedEdge L) :=
  ((Finset.univ.filter (fun e : OrientedEdge L =>
      e ∉ concreteTaggedActiveVertices D t ∧ e < perfectMatchingMate D e)).sort (· ≤ ·)).map
    (fun e => (e, perfectMatchingMate D e))

section Facts

variable (D : PerfectMatching (OrientedEdge L)) (t : Finset (OrientedEdge L × OrientedEdge L))

/-- claim_tagged_cycle_common_pair_partition の一つ目。活動点でない e では、D の相手は 𝒟₀ の相手に等しく、
    その相手も活動点でない。 -/
theorem inactive_mate_eq_reference (e : OrientedEdge L)
    (he : e ∉ concreteTaggedActiveVertices D t) :
    perfectMatchingMate (referenceLongMatching L) e = perfectMatchingMate D e ∧
      perfectMatchingMate D e ∉ concreteTaggedActiveVertices D t := by
  -- 本文: e を含む D̃ の標識付きの対 q が D̃₀ に無ければ q ∈ 𝒜(D,T) となり、
  -- def_tagged_difference_active_vertices により e は活動点になる（claim_tagged_symmetric_difference_degree）。
  have hdr : concreteTaggedPairAt D t e = concreteTaggedPairAt (referenceLongMatching L) ∅ e := by
    by_contra hne
    apply he
    exact ⟨_, ((taggedDifference_incident_iff D t e (concreteTaggedPairAt D t e)).mpr
      ⟨hne, Or.inl rfl⟩).1, by simp [concreteTaggedPairAt]⟩
  -- 本文: 従って {e, m_D(e)} = {e, m_𝒟₀(e)} であり、claim_perfect_matching_involution の相手の一意性により
  -- m_𝒟₀(e) = m_D(e) である。
  have hset : ({e, perfectMatchingMate D e} : Set (OrientedEdge L)) =
      {e, perfectMatchingMate (referenceLongMatching L) e} := by
    have := congrArg Prod.fst hdr
    simpa [concreteTaggedPairAt] using this
  have hmate : perfectMatchingMate (referenceLongMatching L) e = perfectMatchingMate D e := by
    apply perfectMatchingMate_eq_of_pair _ _ _ (perfectMatchingMate_ne D e)
    rw [hset]
    exact (perfectMatchingMate_spec _ e).2
  -- 本文: m_D(e) が活動点なら claim_tagged_difference_active_mates により m_D(m_D(e)) = e も活動点となり
  -- 仮定に反する（相手の相手が自分自身であることは claim_perfect_matching_involution）。
  refine ⟨hmate, fun hm => he ?_⟩
  have h := (concreteTaggedActiveVertices_mates D t _ hm).1
  rwa [perfectMatchingMate_involutive D e] at h

/-- claim_alternating_cycle_matching_sign の準備: claim_matching_pair_component_basepoint により最小元は
    自分の合併の最小元であり、def_finite_permutation_orbit の零回の反復と def_matching_pair_coloring により
    第一色に属する。 -/
theorem cycleMinimum_self_and_color (i : TaggedActive D t) :
    let τ := concreteShortInvolution D t
    let υ := concreteLongInvolution D t
    matchingPairComponentMinimum τ υ (matchingPairComponentMinimum τ υ i) =
        matchingPairComponentMinimum τ υ i ∧
      matchingPairComponentMinimum τ υ i ∈ matchingPairColor τ υ := by
  intro τ υ
  have hself := matchingPairComponentMinimum_basepoint τ υ i _
    (matchingPairComponentMinimum_mem τ υ i)
  refine ⟨hself, ?_⟩
  change _ ∈ finitePermutationOrbit (matchingPairStep τ υ) _
  rw [hself]
  exact finitePermutationOrbit_self_mem _ _

/-- claim_alternating_cycle_matching_sign の第三段: claim_matching_pair_successor_color により後続写像は
    一歩ごとに色を入れ替えるので、第一色の点から r についての帰納法で、偶数番目 c(2r) は第一色、
    奇数番目 c(2r+1) は第二色にある。 -/
theorem iterate_color_parity (m : TaggedActive D t)
    (hm : m ∈ matchingPairColor (concreteShortInvolution D t) (concreteLongInvolution D t)) :
    ∀ r : ℕ, finiteMapIterate (concreteAlternatingSuccessor D t) (2 * r) m ∈
        matchingPairColor (concreteShortInvolution D t) (concreteLongInvolution D t) ∧
      finiteMapIterate (concreteAlternatingSuccessor D t) (2 * r + 1) m ∉
        matchingPairColor (concreteShortInvolution D t) (concreteLongInvolution D t) := by
  have hstep (n : ℕ) : finiteMapIterate (concreteAlternatingSuccessor D t) (n + 1) m =
      matchingPairSuccessor (concreteShortInvolution D t) (concreteLongInvolution D t)
        (finiteMapIterate (concreteAlternatingSuccessor D t) n m) := by
    simp only [finiteMapIterate, Function.iterate_succ_apply']
    rfl
  have hodd (r : ℕ) (heven : finiteMapIterate (concreteAlternatingSuccessor D t) (2 * r) m ∈
      matchingPairColor (concreteShortInvolution D t) (concreteLongInvolution D t)) :
      finiteMapIterate (concreteAlternatingSuccessor D t) (2 * r + 1) m ∉
        matchingPairColor (concreteShortInvolution D t) (concreteLongInvolution D t) := by
    rw [hstep, matchingPairSuccessor_color]
    exact fun h => h heven
  intro r
  induction r with
  | zero => exact ⟨hm, hodd 0 hm⟩
  | succ r ih =>
      have heven : finiteMapIterate (concreteAlternatingSuccessor D t) (2 * (r + 1)) m ∈
          matchingPairColor (concreteShortInvolution D t) (concreteLongInvolution D t) := by
        show finiteMapIterate (concreteAlternatingSuccessor D t) (2 * r + 1 + 1) m ∈ _
        rw [hstep, matchingPairSuccessor_color]
        exact ih.2
      exact ⟨heven, hodd (r + 1) heven⟩

/-- claim_alternating_cycle_matching_sign の第三段: def_matching_pair_successor により、
    第一色では D の相手、第二色では 𝒟₀ の相手へ進む。 -/
theorem iterate_succ_val (m : TaggedActive D t) (r : ℕ) :
    (finiteMapIterate (concreteAlternatingSuccessor D t) (r + 1) m).1 =
      if finiteMapIterate (concreteAlternatingSuccessor D t) r m ∈
          matchingPairColor (concreteShortInvolution D t) (concreteLongInvolution D t) then
        perfectMatchingMate D (finiteMapIterate (concreteAlternatingSuccessor D t) r m).1
      else perfectMatchingMate (referenceLongMatching L)
        (finiteMapIterate (concreteAlternatingSuccessor D t) r m).1 := by
  have hstep : finiteMapIterate (concreteAlternatingSuccessor D t) (r + 1) m =
      matchingPairSuccessor (concreteShortInvolution D t) (concreteLongInvolution D t)
        (finiteMapIterate (concreteAlternatingSuccessor D t) r m) := by
    simp only [finiteMapIterate, Function.iterate_succ_apply']
    rfl
  rw [hstep, matchingPairSuccessor]
  split_ifs <;> rfl

/-- claim_alternating_cycle_matching_sign の準備: def_finite_permutation_minimal_period の最小周期は
    正で始点へ帰り（claim_finite_permutation_positive_return）、claim_finite_permutation_orbit_enumeration
    により軌道長に等しく、claim_matching_pair_even_orbit により偶数である。 -/
theorem taggedCycle_period (m : TaggedActive D t) :
    0 < finitePermutationMinimalPeriod (concreteAlternatingSuccessor D t) m ∧
      Even (finitePermutationMinimalPeriod (concreteAlternatingSuccessor D t) m) ∧
      finiteMapIterate (concreteAlternatingSuccessor D t)
        (finitePermutationMinimalPeriod (concreteAlternatingSuccessor D t) m) m = m := by
  -- claim_finite_permutation_positive_return: 後続写像は正の回数で μ_C へ戻るので、正の帰還時刻の集合は空でない。
  have hK := finitePermutation_positive_return (concreteAlternatingSuccessor D t) m
  -- def_finite_permutation_minimal_period: 最小周期はその集合の最小元なので、0 < n_C かつ c(n_C) = μ_C。
  have hs : 0 < finitePermutationMinimalPeriod (concreteAlternatingSuccessor D t) m ∧
      finiteMapIterate (concreteAlternatingSuccessor D t)
        (finitePermutationMinimalPeriod (concreteAlternatingSuccessor D t) m) m = m :=
    -- （最小元を取る判定は、定義と同じく帰還の等式を古典論理で判定する。）
    @Nat.find_spec _ (fun _ => @instDecidableAnd _ _ (Nat.decLt _ _) (Classical.propDecidable _)) hK
  refine ⟨hs.1, ?_, hs.2⟩
  -- claim_finite_permutation_orbit_enumeration により n_C は軌道長に等しく、
  -- claim_matching_pair_even_orbit によりそれは偶数である。
  change Even (finitePermutationMinimalPeriod
    (matchingPairPermutation (concreteShortInvolution D t) (concreteLongInvolution D t)) m)
  rw [finitePermutationMinimalPeriod_eq_orbitLength]
  exact matchingPairPermutation_even_orbit _ _ m

/-- claim_alternating_cycle_matching_sign の準備: 閉路の点列は空でなく、長さ n_C = 2k_C は偶数である。 -/
theorem taggedCyclePoints_even (m : TaggedActive D t) :
    taggedCyclePoints D t m ≠ [] ∧ Even (taggedCyclePoints D t m).length := by
  obtain ⟨hpos, hev, _⟩ := taggedCycle_period D t m
  unfold taggedCyclePoints
  refine ⟨?_, by simpa using hev⟩
  intro h
  have := congrArg List.length h
  simp at this
  omega

/-- claim_alternating_cycle_matching_sign の第三段: c(2r) は第一色なので c(2r+1) = m_D(c(2r)) であり、
    claim_perfect_matching_involution により (c(2r), c(2r+1)) は D の対である。 -/
theorem taggedCycle_pairs_D (i : TaggedActive D t) :
    ∀ p ∈ consecutivePairs (taggedCyclePoints D t
        (matchingPairComponentMinimum (concreteShortInvolution D t) (concreteLongInvolution D t) i)),
      ({p.1, p.2} : Set (OrientedEdge L)) ∈ D.val := by
  intro p hp
  set m := matchingPairComponentMinimum (concreteShortInvolution D t)
    (concreteLongInvolution D t) i
  obtain ⟨k, hk⟩ := (taggedCycle_period D t m).2.1
  have hk2 : finitePermutationMinimalPeriod (concreteAlternatingSuccessor D t) m = 2 * k := by
    omega
  unfold taggedCyclePoints at hp
  rw [hk2, consecutivePairs_map_range] at hp
  obtain ⟨r, _, rfl⟩ := List.mem_map.mp hp
  have hcol := (iterate_color_parity D t m (cycleMinimum_self_and_color D t i).2 r).1
  simp only
  rw [iterate_succ_val D t m (2 * r), if_pos hcol]
  exact (perfectMatchingMate_spec D _).2

/-- claim_alternating_cycle_matching_sign の第三段: c(2r+1) は第二色なので c(2r+2) = m_𝒟₀(c(2r+1)) であり、
    (c(2r+1), c(2r+2)) は 𝒟₀ の対である。一つ左へ巡回移動した点列の二つずつの区切りがこれに当たる。 -/
theorem taggedCycle_pairs_reference (i : TaggedActive D t) :
    ∀ p ∈ consecutivePairs ((taggedCyclePoints D t
        (matchingPairComponentMinimum (concreteShortInvolution D t)
          (concreteLongInvolution D t) i)).rotate 1),
      ({p.1, p.2} : Set (OrientedEdge L)) ∈ (referenceLongMatching L).val := by
  intro p hp
  set m := matchingPairComponentMinimum (concreteShortInvolution D t)
    (concreteLongInvolution D t) i
  obtain ⟨hpos, ⟨k, hk⟩, hper⟩ := taggedCycle_period D t m
  have hk2 : finitePermutationMinimalPeriod (concreteAlternatingSuccessor D t) m = 2 * k := by
    omega
  unfold taggedCyclePoints at hp
  rw [rotate_one_map_range _ _ hpos (by rw [hper]; rfl), hk2,
    consecutivePairs_map_range] at hp
  obtain ⟨r, _, rfl⟩ := List.mem_map.mp hp
  have hcol : ¬ finiteMapIterate (concreteAlternatingSuccessor D t) (2 * r + 1) m ∈
      matchingPairColor (concreteShortInvolution D t) (concreteLongInvolution D t) :=
    (iterate_color_parity D t m (cycleMinimum_self_and_color D t i).2 r).2
  simp only
  rw [iterate_succ_val D t m (2 * r + 1), if_neg hcol]
  exact (perfectMatchingMate_spec _ _).2

/-- claim_tagged_cycle_common_pair_partition の三つ目（閉路の部分）: claim_matching_pair_reconstructed_orbit
    により σ の μ_C を通る軌道は C に等しいので、閉路の点は活動点で、その最小元の合併に属する。 -/
theorem taggedCyclePoints_mem_component (m : TaggedActive D t) (x : OrientedEdge L)
    (hx : x ∈ taggedCyclePoints D t m) :
    ∃ h : x ∈ concreteTaggedActiveVertices D t,
      (⟨x, h⟩ : TaggedActive D t) ∈ concreteAlternatingComponent D t m := by
  unfold taggedCyclePoints at hx
  obtain ⟨r, _, rfl⟩ := List.mem_map.mp hx
  refine ⟨(finiteMapIterate (concreteAlternatingSuccessor D t) r m).2, ?_⟩
  change _ ∈ matchingPairComponent _ _ m
  rw [← matchingPairPermutation_orbit_eq_component]
  exact ⟨r, Or.inl rfl⟩

/-- claim_tagged_cycle_common_pair_partition の三つ目（閉路の部分）: claim_finite_permutation_orbit_enumeration
    により c_C(0), …, c_C(n_C - 1) は相異なる。 -/
theorem taggedCyclePoints_nodup (m : TaggedActive D t) : (taggedCyclePoints D t m).Nodup := by
  unfold taggedCyclePoints
  apply List.Nodup.map_on _ List.nodup_range
  intro r hr s hs hrs
  have hinj := (finitePermutationOrbitEnumeration_bijective
    (concreteAlternatingSuccessor D t) m).1
  have := @hinj ⟨r, List.mem_range.mp hr⟩ ⟨s, List.mem_range.mp hs⟩
    (Subtype.ext (Subtype.ext hrs))
  exact congrArg Fin.val this

/-- claim_tagged_cycle_common_pair_partition の三つ目（閉路の部分）: 相異なる二閉路が点 x を共有すれば、
    claim_matching_pair_component_basepoint により x を含む合併は両方に等しく、最小元が一致して矛盾する。 -/
theorem taggedCyclePoints_disjoint (m₁ m₂ : TaggedActive D t)
    (h₁ : m₁ ∈ taggedCycleMinima D t) (h₂ : m₂ ∈ taggedCycleMinima D t) (hne : m₁ ≠ m₂) :
    List.Disjoint (taggedCyclePoints D t m₁) (taggedCyclePoints D t m₂) := by
  intro x hx₁ hx₂
  obtain ⟨i₁, _, rfl⟩ := Finset.mem_image.mp h₁
  obtain ⟨i₂, _, rfl⟩ := Finset.mem_image.mp h₂
  obtain ⟨ha, hc₁⟩ := taggedCyclePoints_mem_component D t _ x hx₁
  obtain ⟨_, hc₂⟩ := taggedCyclePoints_mem_component D t _ x hx₂
  apply hne
  let τ := concreteShortInvolution D t
  let υ := concreteLongInvolution D t
  calc
    matchingPairComponentMinimum τ υ i₁ =
        matchingPairComponentMinimum τ υ (matchingPairComponentMinimum τ υ i₁) :=
      ((cycleMinimum_self_and_color D t i₁).1).symm
    _ = matchingPairComponentMinimum τ υ ⟨x, ha⟩ :=
      (matchingPairComponentMinimum_basepoint τ υ _ _ hc₁).symm
    _ = matchingPairComponentMinimum τ υ (matchingPairComponentMinimum τ υ i₂) :=
      matchingPairComponentMinimum_basepoint τ υ _ _ hc₂
    _ = matchingPairComponentMinimum τ υ i₂ := (cycleMinimum_self_and_color D t i₂).1

/-- claim_tagged_cycle_common_pair_partition の三つ目（閉路の部分）: 閉路の点を連結した列は重複がない。 -/
theorem taggedCycleWords_flatten_nodup : (taggedCycleWords D t).flatten.Nodup := by
  unfold taggedCycleWords
  rw [List.nodup_flatten]
  refine ⟨fun l hl => ?_, ?_⟩
  · obtain ⟨m, _, rfl⟩ := List.mem_map.mp hl
    exact taggedCyclePoints_nodup D t m
  · rw [List.pairwise_map]
    apply List.Nodup.pairwise_of_forall_ne (Finset.sort_nodup _ _)
    intro a ha b hb hab
    exact taggedCyclePoints_disjoint D t a b ((Finset.mem_sort _).mp ha)
      ((Finset.mem_sort _).mp hb) hab

/-- claim_tagged_cycle_common_pair_partition の三つ目（共通対の部分）: (e, f) ∈ 𝒫_com の e は定義により、
    f = m_D(e) は一つ目により活動点でない。 -/
theorem taggedCommonPairs_inactive (x : OrientedEdge L)
    (hx : x ∈ matchingPairWord (taggedCommonPairs D t)) :
    x ∉ concreteTaggedActiveVertices D t := by
  obtain ⟨p, hp, hxp⟩ := List.mem_flatMap.mp hx
  obtain ⟨e, he, rfl⟩ := List.mem_map.mp hp
  have he' := (Finset.mem_filter.mp ((Finset.mem_sort _).mp he)).2
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hxp
  rcases hxp with rfl | rfl
  · exact he'.1
  · exact (inactive_mate_eq_reference D t e he'.1).2

/-- claim_tagged_cycle_common_pair_partition の三つ目（共通対の部分）: 共通対の端点列は重複がない。 -/
theorem taggedCommonPairs_nodup : (matchingPairWord (taggedCommonPairs D t)).Nodup := by
  unfold taggedCommonPairs matchingPairWord
  rw [List.flatMap_map]
  apply List.nodup_flatMap.mpr
  refine ⟨fun e _ => ?_, ?_⟩
  · simpa using (perfectMatchingMate_ne D e).symm
  · apply List.Nodup.pairwise_of_forall_ne (Finset.sort_nodup _ _)
    intro a ha b hb hab
    have ha' := (Finset.mem_filter.mp ((Finset.mem_sort _).mp ha)).2.2
    have hb' := (Finset.mem_filter.mp ((Finset.mem_sort _).mp hb)).2.2
    have hinv := perfectMatchingMate_involutive D
    intro x hxa hxb
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hxa hxb
    -- 本文: 二つの対が点を共有すると、m_D は対合なので e = e'、e = f'、f = e' のいずれかが起こる。
    -- e = f' なら e ≺ f = e' ≺ f' = e が ≺ の非反射性に反する。f = e' も同様である。
    have key : a = b ∨ a = perfectMatchingMate D b ∨ perfectMatchingMate D a = b ∨
        perfectMatchingMate D a = perfectMatchingMate D b := by
      rcases hxa with h1 | h1 <;> rcases hxb with h2 | h2 <;> rw [h1] at h2 <;> simp [h2]
    rcases key with h | h | h | h
    · exact hab h
    · have hb2 : perfectMatchingMate D a = b := by rw [h, hinv]
      rw [hb2] at ha'
      rw [← h] at hb'
      exact absurd (ha'.trans hb') (lt_irrefl _)
    · have hb2 : perfectMatchingMate D b = a := by rw [← h, hinv]
      rw [h] at ha'
      rw [hb2] at hb'
      exact absurd (ha'.trans hb') (lt_irrefl _)
    · exact hab (by rw [← hinv a, h, hinv])

/-- claim_tagged_cycle_common_pair_partition の三つ目の結び: 閉路の点は活動点で、共通対の点は活動点でないので
    二つの部分は点を共有せず、連結した列は全ての向き付き辺をちょうど一度ずつ含む。 -/
theorem taggedCycleWords_complete :
    IsCompleteWord ((taggedCycleWords D t).flatten ++ matchingPairWord (taggedCommonPairs D t)) := by
  constructor
  · rw [List.nodup_append]
    refine ⟨taggedCycleWords_flatten_nodup D t, taggedCommonPairs_nodup D t, ?_⟩
    intro x hx y hy hxy
    subst hxy
    apply taggedCommonPairs_inactive D t x hy
    obtain ⟨l, hl, hxl⟩ := List.mem_flatten.mp hx
    obtain ⟨m, _, rfl⟩ := List.mem_map.mp hl
    exact (taggedCyclePoints_mem_component D t m x hxl).1
  · intro x
    by_cases hx : x ∈ concreteTaggedActiveVertices D t
    · apply List.mem_append_left
      let τ := concreteShortInvolution D t
      let υ := concreteLongInvolution D t
      let xx : TaggedActive D t := ⟨x, hx⟩
      let m := matchingPairComponentMinimum τ υ xx
      have hm : m ∈ taggedCycleMinima D t := Finset.mem_image_of_mem _ (Finset.mem_univ _)
      -- 本文の三つ目（閉路の部分）: claim_tagged_difference_cycle_cover により全ての活動点はいずれかの閉路に
      -- 属し、claim_tagged_difference_alternating_cycle によりその閉路は σ の μ_C を通る軌道に等しく、
      -- 一周期の列挙はその軌道を一度ずつ通る。
      obtain ⟨_, hbij, horb, -⟩ := taggedActive_alternatingCycle D t xx
      have hcov : xx ∈ concreteAlternatingComponent D t xx := (taggedActive_cycleCover D t).1 xx
      have horbit : xx ∈ finitePermutationOrbit (concreteAlternatingSuccessor D t) m := by
        change xx ∈ finitePermutationOrbit (matchingPairPermutation τ υ) m
        rw [horb]
        exact hcov
      obtain ⟨r, hr⟩ := hbij.2 ⟨xx, horbit⟩
      refine List.mem_flatten.mpr ⟨taggedCyclePoints D t m,
        List.mem_map.mpr ⟨m, (Finset.mem_sort _).mpr hm, rfl⟩, ?_⟩
      refine List.mem_map.mpr ⟨r.val, List.mem_range.mpr r.isLt, ?_⟩
      exact congrArg (fun y => y.1.1) hr
    · -- 本文の三つ目（共通対の部分）: x ≺ m_D(x) なら x は第一端点として、そうでなければ
      -- m_D(x) ≺ x = m_D(m_D(x)) であり一つ目により m_D(x) も活動点でないので、x は第二端点として現れる。
      apply List.mem_append_right
      have hinact := inactive_mate_eq_reference D t x hx
      rcases lt_or_gt_of_ne (perfectMatchingMate_ne D x).symm with hlt | hgt
      · refine List.mem_flatMap.mpr ⟨(x, perfectMatchingMate D x), ?_, by simp⟩
        exact List.mem_map.mpr ⟨x, (Finset.mem_sort _).mpr
          (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hx, hlt⟩), rfl⟩
      · let y := perfectMatchingMate D x
        have hyx : perfectMatchingMate D y = x := perfectMatchingMate_involutive D x
        refine List.mem_flatMap.mpr ⟨(y, perfectMatchingMate D y), ?_, by simp [hyx]⟩
        exact List.mem_map.mpr ⟨y, (Finset.mem_sort _).mpr
          (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hinact.2, by rw [hyx]; exact hgt⟩), rfl⟩

/-- claim_tagged_cycle_common_pair_partition の二つ目: 共通対は 𝒫_com の定義により昇順で、
    claim_perfect_matching_involution により D の対であり、一つ目の m_𝒟₀(e) = m_D(e) により 𝒟₀ の対でもある。 -/
theorem taggedCommonPairs_spec :
    ∀ p ∈ taggedCommonPairs D t, p.1 < p.2 ∧ ({p.1, p.2} : Set (OrientedEdge L)) ∈ D.val ∧
      ({p.1, p.2} : Set (OrientedEdge L)) ∈ (referenceLongMatching L).val := by
  intro p hp
  obtain ⟨e, he, rfl⟩ := List.mem_map.mp hp
  have he' := (Finset.mem_filter.mp ((Finset.mem_sort _).mp he)).2
  refine ⟨he'.2, (perfectMatchingMate_spec D e).2, ?_⟩
  rw [← (inactive_mate_eq_reference D t e he'.1).1]
  exact (perfectMatchingMate_spec _ e).2

end Facts

/-- claim_alternating_cycle_matching_sign の主張を実際の交互閉路の集合 𝒞 の形で述べる。閉路の個数は
    最小元の個数で、sgn(D) sgn(𝒟₀) = (-1)^{|𝒞|} ∏_{C∈𝒞} α_D(C) α₀(C)。第四段以降の符号の計算
    `alternatingCycleWords_matching_sign` の前提を、準備・第二段・第三段の補題で実際の閉路から満たす。 -/
theorem taggedAlternatingCycles_matching_sign (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) :
    (taggedCycleWords D t).length = (taggedCycleMinima D t).card ∧
    perfectMatchingSign D * perfectMatchingSign (referenceLongMatching L) =
      (-1) ^ (taggedCycleMinima D t).card *
        ((taggedCycleWords D t).map
          (fun c => cycleShortOrientation c * cycleReferenceOrientation c)).prod := by
  have hlen : (taggedCycleWords D t).length = (taggedCycleMinima D t).card := by
    simp [taggedCycleWords]
  refine ⟨hlen, ?_⟩
  rw [← hlen]
  apply alternatingCycleWords_matching_sign D (taggedCycleWords D t) (taggedCommonPairs D t)
  · intro c hc
    obtain ⟨m, _, rfl⟩ := List.mem_map.mp hc
    exact taggedCyclePoints_even D t m
  · exact taggedCycleWords_complete D t
  · intro c hc
    obtain ⟨m, hm, rfl⟩ := List.mem_map.mp hc
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp ((Finset.mem_sort _).mp hm)
    exact taggedCycle_pairs_D D t i
  · intro c hc
    obtain ⟨m, hm, rfl⟩ := List.mem_map.mp hc
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp ((Finset.mem_sort _).mp hm)
    exact taggedCycle_pairs_reference D t i
  · exact taggedCommonPairs_spec D t

end Ising2DLambda.KacWard
