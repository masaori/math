import Ising2DLambda.KacWard.ProjectedCycleDistinctEdges
import Ising2DLambda.KacWard.TaggedComplementActiveVertices
import Ising2DLambda.KacWard.TaggedDifferenceCycleCover

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue
open Ising2DLambda.PartitionPolynomial
attribute [local instance] Classical.propDecidable

/-- 本文の主張の右辺 ⋃_Y {p(w_{Y,r}) | 0 ≤ r < k_Y}。各活動点 `i` の交互閉路 Y について、一周期の列挙
`c_Y(s) = σ^[s](μ_Y)`（`μ_Y` は def_matching_pair_component_minimum の最小元）の偶数番目 `c_Y(2r)`
（`r < n_Y/2 = k_Y`）の反転 w_{Y,r} = ι(c_Y(2r)) の台を集める。 -/
noncomputable def projectedCycleSupportUnion {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) : Set (Edge L) :=
  {e | ∃ i : {a : OrientedEdge L // a ∈ concreteTaggedActiveVertices D t}, ∃ r : ℕ,
      r < finitePermutationMinimalPeriod
          (matchingPairPermutation (concreteShortInvolution D t) (concreteLongInvolution D t))
          (matchingPairComponentMinimum (concreteShortInvolution D t)
            (concreteLongInvolution D t) i) / 2 ∧
      (reversal (finiteMapIterate
          (matchingPairPermutation (concreteShortInvolution D t) (concreteLongInvolution D t))
          (2 * r)
          (matchingPairComponentMinimum (concreteShortInvolution D t)
            (concreteLongInvolution D t) i)).val).1 = e}

/-- 本文の証明の準備の一つ目の段落。最小元 `m = μ_Y` から後続置換で `s` 回進んだ点が第一色であることと、
`s` が偶数であることは同値である。後続置換が置換であること（claim_matching_pair_permutation）は、
Lean では `σ` が置換の型を持つことに含まれる。 -/
theorem projectedCycle_iterate_color_iff_even {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (i : {a : OrientedEdge L // a ∈ concreteTaggedActiveVertices D t}) :
    let τ := concreteShortInvolution D t
    let υ := concreteLongInvolution D t
    let m := matchingPairComponentMinimum τ υ i
    let σ := matchingPairPermutation τ υ
    ∀ s : ℕ, finiteMapIterate σ s m ∈ matchingPairColor τ υ ↔ Even s := by
  intro τ υ m σ
  -- 本文: 最小元 `m` は合併 Y に属し（def_matching_pair_component_minimum）、`m` を含む合併は Y に等しい
  -- （claim_matching_pair_component_basepoint）ので、その最小元は `m` 自身。
  have hm : m ∈ matchingPairComponent τ υ i := matchingPairComponentMinimum_mem τ υ i
  have hmm : matchingPairComponentMinimum τ υ m = m :=
    matchingPairComponentMinimum_basepoint τ υ i m hm
  -- 本文: def_finite_permutation_orbit の零回の反復で自分の二歩軌道に属するので、
  -- def_matching_pair_coloring により `c(0) = m` は第一色。
  have hm0 : m ∈ matchingPairColor τ υ := by
    change m ∈ finitePermutationOrbit (matchingPairStep τ υ)
      (matchingPairComponentMinimum τ υ m)
    rw [hmm]
    exact ⟨0, Or.inl rfl⟩
  -- 本文: 後続のたびに色が反転する（claim_matching_pair_successor_color）ので、
  -- 反復回数 s についての帰納法。
  intro s
  induction s with
  | zero => exact ⟨fun _ => ⟨0, rfl⟩, fun _ => hm0⟩
  | succ s ih =>
    have hstep : finiteMapIterate σ (s + 1) m = σ (finiteMapIterate σ s m) :=
      Function.iterate_succ_apply' _ _ _
    rw [hstep, Nat.even_add_one, ← ih]
    exact matchingPairSuccessor_color τ υ _

/-- 本文の証明の準備の二つ目の段落。閉路の第一色の点 a は、一周期の列挙の偶数番目 c_Y(2r)
（0 ≤ r < k_Y）である。 -/
theorem projectedCycle_firstColor_enumeration {L : ℕ}
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (i x : {a : OrientedEdge L // a ∈ concreteTaggedActiveVertices D t}) :
    let τ := concreteShortInvolution D t
    let υ := concreteLongInvolution D t
    let m := matchingPairComponentMinimum τ υ i
    let σ := matchingPairPermutation τ υ
    x ∈ matchingPairComponent τ υ i → x ∈ matchingPairColor τ υ →
      ∃ r : ℕ, r < finitePermutationMinimalPeriod σ m / 2 ∧
        finiteMapIterate σ (2 * r) m = x := by
  intro τ υ m σ hx hxcolor
  -- 本文: claim_tagged_difference_alternating_cycle により Y は σ の μ_Y を通る軌道に等しく（`horbit`）、
  -- その軌道の点は一周期の列挙で尽くされる（本文は claim_finite_permutation_orbit_enumeration を引く。
  -- Lean は同じ列挙の全単射性を claim_tagged_difference_alternating_cycle の結論 `hbij` から取る）。
  obtain ⟨hnEven, hbij, horbit, -, -, -⟩ := taggedActive_alternatingCycle D t i
  have hparity := projectedCycle_iterate_color_iff_even D t i
  have hxo : x ∈ finitePermutationOrbit σ m := by
    rw [horbit]
    exact hx
  obtain ⟨s, hs⟩ := hbij.2 ⟨x, hxo⟩
  have hsx : finiteMapIterate σ s.val m = x := congrArg Subtype.val hs
  -- 本文: a は第一色なので s は偶数で、s = 2r。n_Y = 2k_Y なので r < k_Y。
  have heven : Even s.val := (hparity s.val).1 (hsx ▸ hxcolor)
  obtain ⟨r, hr⟩ := heven
  refine ⟨r, ?_, ?_⟩
  · have hlt : s.val < finitePermutationMinimalPeriod σ m := s.isLt
    have hn : Even (finitePermutationMinimalPeriod σ m) := hnEven
    obtain ⟨k, hk⟩ := hn
    show r < finitePermutationMinimalPeriod σ m / 2
    omega
  · rw [show 2 * r = s.val by omega]
    exact hsx

/-- 本文の主張「射影した閉歩道の台の合併は補辺になる」。準備（`projectedCycle_iterate_color_iff_even`、
`projectedCycle_firstColor_enumeration`）の後、本文どおり右辺から補辺への包含、補辺から右辺への包含
（第一色・第二色の場合分け）の順に示す。 -/
theorem projectedCycleSupportUnion_eq_complement {L : ℕ} (z : Qbar)
    (s : SpinStructure) (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0) :
    projectedCycleSupportUnion D t = ↑(taggedComplementEdges D t) := by
  classical
  let A := concreteTaggedActiveVertices D t
  let τ := concreteShortInvolution D t
  let υ := concreteLongInvolution D t
  let σ := matchingPairPermutation τ υ
  ext e
  constructor
  · -- 本文の右辺の元 e = p(w_{Y,r}) を取る段。
    rintro ⟨i, r, -, hedge⟩
    let c := finiteMapIterate σ (2 * r) (matchingPairComponentMinimum τ υ i)
    -- 本文の式鎖: e = p(w_{Y,r}) = p(ι(c_Y(2r))) = p(c_Y(2r))（def_edge_reversal）。
    have hbase : c.val.1 = e := by simpa only [reversal] using hedge
    -- 本文: c_Y(2r) は活動点なので（claim_tagged_difference_alternating_cycle。Lean では後続置換が
    -- 活動点の上の置換であることに含まれる）、claim_tagged_complement_active_vertices により e ∈ P(D,T)。
    have hactive : c.val.1 ∈ taggedComplementEdges D t :=
      (taggedComplement_iff_active_concrete z s D t ht hterm c.val).2
        ((taggedActiveByLabels_eq_concreteTaggedActiveVertices D t).symm ▸ c.property)
    simpa [hbase] using hactive
  · intro he
    -- 本文: def_oriented_edges の二方向のうち一つを取り、claim_tagged_complement_active_vertices により
    -- 活動点である。
    let a : OrientedEdge L := (e, false)
    have ha : a ∈ A := by
      dsimp [A]
      rw [← taggedActiveByLabels_eq_concreteTaggedActiveVertices D t]
      exact (taggedComplement_iff_active_concrete z s D t ht hterm a).1
        (by simpa [a] using he)
    let i : {a : OrientedEdge L // a ∈ A} := ⟨a, ha⟩
    -- 本文: claim_tagged_difference_cycle_cover によりある交互閉路 Y に属する。
    have hcover := (taggedActive_cycleCover D t).1
    by_cases hfirst : i ∈ matchingPairColor τ υ
    · -- 第一色の場合: 準備により i = c_Y(2r)。式鎖 e = p(i) = p(c_Y(2r)) = p(ι(c_Y(2r)))
      -- （def_edge_reversal）= p(w_{Y,r})。
      obtain ⟨r, hr, hri⟩ := projectedCycle_firstColor_enumeration D t i i (hcover i) hfirst
      refine ⟨i, r, hr, ?_⟩
      change (reversal (finiteMapIterate σ (2 * r)
        (matchingPairComponentMinimum τ υ i)).val).1 = e
      rw [hri]
      simp [i, a, reversal]
    · -- 第二色の場合: 長い相手 υ(i) は claim_matching_pair_second_coloring_alternates により第一色。
      let j := υ.val i
      have hjcolor : j ∈ matchingPairColor τ υ :=
        (matchingPairSecondColor_alternates τ υ i).2 hfirst
      have hjcycle : j ∈ concreteAlternatingComponent D t i := by
        change j ∈ matchingPairComponent τ υ i
        -- 本文: τ(i) は def_finite_permutation_orbit の零回の反復で自分の二歩軌道に属する。
        have hτ : τ.val i ∈ finitePermutationOrbit (matchingPairStep τ υ) (τ.val i) :=
          ⟨0, Or.inl rfl⟩
        -- 本文: claim_finite_permutation_orbit_invariant により、def_matching_pair_step の一歩
        -- υ(τ(τ(i))) も同じ二歩軌道に属する。
        have hp := (finitePermutationOrbit_invariant (matchingPairStep τ υ)
          (τ.val i) (τ.val i)).mpr hτ
        change υ.val (τ.val (τ.val i)) ∈
          finitePermutationOrbit (matchingPairStep τ υ) (τ.val i) at hp
        -- 本文: claim_perfect_matching_involution により τ(τ(i)) = i。
        rw [τ.property.2 i] at hp
        -- 本文: def_matching_pair_component により υ(i) は i と同じ閉路 Y に属する。
        exact Or.inr hp
      -- 本文: 準備により υ(i) = c_Y(2r)。
      obtain ⟨r, hr, hrj⟩ := projectedCycle_firstColor_enumeration D t i j hjcycle hjcolor
      refine ⟨i, r, hr, ?_⟩
      change (reversal (finiteMapIterate σ (2 * r)
        (matchingPairComponentMinimum τ υ i)).val).1 = e
      rw [hrj]
      -- 本文の式鎖: e = p(i) = p(ι(ι(i)))（claim_reversal_is_involution）= p(ι(c_Y(2r)))
      -- = p(w_{Y,r})。υ(i) = ι(i) は claim_reference_long_mate_reversal。
      change (reversal (perfectMatchingMate
        (⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩ :
          PerfectMatching (OrientedEdge L)) i.val)).1 = e
      rw [referenceLongMate_eq_reversal, reversal_involutive]

end Ising2DLambda.KacWard
