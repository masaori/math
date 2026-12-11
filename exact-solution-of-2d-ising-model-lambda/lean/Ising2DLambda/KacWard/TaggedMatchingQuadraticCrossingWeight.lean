/-
「非零項の位相は補辺の二次符号と短い対の横断数に等しい」（`claim_tagged_matching_quadratic_crossing_weight`）の
具体版。実際の非零項 `(D, T)` について

  `M_{D,T}(x) = C(χ_{a,b}(h(P), v(P)) (−1)^{t(D,T)}) x^{|P|}`

を、本文の証明の段の順に示す。閉路 Y は最小元 `m ∈ taggedCycleMinima` で表す。

  人手証明の段                                           このファイル・引く具体版
  準備: 点列を最小元から読み、γ_Y は閉じた非後退辺列で無向辺は相異なる
    （claim_projected_edge_cycle_nonbacktracking・claim_projected_cycle_distinct_edges）
                                                         `taggedCycleWalkData`・`taggedCycleMinWalk_injective`
  補辺 P の切断線偶奇 h(P), v(P)（def_seam_parities）     `edgeSetSeamParities`
  P_Y は互いに素（相異なる閉路は点を共有しない）           `taggedCycleWalk_edge_ne`
  P = ⊔_Y P_Y（claim_projected_cycle_support_union）       `taggedCycleBaseEdge_injOn`・
                                                         `taggedCycleBaseEdge_image`
                                                         （`projectedCycleSupportUnion_eq_complement`）
  |P| = Σ_Y k_Y（|P_Y| = k_Y と非交和）                   `taggedComplementEdges_card`
  h(P), v(P) は閉路ごとの切断線偶奇の和（指示子の和は台の非交和で加わる）
                                                         `taggedCycleSeam_sum_mod`
  短い対と通過の一対一対応と横断対の分割
    t(D,T) = Σ_Y c(γ_Y) + Σ_{Y<Y'} c_mut(γ_Y, γ_Y')      `shortPairCrossingNumber_cycleSplit`
  二次符号の積の式鎖の一行目・二行目                       `taggedCycleFamily_quadraticSign`
  最後の式鎖の一行目（claim_tagged_matching_cycle_weight）  `taggedMatchingTerm_cycleWeight`
  最後の式鎖の二行目から五行目（各閉路の因子。四行目の C の加法逆元の保存は
    `Polynomial.C_neg`）                                  `taggedCyclePhase_quadraticSign`
  最後の式鎖の六行目（C の積の保存と有限積の分配律）       本文の主張の証明の calc の二段目
  最後の式鎖の七行目（二次符号の積の式鎖の三行目で t(D,T) へ戻す）と
    八行目（|P| = Σ_Y k_Y）                              本文の主張の証明の calc の三段目
  本文の主張                                             `taggedMatchingTerm_quadraticCrossingWeight`

住処は有限集合・`ℕ`・`ℤ`・`Qbar`・`Qbar[X]` で、ℝ / ℂ は現れない。必要十分版を呼ばない。
-/
import Ising2DLambda.KacWard.TaggedCycleFamilyQuadraticSign
import Ising2DLambda.KacWard.TaggedComplementActiveVerticesConcrete
import Ising2DLambda.KacWard.TaggedComplementActiveVertices
import Ising2DLambda.KacWard.ProjectedCycleSupportUnion

namespace Ising2DLambda.KacWard

open Finset Ising2DLambda.PartitionPolynomial Ising2DLambda.AlgebraicEigenvalue
open scoped Classical

variable {L : ℕ}

/-- 無向辺の集合 `P` の横・縦の切断線偶奇 `h(P), v(P) ∈ {0, 1}`（主張文の定義。`def_seam_parities` の指示子の和）。
    指示子は向きに依らないので、無向辺 `e` を向き `0` の向き付き辺 `(e, false)` で読む。 -/
def edgeSetSeamParities (P : Finset (Edge L)) : ℕ × ℕ :=
  ((∑ e ∈ P, horizontalSeamParity ((e, false) : OrientedEdge L)) % 2,
    (∑ e ∈ P, verticalSeamParity ((e, false) : OrientedEdge L)) % 2)

/-- 切断線指示子は無向辺だけで決まる。 -/
theorem horizontalSeamParity_base (x : OrientedEdge L) :
    horizontalSeamParity x = horizontalSeamParity ((x.1, false) : OrientedEdge L) := rfl

/-- 切断線指示子は無向辺だけで決まる。 -/
theorem verticalSeamParity_base (x : OrientedEdge L) :
    verticalSeamParity x = verticalSeamParity ((x.1, false) : OrientedEdge L) := rfl

section Cycles

variable [NeZero L]
variable (D : PerfectMatching (OrientedEdge L)) (t : Finset (OrientedEdge L × OrientedEdge L))

/-- 閉路の添字 `(Y, r)` から、閉歩道 `γ_Y` の第 `r` 辺 `e_{Y,r}` の無向辺への写像は単射である
    （各閉路の中は `claim_projected_cycle_distinct_edges`、相異なる閉路の間は `P_Y` が互いに素であること）。 -/
theorem taggedCycleBaseEdge_injOn :
    Set.InjOn (fun a : (_ : TaggedActive D t) × ℕ => (taggedCycleWalk D t a.1 a.2).1)
      (taggedCycleIndices D t) := by
  rintro ⟨ma, ra⟩ ha ⟨mb, rb⟩ hb hab
  obtain ⟨hma, hra⟩ := Finset.mem_sigma.mp ha
  obtain ⟨hmb, hrb⟩ := Finset.mem_sigma.mp hb
  have hra' : ra < taggedCycleLength D t ma := Finset.mem_range.mp hra
  have hrb' : rb < taggedCycleLength D t mb := Finset.mem_range.mp hrb
  by_cases hm : ma = mb
  · subst hm
    have hk := taggedCycleLength_pos D t ma
    have hinj := taggedCycleMinWalk_injective D t ma hma
    have hr := congrArg Fin.val
      (@hinj ⟨ra, by omega⟩ ⟨rb, by omega⟩ hab)
    simp only at hr
    subst hr
    rfl
  · exact absurd hab (taggedCycleWalk_edge_ne D t ma mb hma hmb hm ra rb)

/-- `P = ⊔_Y P_Y`: 閉路の辺の無向辺の全体は補辺 `P` に等しい（`claim_projected_cycle_support_union` の具体版
    `projectedCycleSupportUnion_eq_complement` を、閉路を最小元で表した添字で読む）。 -/
theorem taggedCycleBaseEdge_image (z : Qbar) (s : SpinStructure)
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0) :
    (taggedCycleIndices D t).image (fun a => (taggedCycleWalk D t a.1 a.2).1) =
      taggedComplementEdges D t := by
  have hunion := projectedCycleSupportUnion_eq_complement z s D t ht hterm
  ext e
  have he : e ∈ taggedComplementEdges D t ↔ e ∈ projectedCycleSupportUnion D t := by
    rw [hunion, Finset.mem_coe]
  rw [he, projectedCycleSupportUnion, Set.mem_setOf_eq]
  constructor
  · -- 閉路 `Y`（最小元 `μ_Y`）の第 `r` 辺 `e_{Y,r} = ι(c_Y(2r))` は台の合併の元
    intro h
    obtain ⟨⟨m, r⟩, ha, rfl⟩ := Finset.mem_image.mp h
    obtain ⟨hm, hr⟩ := Finset.mem_sigma.mp ha
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hm
    exact ⟨i, r, Finset.mem_range.mp hr, rfl⟩
  · -- 台の合併の元は、活動点 `i` の閉路の最小元から読んだ第 `r` 辺
    rintro ⟨i, r, hr, rfl⟩
    exact Finset.mem_image.mpr
      ⟨⟨matchingPairComponentMinimum (concreteShortInvolution D t) (concreteLongInvolution D t) i, r⟩,
        Finset.mem_sigma.mpr ⟨Finset.mem_image_of_mem _ (Finset.mem_univ _), Finset.mem_range.mpr hr⟩,
        rfl⟩

/-- 閉歩道 `γ_Y` の辺列に沿う指示子の和は、閉路の添字 `0 ≤ r < k_Y` にわたる和である。 -/
theorem taggedCycleFinWalk_indicator_sum (c : OrientedEdge L → ℕ) (m : TaggedActive D t) :
    ((List.ofFn (taggedCycleFinWalk D t m (taggedCycleLength D t m - 1))).map c).sum =
      ∑ r ∈ Finset.range (taggedCycleLength D t m), c (taggedCycleWalk D t m r) := by
  have hk := taggedCycleLength_pos D t m
  rw [List.map_ofFn, List.sum_ofFn, ← Fin.sum_univ_eq_sum_range (fun r => c (taggedCycleWalk D t m r)),
    show taggedCycleLength D t m = taggedCycleLength D t m - 1 + 1 by omega]
  rfl

/-- 本文の `h(P) = (Σ_Y h(γ_Y)) mod 2`、`v(P) = (Σ_Y v(γ_Y)) mod 2`: `def_seam_parities` の指示子の和は
    台の非交和 `P = ⊔_Y P_Y` で加わる。 -/
theorem taggedCycleSeam_sum_mod (z : Qbar) (s : SpinStructure)
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0) :
    (∑ m ∈ (taggedCycleMinima D t).attach,
        (taggedCycleWalkData D t z s ht hterm m).seam.1) % 2 =
      (edgeSetSeamParities (taggedComplementEdges D t)).1 ∧
    (∑ m ∈ (taggedCycleMinima D t).attach,
        (taggedCycleWalkData D t z s ht hterm m).seam.2) % 2 =
      (edgeSetSeamParities (taggedComplementEdges D t)).2 := by
  have key : ∀ c : OrientedEdge L → ℕ, (∀ x : OrientedEdge L, c x = c ((x.1, false) : OrientedEdge L)) →
      (∑ m ∈ (taggedCycleMinima D t).attach,
          ((List.ofFn (taggedCycleWalkData D t z s ht hterm m).walk).map c).sum % 2) % 2 =
        (∑ e ∈ taggedComplementEdges D t, c ((e, false) : OrientedEdge L)) % 2 := by
    intro c hc
    rw [← Finset.sum_nat_mod, ← taggedCycleBaseEdge_image D t z s ht hterm,
      Finset.sum_image (taggedCycleBaseEdge_injOn D t)]
    congr 1
    rw [taggedCycleIndices, Finset.sum_sigma,
      ← Finset.sum_attach (taggedCycleMinima D t)]
    refine Finset.sum_congr rfl fun m _ => ?_
    exact (taggedCycleFinWalk_indicator_sum D t c m.1).trans (Finset.sum_congr rfl fun r _ => hc _)
  refine ⟨?_, ?_⟩
  · simp only [ClosedNonbacktrackingWalkData.seam, edgeSequenceSeamParities_apply, edgeSetSeamParities]
    exact key horizontalSeamParity horizontalSeamParity_base
  · simp only [ClosedNonbacktrackingWalkData.seam, edgeSequenceSeamParities_apply, edgeSetSeamParities]
    exact key verticalSeamParity verticalSeamParity_base

/-- 本文の `|P| = Σ_Y k_Y`: `γ_Y` の無向辺は相異なるので `|P_Y| = k_Y` であり、`P = ⊔_Y P_Y` である。 -/
theorem taggedComplementEdges_card (z : Qbar) (s : SpinStructure)
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0) :
    (taggedComplementEdges D t).card =
      ∑ m ∈ (taggedCycleMinima D t).attach, taggedCycleLength D t m.1 := by
  rw [← taggedCycleBaseEdge_image D t z s ht hterm,
    Finset.card_image_of_injOn (taggedCycleBaseEdge_injOn D t), taggedCycleIndices,
    Finset.card_sigma, ← Finset.sum_attach (taggedCycleMinima D t)]
  simp only [Finset.card_range]

/-- 最後の式鎖の二行目から五行目を、最小元で表した閉路について読んだ形:
    `−Π_r ε(e_{Y,r+1}) ρ(e_{Y,r}, e_{Y,r+1}) = χ_{a,b}(h(γ_Y), v(γ_Y)) (−1)^{c(γ_Y)}`。 -/
theorem taggedCyclePhase_quadraticSign_minimum {z : Qbar} (hz4 : z ^ 4 = -1) (s : SpinStructure)
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0)
    (m : {m // m ∈ taggedCycleMinima D t}) :
    -taggedCyclePhase z s D t m.1 =
      ((torusQuadraticSign s.1 s.2 (decide ((taggedCycleWalkData D t z s ht hterm m).seam.1 = 1))
          (decide ((taggedCycleWalkData D t z s ht hterm m).seam.2 = 1)) : ℤ) : Qbar) *
        (-1 : Qbar) ^ (taggedCycleWalkData D t z s ht hterm m).crossing := by
  obtain ⟨m, hm⟩ := m
  obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hm
  have hn : taggedCycleLength D t
      (matchingPairComponentMinimum (concreteShortInvolution D t) (concreteLongInvolution D t) i) =
      (taggedCycleLength D t
        (matchingPairComponentMinimum (concreteShortInvolution D t)
          (concreteLongInvolution D t) i) - 1) + 1 := by
    have := taggedCycleLength_pos D t
      (matchingPairComponentMinimum (concreteShortInvolution D t) (concreteLongInvolution D t) i)
    omega
  exact taggedCyclePhase_quadraticSign D t hz4 s ht hterm i _ hn

/-- 本文の主張: 非零項 `(D, T)` について `M_{D,T}(x) = C(χ_{a,b}(h(P), v(P)) (−1)^{t(D,T)}) x^{|P|}`。
    `P` は補辺 `taggedComplementEdges D t`、`t(D,T)` は短い標識の対の横断対の個数 `shortPairCrossingNumber t`。 -/
theorem taggedMatchingTerm_quadraticCrossingWeight (z : Qbar) (hz : z ^ (4 : ℕ) = -1) (s : SpinStructure)
    (ht : t ⊆ matchingOrientedPairs D)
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
  have hseam := taggedCycleSeam_sum_mod D t z s ht hterm
  have hcard := taggedComplementEdges_card D t z s ht hterm
  have hsplit := shortPairCrossingNumber_cycleSplit D t z s ht hterm
  have hfam := taggedCycleFamily_quadraticSign D t z s ht hterm s.1 s.2
  -- 列の積を閉路の集合にわたる積へ移す
  have hlist : ∀ (F : TaggedActive D t → Polynomial Qbar) (l : List (TaggedActive D t)),
      l.Nodup → l.toFinset = taggedCycleMinima D t →
        (l.map F).prod = ∏ m ∈ (taggedCycleMinima D t).attach, F m.1 := by
    intro F l hnd hl
    rw [Finset.prod_attach (taggedCycleMinima D t) F, ← hl, List.prod_toFinset F hnd]
  -- 最後の式鎖の一行目（claim_tagged_matching_cycle_weight）
  rw [taggedMatchingTerm_cycleWeight z hz s D t ht hterm]
  calc _
    _ = ∏ m ∈ (taggedCycleMinima D t).attach, Polynomial.X ^ taggedCycleLength D t m.1 *
          qbarConst (((torusQuadraticSign s.1 s.2
              (decide ((taggedCycleWalkData D t z s ht hterm m).seam.1 = 1))
              (decide ((taggedCycleWalkData D t z s ht hterm m).seam.2 = 1)) : ℤ) : Qbar) *
            (-1 : Qbar) ^ (taggedCycleWalkData D t z s ht hterm m).crossing) := by
        -- 最後の式鎖の二行目から五行目（各閉路の因子。四行目は C の加法逆元の保存 `Polynomial.C_neg`）
        refine (hlist _ _ (by convert Finset.sort_nodup (taggedCycleMinima D t) (· ≤ ·))
          (by convert Finset.sort_toFinset (taggedCycleMinima D t) (· ≤ ·))).trans ?_
        refine Finset.prod_congr rfl fun m _ => ?_
        rw [← taggedCyclePhase_quadraticSign_minimum D t hz s ht hterm m]
        simp only [taggedCyclePhase, qbarConst, Polynomial.C_neg]
        ring
    _ = Polynomial.X ^ (∑ m ∈ (taggedCycleMinima D t).attach, taggedCycleLength D t m.1) *
          qbarConst (∏ m ∈ (taggedCycleMinima D t).attach,
            ((torusQuadraticSign s.1 s.2
              (decide ((taggedCycleWalkData D t z s ht hterm m).seam.1 = 1))
              (decide ((taggedCycleWalkData D t z s ht hterm m).seam.2 = 1)) : ℤ) : Qbar) *
            (-1 : Qbar) ^ (taggedCycleWalkData D t z s ht hterm m).crossing) := by
        -- 最後の式鎖の六行目（C の積の保存と有限積の分配律。X の冪の積は指数の和の冪）
        simp only [qbarConst]
        rw [Finset.prod_mul_distrib, Finset.prod_pow_eq_pow_sum, map_prod]
    _ = Polynomial.X ^ (taggedComplementEdges D t).card *
          qbarConst (((torusQuadraticSign s.1 s.2
            (decide ((edgeSetSeamParities (taggedComplementEdges D t)).1 = 1))
            (decide ((edgeSetSeamParities (taggedComplementEdges D t)).2 = 1)) : ℤ) : Qbar) *
          (-1 : Qbar) ^ shortPairCrossingNumber t) := by
        -- 最後の式鎖の七行目（二次符号の積の式鎖: 一・二行目 hfam、三行目 hsplit、切断線偶奇の和 hseam）と
        -- 八行目（|P| = Σ_Y k_Y、hcard）
        rw [hfam, hsplit, ← hseam.1, ← hseam.2, hcard]
        rfl
    _ = _ := mul_comm _ _

end Cycles

end Ising2DLambda.KacWard
