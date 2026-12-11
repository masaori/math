/-
具体版 `taggedMatchingTerm_quadraticCrossingWeight` を必要十分版
`tagged_matching_quadratic_crossing_weight_necSuf` の特殊化として得る。

必要十分版の四つの構造へ、具体的な対象を次のように入れる。
  閉路の点列（`ShortPairCycles`）: 向き付き辺、反転、交互閉路の最小元の集合、閉路の長さ、閉路の点 `c_Y(j)`、
    `D` の相手写像、短い標識の対の集合 `T`、活動点。各欄は具体版の補題
    （`taggedCyclePoint_mod`・`taggedCyclePoint_inj`・`taggedCycleWalk_pair_points`・`matchingOrientedPairs_snd`、
    `ascendingMatePair_mem_iff_active_from_necSuf`、軌道の列挙）で満たす。
  通過の幾何（`PassageGeometry`）: 始点・終点・方向番号（`ℤ/4ℤ`）・方向軸・後続辺・直進・横断。
  台（`CycleSupport`）: 無向辺への射影、補辺 `P`。`P = ⊔_Y P_Y` は `taggedCycleBaseEdge_image`。
  一歩の回転数（`StepTurningData`）: `stepTurning` と `ℤ → ℤ/4ℤ` の射影、`step_advances_direction`。
前提の閉路ごとの二次符号・族の二次符号・混合横断数は、具体版の
`edgeDistinctWalk_quadraticSign`・`torusQuadraticSign_walkFamily`・`closedWalkMutualCrossingNumber_eq_intersection`
を閉路の閉歩道 `γ_Y` へ適用して満たし、非零項の閉路の積は `taggedMatchingTerm_cycleWeight_from_necSuf` で満たす。
-/
import Ising2DLambda.KacWard.TaggedMatchingQuadraticCrossingWeight
import Ising2DLambda.KacWard.TaggedMatchingCycleWeightFromNecSuf
import Ising2DLambda.NecSuf.KacWard.TaggedMatchingQuadraticCrossingWeight

namespace Ising2DLambda.KacWard

open Finset Ising2DLambda.PartitionPolynomial Ising2DLambda.AlgebraicEigenvalue
open scoped Classical

section Data

variable {L : ℕ} [NeZero L]
variable (D : PerfectMatching (OrientedEdge L)) (t : Finset (OrientedEdge L × OrientedEdge L))

/-- 非零項の交互閉路の点列と短い標識の対。閉路は最小元で表す。 -/
noncomputable def taggedShortPairCycles (z : Qbar) (sp : SpinStructure)
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z sp p) *
        (∏ p ∈ t, gaugedShortContribution z sp p)) ≠ 0) :
    NecSuf.KacWard.QuadraticCrossingWeight.ShortPairCycles (OrientedEdge L)
      {m // m ∈ taggedCycleMinima D t} where
  rev := reversal
  rev_involutive := reversal_involutive
  s := (taggedCycleMinima D t).attach
  k m := taggedCycleLength D t m.1
  k_pos m := taggedCycleLength_pos D t m.1
  c m j := taggedCyclePoint D t m.1 j
  periodic m j := by
    rw [taggedCyclePoint_mod D t m.1 (j + 2 * taggedCycleLength D t m.1),
      taggedCyclePoint_mod D t m.1 j, taggedCycle_period_eq D t m.1, Nat.add_mod_right]
  inj m _ m' _ j j' hj hj' h := by
    obtain ⟨hmm, hjj⟩ := taggedCyclePoint_inj D t m.1 m'.1 m.2 m'.2 j j'
      (by rw [taggedCycle_period_eq]; exact hj) (by rw [taggedCycle_period_eq]; exact hj') h
    exact ⟨Subtype.ext hmm, hjj⟩
  even_step m _ r := by
    have h1 := (taggedCycleWalk_pair_points D t m.1 m.2 (r + 1)).1
    have h2 := (taggedCycleWalk_pair_points D t m.1 m.2 r).2.1
    rw [show 2 * r + 2 = 2 * (r + 1) by ring, ← h1, h2]
  mate := perfectMatchingMate D
  mate_involutive := perfectMatchingMate_involutive D
  mate_ne := perfectMatchingMate_ne D
  odd_step m _ r := (taggedCycleWalk_pair_points D t m.1 m.2 r).2.2
  t := t
  t_pairs p hp := ⟨(Finset.mem_filter.mp (ht hp)).2.1, matchingOrientedPairs_snd D p (ht hp)⟩
  act x := x ∈ concreteTaggedActiveVertices D t
  act_iff x := (ascendingMatePair_mem_iff_active_from_necSuf D t z sp ht hterm x).symm
  point_act m _ j := (finiteMapIterate (concreteAlternatingSuccessor D t) j m.1).2
  cover x hx := by
    -- 活動点 x を含む閉路を取り、軌道の列挙で x = c_Y(j)（j < 2k_Y）とする
    let τ := concreteShortInvolution D t
    let υ := concreteLongInvolution D t
    let xx : TaggedActive D t := ⟨x, hx⟩
    let m := matchingPairComponentMinimum τ υ xx
    have hm : m ∈ taggedCycleMinima D t := Finset.mem_image_of_mem _ (Finset.mem_univ _)
    have horbit : xx ∈ finitePermutationOrbit (concreteAlternatingSuccessor D t) m := by
      change xx ∈ finitePermutationOrbit (matchingPairPermutation τ υ) m
      rw [matchingPairPermutation_orbit_eq_component,
        matchingPairComponent_basepoint τ υ xx m (matchingPairComponentMinimum_mem τ υ xx)]
      exact Or.inl (finitePermutationOrbit_self_mem _ _)
    obtain ⟨j, hj⟩ := (finitePermutationOrbitEnumeration_bijective
      (concreteAlternatingSuccessor D t) m).2 ⟨xx, horbit⟩
    refine ⟨⟨m, hm⟩, Finset.mem_attach _ _, j.val, ?_, congrArg (fun y => y.1.1) hj⟩
    rw [← taggedCycle_period_eq D t m]
    exact j.isLt

/-- 向き付き辺の通過の幾何: 始点・終点・方向番号・方向軸・後続辺・直進・横断。 -/
def taggedPassageGeometry :
    NecSuf.KacWard.QuadraticCrossingWeight.PassageGeometry (reversal : OrientedEdge L → OrientedEdge L)
      (Vertex L) (ZMod 4) (ZMod 2) where
  src := orientedSource
  tgt := orientedTarget
  tgt_rev a := by rcases a with ⟨e, _ | _⟩ <;> rfl
  dir := directionNumber
  two := 2
  dir_rev := directionNumber_reversal
  two_add_two := by decide
  ax := directionAxis
  ax_add_two := directionAxis_add_two_of_table
  succ e f := f ∈ nonbacktrackingSuccessors e
  succ_iff e f := by simp [nonbacktrackingSuccessors]
  straight e f := stepTurning e f = 0
  straight_iff := stepTurning_eq_zero_iff
  cross := edgeTransverseCrossing
  cross_iff _ _ _ _ := Iff.rfl

/-- 閉路の辺の無向辺への射影と補辺 `P`。 -/
noncomputable def taggedCycleSupport (z : Qbar) (sp : SpinStructure)
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z sp p) *
        (∏ p ∈ t, gaugedShortContribution z sp p)) ≠ 0) :
    NecSuf.KacWard.QuadraticCrossingWeight.CycleSupport
      (taggedShortPairCycles D t z sp ht hterm).toCyclePoints (Edge L) where
  base := Prod.fst
  base_eq x y h := by
    rcases x with ⟨e, a⟩
    rcases y with ⟨f, b⟩
    simp only at h
    subst h
    cases a <;> cases b <;> simp [taggedShortPairCycles, reversal]
  distinct m _ r r' hr hr' h := by
    have hk := taggedCycleLength_pos D t m.1
    have hinj := taggedCycleMinWalk_injective D t m.1 m.2
    exact congrArg Fin.val (hinj (a₁ := ⟨r, by change r < taggedCycleLength D t m.1 at hr; omega⟩)
      (a₂ := ⟨r', by change r' < taggedCycleLength D t m.1 at hr'; omega⟩) h)
  P := taggedComplementEdges D t
  union e := by
    rw [← taggedCycleBaseEdge_image D t z sp ht hterm, Finset.mem_image]
    constructor
    · rintro ⟨⟨m, r⟩, ha, rfl⟩
      obtain ⟨hm, hr⟩ := Finset.mem_sigma.mp ha
      exact ⟨⟨m, hm⟩, Finset.mem_attach _ _, r, Finset.mem_range.mp hr, rfl⟩
    · rintro ⟨m, -, r, hr, rfl⟩
      exact ⟨⟨m.1, r⟩, Finset.mem_sigma.mpr ⟨m.2, Finset.mem_range.mpr hr⟩, rfl⟩

/-- 一歩の回転数と、方向番号の進み。 -/
def taggedStepTurningData :
    NecSuf.KacWard.QuadraticCrossingWeight.StepTurningData
      (taggedPassageGeometry (L := L)).succ (taggedPassageGeometry (L := L)).dir where
  one := 1
  one_ne_zero := by decide
  one_add_one_ne_zero := by decide
  τ := stepTurning
  τ_values e f := by
    unfold stepTurning
    split_ifs <;> simp
  proj := directionResidueProjection
  proj_zero := by simp [directionResidueProjection]
  proj_one := by simp [directionResidueProjection]
  proj_neg_one := by simp [directionResidueProjection]
  advance := step_advances_direction

end Data

/-- 列の対ごとの交差の和は、辺の台の列の対ごとの交差形式の和である。 -/
private theorem pairSum_eq_chainPairIntersectionSum {L : ℕ} [NeZero L] {ι : Type*}
    (f : ι → Finset (Edge L)) :
    ∀ l : List ι, NecSuf.KacWard.QuadraticCrossingWeight.pairSum
        (fun i j => evenEdgeChainIntersection L (f i) (f j)) l =
      chainPairIntersectionSum (l.map f)
  | [] => rfl
  | x :: xs => by
    rw [NecSuf.KacWard.QuadraticCrossingWeight.pairSum, List.map_cons, chainPairIntersectionSum,
      pairSum_eq_chainPairIntersectionSum f xs, List.map_map]
    rfl

theorem taggedMatchingTerm_quadraticCrossingWeight_from_necSuf {L : ℕ} [NeZero L] (z : Qbar)
    (hz : z ^ (4 : ℕ) = -1) (s : SpinStructure) (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0) :
    matchingSignPolynomial D *
        ((-1 : Polynomial Qbar) ^ t.card *
          (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
          (∏ p ∈ t, gaugedShortContribution z s p)) =
      qbarConst (((torusQuadraticSign s.1 s.2
          (decide ((edgeSetSeamParities (taggedComplementEdges D t)).1 = 1))
          (decide ((edgeSetSeamParities (taggedComplementEdges D t)).2 = 1)) : ℤ) : Qbar) *
        (-1 : Qbar) ^ shortPairCrossingNumber t) *
      Polynomial.X ^ (taggedComplementEdges D t).card := by
  have hz0 : z ≠ 0 := by
    intro h
    rw [h] at hz
    norm_num at hz
  set C := taggedShortPairCycles D t z s ht hterm with hC
  set Γ := taggedPassageGeometry (L := L) with hΓ
  set S := taggedCycleSupport D t z s ht hterm with hS
  set T := taggedStepTurningData (L := L) with hT
  set γ := taggedCycleWalkData D t z s ht hterm with hγ
  set Q : ℕ → ℕ → Qbar := fun a b =>
    ((torusQuadraticSign s.1 s.2 (decide (a = 1)) (decide (b = 1)) : ℤ) : Qbar) with hQ
  set I : {m // m ∈ taggedCycleMinima D t} → {m // m ∈ taggedCycleMinima D t} → ZMod 2 :=
    fun i j => evenEdgeChainIntersection L (γ i).support (γ j).support with hI
  -- 閉路 Y の長さは k_Y = (k_Y − 1) + 1
  have hn : ∀ m : {m // m ∈ taggedCycleMinima D t},
      taggedCycleLength D t m.1 = taggedCycleLength D t m.1 - 1 + 1 := fun m => by
    have := taggedCycleLength_pos D t m.1
    omega
  -- 閉歩道 γ_Y の切断線偶奇は閉路の添字にわたる指示子の和
  have hseamF : ∀ (m : {m // m ∈ taggedCycleMinima D t}),
      edgeSequenceSeamParities
          (List.ofFn (taggedCycleFinWalk D t m.1 (taggedCycleLength D t m.1 - 1))) = ((∑ r ∈ Finset.range (taggedCycleLength D t m.1),
          horizontalSeamParity (((taggedCycleWalk D t m.1 r).1, false) : OrientedEdge L)) % 2,
        (∑ r ∈ Finset.range (taggedCycleLength D t m.1),
          verticalSeamParity (((taggedCycleWalk D t m.1 r).1, false) : OrientedEdge L)) % 2) := by
    intro m
    rw [edgeSequenceSeamParities_apply, taggedCycleFinWalk_indicator_sum,
      taggedCycleFinWalk_indicator_sum]
    rfl
  have hseam : ∀ (m : {m // m ∈ taggedCycleMinima D t}),
      (γ m).seam = ((∑ r ∈ Finset.range (taggedCycleLength D t m.1),
          horizontalSeamParity (((taggedCycleWalk D t m.1 r).1, false) : OrientedEdge L)) % 2,
        (∑ r ∈ Finset.range (taggedCycleLength D t m.1),
          verticalSeamParity (((taggedCycleWalk D t m.1 r).1, false) : OrientedEdge L)) % 2) :=
    hseamF
  -- 同じ閉路内・二閉路間の横断対の個数は、必要十分版の数え方と同じもの
  have hself : ∀ m, cycleSelfCross D t m.1 = C.selfCross Γ m := fun m => by
    unfold cycleSelfCross NecSuf.KacWard.QuadraticCrossingWeight.ShortPairCycles.selfCross
    congr 1
  have hmc : ∀ m m', cycleMutualCross D t m.1 m'.1 = C.mutualCross Γ m m' := fun m m' => by
    unfold cycleMutualCross NecSuf.KacWard.QuadraticCrossingWeight.ShortPairCycles.mutualCross
    congr 1
  have hcross : C.crossingCount Γ = shortPairCrossingNumber t := by
    unfold shortPairCrossingNumber NecSuf.KacWard.QuadraticCrossingWeight.ShortPairCycles.crossingCount
    congr 1
  -- claim_projected_edge_cycle_nonbacktracking: 各閉路の閉歩道の隣接二辺は後続辺
  have hsucc : ∀ i ∈ C.s, ∀ r < C.k i, Γ.succ (C.walk i r) (C.walk i (r + 1)) := by
    intro m _ r hr
    change r < taggedCycleLength D t m.1 at hr
    change taggedCycleWalk D t m.1 (r + 1) ∈ nonbacktrackingSuccessors (taggedCycleWalk D t m.1 r)
    have hcl := taggedCycleMinWalk_closed D t z s ht hterm m.1 m.2
    have hwrap : taggedCycleWalk D t m.1 (taggedCycleLength D t m.1 - 1 + 1) =
        taggedCycleWalk D t m.1 0 := by
      have := taggedCycleWalk_periodic D t m.1 0
      rw [Nat.zero_add, hn m] at this
      exact this
    rcases Nat.lt_succ_iff_lt_or_eq.mp (show r < taggedCycleLength D t m.1 - 1 + 1 by omega)
      with hlt | rfl
    · have := hcl.1 ⟨r, hlt⟩
      simpa [taggedCycleFinWalk] using this
    · have := hcl.2
      simp only [taggedCycleFinWalk, Fin.val_last, Fin.val_zero] at this
      rw [hwrap]
      exact this
  -- claim_edge_distinct_walk_quadratic_sign を各閉路の閉歩道 γ_Y へ適用する
  have hqs : ∀ i ∈ C.s,
      -(∏ r ∈ Finset.range (C.k i), ((twistSign s (C.walk i r) : ℤ) : Qbar)) *
          z ^ (∑ r ∈ Finset.range (C.k i), T.τ (C.walk i r) (C.walk i (r + 1))) =
        Q ((∑ r ∈ Finset.range (C.k i),
              horizontalSeamParity ((S.base (C.walk i r), false) : OrientedEdge L)) % 2)
            ((∑ r ∈ Finset.range (C.k i),
              verticalSeamParity ((S.base (C.walk i r), false) : OrientedEdge L)) % 2) *
          (-1 : Qbar) ^ C.selfCross Γ i := by
    intro m _
    have hcl := taggedCycleMinWalk_closed D t z s ht hterm m.1 m.2
    have hq := edgeDistinctWalk_quadraticSign s hz _ hcl (taggedCycleMinWalk_injective D t m.1 m.2)
    have hprod : (∏ r ∈ Finset.range (taggedCycleLength D t m.1),
        ((twistSign s (taggedCycleWalk D t m.1 r) : ℤ) : Qbar)) =
        ∏ r, ((twistSign s (taggedCycleFinWalk D t m.1 (taggedCycleLength D t m.1 - 1) r) : ℤ) :
          Qbar) := by
      conv_lhs => rw [hn m]
      exact (Fin.prod_univ_eq_prod_range
        (fun r => ((twistSign s (taggedCycleWalk D t m.1 r) : ℤ) : Qbar)) _).symm
    have hturn : (∑ r ∈ Finset.range (taggedCycleLength D t m.1),
        stepTurning (taggedCycleWalk D t m.1 r) (taggedCycleWalk D t m.1 (r + 1))) =
        cyclicTotalTurning _ hcl := by
      have hwrap : taggedCycleWalk D t m.1 (taggedCycleLength D t m.1 - 1 + 1) =
          taggedCycleWalk D t m.1 0 := by
        have := taggedCycleWalk_periodic D t m.1 0
        rw [Nat.zero_add, hn m] at this
        exact this
      rw [cyclicTotalTurning_eq, edgeSequenceTotalTurning_eq]
      conv_lhs => rw [hn m, Finset.sum_range_succ]
      congr 1
      · rw [← Fin.sum_univ_eq_sum_range
          (fun r => stepTurning (taggedCycleWalk D t m.1 r) (taggedCycleWalk D t m.1 (r + 1)))]
        rfl
      · simp only [taggedCycleFinWalk, Fin.val_last, Fin.val_zero]
        rw [hwrap]
    rw [hseamF m, cycleSelfCross_eq_crossingNumber D t m.1 _ (hn m) hcl, hself m, ← hprod, ← hturn] at hq
    exact hq
  -- claim_walk_family_quadratic_sign_product を閉路の閉歩道の列へ適用する
  have hfamily : ∀ l : List {m // m ∈ taggedCycleMinima D t}, (∀ i ∈ l, i ∈ C.s) →
      Q ((l.map fun i => (∑ r ∈ Finset.range (C.k i),
            horizontalSeamParity ((S.base (C.walk i r), false) : OrientedEdge L)) % 2).sum % 2)
          ((l.map fun i => (∑ r ∈ Finset.range (C.k i),
            verticalSeamParity ((S.base (C.walk i r), false) : OrientedEdge L)) % 2).sum % 2) =
        (-1 : Qbar) ^ (NecSuf.KacWard.QuadraticCrossingWeight.pairSum I l).val *
          (l.map fun i => Q ((∑ r ∈ Finset.range (C.k i),
              horizontalSeamParity ((S.base (C.walk i r), false) : OrientedEdge L)) % 2)
            ((∑ r ∈ Finset.range (C.k i),
              verticalSeamParity ((S.base (C.walk i r), false) : OrientedEdge L)) % 2)).prod := by
    intro l _
    have hinj : ∀ δ ∈ l.map γ, Function.Injective fun r => (δ.walk r).1 := by
      intro δ hδ
      obtain ⟨m, _, rfl⟩ := List.mem_map.mp hδ
      exact taggedCycleMinWalk_injective D t m.1 m.2
    have hfam := torusQuadraticSign_walkFamily s.1 s.2 (l.map γ) hinj
    simp only [List.map_map, Function.comp_def] at hfam
    rw [← pairSum_eq_chainPairIntersectionSum (fun m => (γ m).support) l] at hfam
    simp only [hseam] at hfam
    exact hfam
  -- claim_disjoint_walk_mutual_crossing_intersection を二つの閉路の閉歩道へ適用する
  have hmutual : ∀ i ∈ C.s, ∀ j ∈ C.s, (∀ r r', S.base (C.walk i r) ≠ S.base (C.walk j r')) →
      ((C.mutualCross Γ i j : ℕ) : ZMod 2) = I i j := by
    intro m _ m' _ hdisj
    have h := closedWalkMutualCrossingNumber_eq_intersection (γ m).walk (γ m).closed
      (γ m').walk (γ m').closed (taggedCycleMinWalk_injective D t m.1 m.2)
      (taggedCycleMinWalk_injective D t m'.1 m'.2) (fun r r' => hdisj r.val r'.val)
    have h2 : closedWalkMutualCrossingNumber (γ m).walk (γ m).closed (γ m').walk (γ m').closed =
        C.mutualCross Γ m m' :=
      (cycleMutualCross_eq_mutualCrossingNumber D t m.1 m'.1 _ _ (hn m) (hn m')
        (γ m).closed (γ m').closed).trans (hmc m m')
    rw [h2] at h
    exact h
  -- claim_tagged_matching_cycle_weight: 非零項は閉路ごとの −X^{k_Y} C(Φ_Y) の積
  have hcw := taggedMatchingTerm_cycleWeight_from_necSuf z hz s D t ht hterm
  have hrot : ∀ e f : OrientedEdge L, rotationPhase z e f =
      NecSuf.KacWard.QuadraticCrossingWeight.rotationPhaseOf Γ.dir T.one z e f := fun e f => by
    unfold rotationPhase NecSuf.KacWard.QuadraticCrossingWeight.rotationPhaseOf
    convert rfl <;> rfl
  have hlist : ∀ (F : TaggedActive D t → Polynomial Qbar) (l : List (TaggedActive D t)),
      l.Nodup → l.toFinset = taggedCycleMinima D t →
        (l.map F).prod = ∏ m ∈ (taggedCycleMinima D t).attach, F m.1 := by
    intro F l hnd hl
    rw [Finset.prod_attach (taggedCycleMinima D t) F, ← hl, List.prod_toFinset F hnd]
  have hlist' : ∀ (F : {m // m ∈ taggedCycleMinima D t} → Polynomial Qbar),
      ((C.s.sort (· ≤ ·)).map F).prod = ∏ m ∈ (taggedCycleMinima D t).attach, F m := by
    intro F
    rw [← List.prod_toFinset F (Finset.sort_nodup C.s (· ≤ ·)), Finset.sort_toFinset]
    rfl
  have hterm' := hcw.trans ((hlist _ _ (by convert Finset.sort_nodup (taggedCycleMinima D t) (· ≤ ·))
    (by convert Finset.sort_toFinset (taggedCycleMinima D t) (· ≤ ·))).trans (hlist' _).symm)
  simp only [hrot] at hterm'
  have key := NecSuf.KacWard.tagged_matching_quadratic_crossing_weight_necSuf C Γ S T
    Polynomial.C Polynomial.X z hz0 (fun x => ((twistSign s x : ℤ) : Qbar))
    (fun x => by
      -- ねじれ符号は (−1) の冪
      unfold twistSign
      push_cast
      exact pow_ne_zero _ (by norm_num)) hsucc Q
    (fun e => horizontalSeamParity ((e, false) : OrientedEdge L))
    (fun e => verticalSeamParity ((e, false) : OrientedEdge L)) I _ hqs hfamily hmutual hterm'
  rw [key, hcross]
  rfl

end Ising2DLambda.KacWard
