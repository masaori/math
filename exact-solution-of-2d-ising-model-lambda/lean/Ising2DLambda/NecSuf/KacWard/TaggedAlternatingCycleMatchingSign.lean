/-
「交互閉路ごとの向き直しが二つのマッチングの符号比を与える」の、実際の交互閉路への接続の段の必要十分版。
具体版と同じ手順（最小元から読んだ閉路の点列、共通対の昇順の列、色の偶奇による対の帰属、
閉路の点の相異と被覆）を、次の一般の対象で行う。

* 点の集合: 有限線型順序 J。向き付き辺であること、辞書式順序であることは使わない。
* 二つのマッチング: 任意の完全マッチング D と D₀。D₀ が反転対の基準マッチングであることは使わない。
* 活動点: 任意の部分集合 A と、その上の二つの不動点のない対合 τ, υ で、値がそれぞれ D, D₀ の相手で
  あるもの（hτ, hυ）。これで A は両方の相手で閉じる。標識付き対称差から A を作ることは使わない。
* A の外では D₀ の相手が D の相手に等しいこと（hout）。外すと共通対が D₀ の対にならない。
* 端点列の値は端点列の符号の段の必要十分版と同じ一般の F で、隣接交換で負になること（hswap）と
  sgn_F(D) の平方が一であること（hsD）だけを使う。
-/
import Ising2DLambda.NecSuf.KacWard.AlternatingCycleMatchingSign
import Ising2DLambda.NecSuf.AlgebraicEigenvalue.MatchingPairColoring
import Ising2DLambda.NecSuf.AlgebraicEigenvalue.MatchingPairEvenOrbit
import Ising2DLambda.NecSuf.AlgebraicEigenvalue.PeriodicTwoWayOrbit
import Ising2DLambda.NecSuf.AlgebraicEigenvalue.MatchingPairMinimumOrbit
import Ising2DLambda.NecSuf.AlgebraicEigenvalue.PermutationOrbitMinimum
import Ising2DLambda.NecSuf.KacWard.MatchingPairOutsideEnumeration

namespace Ising2DLambda.NecSuf.KacWard

attribute [local instance] Classical.propDecidable

variable {J : Type*} [Fintype J] [LinearOrder J]

/-- 周期の終点が始点に戻る点列を一つ左へ巡回移動する。 -/
private theorem rotate_range_of_period {K : Type*} (n : ℕ) (f : ℕ → K)
    (hn : 0 < n) (hper : f n = f 0) :
    ((List.range n).map f).rotate 1 =
      (List.range n).map (fun r => f (r + 1)) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hn
  simp only [zero_add] at hper ⊢
  conv_lhs => rw [List.range_succ_eq_map, List.map_cons, List.map_map, List.rotate_cons_succ,
    List.rotate_zero]
  rw [List.range_succ, List.map_append, List.map_singleton, hper]
  rfl

/-- 周期と反復を指定した軌道を、始点から一周期だけ読む点列。 -/
def cyclePointsOf {K : Type*} (period : K → ℕ) (iterate : ℕ → K → K)
    (point : K → J) (m : K) : List J :=
  (List.range (period m)).map (fun r => point (iterate r m))

/-- 各点から選んだ代表点の集合。成分の最小元を選ぶ場合に閉路の最小元集合となる。 -/
noncomputable def cycleMinimaOf {K : Type*} [Fintype K] (minimum : K → K) : Finset K := by
  classical
  exact Finset.univ.image minimum

theorem mem_cycleMinimaOf {K : Type*} [Fintype K] (minimum : K → K) (x : K) :
    x ∈ cycleMinimaOf minimum ↔ ∃ i, minimum i = x := by
  classical
  simp [cycleMinimaOf]

/-- 代表点を昇順に並べ、各代表点から一周期の点列を読む。 -/
noncomputable def cycleWordsOf {K : Type*} [Fintype K] [LinearOrder K]
    (minimum : K → K) (period : K → ℕ) (iterate : ℕ → K → K)
    (point : K → J) : List (List J) :=
  ((cycleMinimaOf minimum).sort (· ≤ ·)).map (cyclePointsOf period iterate point)

section Facts

variable (A : Set J)

omit [Fintype J] [LinearOrder J] in
/-- 対合が A を保てば、A の外も保つ。 -/
theorem outside_mate_outside (mate : J → J) (A : Set J)
    (hinv : ∀ e, mate (mate e) = e)
    (hclosed : ∀ e, e ∈ A → mate e ∈ A)
    (e : J) (he : e ∉ A) : mate e ∉ A := by
  intro hm
  apply he
  have h := hclosed (mate e) hm
  rwa [hinv] at h

omit [Fintype J] [LinearOrder J] in
/-- 色を反転する写像の反復は、偶数回だけ初期の色に戻る。 -/
theorem iterate_color_parity_necSuf {K : Type*} (successor : K → K) (color : K → Prop)
    (iterate : ℕ → K → K)
    (hiterate : ∀ n m, iterate n m = successor^[n] m)
    (hflip : ∀ m, color (successor m) ↔ ¬ color m)
    (m : K) (hm : color m) :
    ∀ r : ℕ, color (iterate r m) ↔ Even r
  | 0 => by simpa [hiterate 0 m] using hm
  | r + 1 => by
      have ih := iterate_color_parity_necSuf successor color iterate hiterate hflip m hm r
      rw [hiterate, Function.iterate_succ_apply', ← hiterate r m, hflip, ih,
        Nat.even_add_one]

omit [Fintype J] [LinearOrder J] in
/-- 帰還時刻が正で、後続写像が色を反転すれば、帰還時刻は偶数。 -/
theorem cycle_period_necSuf {K : Type*} (successor : K → K) (color : K → Prop)
    (period : K → ℕ) (iterate : ℕ → K → K)
    (hiterate : ∀ n m, iterate n m = successor^[n] m)
    (hflip : ∀ m, color (successor m) ↔ ¬ color m)
    (hperiod : ∀ m, 0 < period m ∧ iterate (period m) m = m)
    (m : K) :
    0 < period m ∧ Even (period m) ∧ iterate (period m) m = m := by
  obtain ⟨hpos, hreturn⟩ := hperiod m
  refine ⟨hpos, ?_, hreturn⟩
  exact Ising2DLambda.NecSuf.AlgebraicEigenvalue.even_of_color_flip
    successor color hflip _ m ((hiterate _ _).symm ▸ hreturn)

omit [Fintype J] [LinearOrder J] in
theorem cyclePoints_even_necSuf {K : Type*} (period : K → ℕ)
    (iterate : ℕ → K → K) (point : K → J) (m : K)
    (hpos : 0 < period m) (hev : Even (period m)) :
    cyclePointsOf period iterate point m ≠ [] ∧
      Even (cyclePointsOf period iterate point m).length := by
  unfold cyclePointsOf
  refine ⟨?_, by simpa using hev⟩
  intro h
  have := congrArg List.length h
  simp at this
  omega

omit [Fintype J] [LinearOrder J] in
/-- 本文の「c(2r+1) = m_D(c(2r))」の段から、最小元から読んだ閉路の二つずつの区切りが D の対であることを示す。
偶数番目の点は第一色（色の偶奇の段）で、第一色では後続写像は D の相手（後続写像の定義 hsuccD）である。 -/
theorem cycle_pairs_D_necSuf {K : Type*} (D' : Set (Set J)) (mate : J → J)
    (hD' : ∀ e, ({e, mate e} : Set J) ∈ D')
    (successor : K → K) (color : K → Prop)
    (period : K → ℕ) (iterate : ℕ → K → K) (point : K → J) (m : K)
    (hiterate : ∀ n m, iterate n m = successor^[n] m)
    (hflip : ∀ m, color (successor m) ↔ ¬ color m)
    (hsuccD : ∀ a, color a → point (successor a) = mate (point a))
    (hm : color m) (heven : Even (period m)) :
    ∀ p ∈ pairChunks (cyclePointsOf period iterate point m),
      ({p.1, p.2} : Set J) ∈ D' := by
  have hstep : ∀ r, point (iterate (2 * r + 1) m) = mate (point (iterate (2 * r) m)) := by
    intro r
    have hcol := (iterate_color_parity_necSuf successor color iterate hiterate hflip m hm
      (2 * r)).mpr (even_two_mul r)
    rw [hiterate, Function.iterate_succ_apply', ← hiterate]
    exact hsuccD _ hcol
  intro p hp
  obtain ⟨k, hk⟩ := heven
  unfold cyclePointsOf at hp
  rw [hk, show k + k = 2 * k by omega, pairChunks_map_range] at hp
  obtain ⟨r, _, rfl⟩ := List.mem_map.mp hp
  simp only
  rw [hstep r]
  exact hD' _

omit [Fintype J] [LinearOrder J] in
/-- 本文の「c(2r+2) = m_{𝒟₀}(c(2r+1))」の段から、一つ左へ巡回移動した閉路の二つずつの区切りが D₀ の対で
あることを示す。奇数番目の点は第二色（色の偶奇の段）で、第二色では後続写像は D₀ の相手（hsucc0）である。 -/
theorem cycle_pairs_reference_necSuf {K : Type*} (D₀' : Set (Set J)) (mate : J → J)
    (hD₀' : ∀ e, ({e, mate e} : Set J) ∈ D₀')
    (successor : K → K) (color : K → Prop)
    (period : K → ℕ) (iterate : ℕ → K → K) (point : K → J) (m : K)
    (hiterate : ∀ n m, iterate n m = successor^[n] m)
    (hflip : ∀ m, color (successor m) ↔ ¬ color m)
    (hsucc0 : ∀ a, ¬ color a → point (successor a) = mate (point a))
    (hm : color m)
    (hpos : 0 < period m) (heven : Even (period m))
    (hreturn : point (iterate (period m) m) = point (iterate 0 m)) :
    ∀ p ∈ pairChunks ((cyclePointsOf period iterate point m).rotate 1),
      ({p.1, p.2} : Set J) ∈ D₀' := by
  have hstep : ∀ r, point (iterate (2 * r + 1 + 1) m) =
      mate (point (iterate (2 * r + 1) m)) := by
    intro r
    have hcol : ¬ color (iterate (2 * r + 1) m) := by
      rw [iterate_color_parity_necSuf successor color iterate hiterate hflip m hm (2 * r + 1)]
      exact Nat.not_even_iff_odd.mpr (odd_two_mul_add_one r)
    rw [hiterate, Function.iterate_succ_apply', ← hiterate]
    exact hsucc0 _ hcol
  intro p hp
  obtain ⟨k, hk⟩ := heven
  unfold cyclePointsOf at hp
  rw [rotate_range_of_period _ _ hpos hreturn, hk,
    show k + k = 2 * k by omega, pairChunks_map_range] at hp
  obtain ⟨r, _, rfl⟩ := List.mem_map.mp hp
  simp only
  rw [hstep r]
  exact hD₀' _

omit [Fintype J] [LinearOrder J] in
theorem cyclePoints_nodup_necSuf {K : Type*} (period : K → ℕ)
    (iterate : ℕ → K → K) (point : K → J) (m : K)
    (hinj : ∀ r s, r < period m → s < period m →
      point (iterate r m) = point (iterate s m) → r = s) :
    (cyclePointsOf period iterate point m).Nodup := by
  unfold cyclePointsOf
  apply List.Nodup.map_on _ List.nodup_range
  intro r hr s hs hrs
  exact hinj r s (List.mem_range.mp hr) (List.mem_range.mp hs) hrs

omit [Fintype J] [LinearOrder J] in
theorem cyclePoints_disjoint_necSuf {K : Type*} [Fintype K]
    (minimum : K → K) (period : K → ℕ) (iterate : ℕ → K → K) (point : K → J)
    (hself : ∀ i, minimum (minimum i) = minimum i)
    (hiterate : ∀ i r, minimum (iterate r i) = minimum i)
    (hpoint : Function.Injective point)
    (m₁ m₂ : K) (h₁ : m₁ ∈ cycleMinimaOf minimum)
    (h₂ : m₂ ∈ cycleMinimaOf minimum) (hne : m₁ ≠ m₂) :
    List.Disjoint (cyclePointsOf period iterate point m₁)
      (cyclePointsOf period iterate point m₂) := by
  intro x hx₁ hx₂
  obtain ⟨i₁, rfl⟩ := (mem_cycleMinimaOf minimum m₁).mp h₁
  obtain ⟨i₂, rfl⟩ := (mem_cycleMinimaOf minimum m₂).mp h₂
  unfold cyclePointsOf at hx₁ hx₂
  obtain ⟨r₁, _, hr₁⟩ := List.mem_map.mp hx₁
  obtain ⟨r₂, _, hr₂⟩ := List.mem_map.mp hx₂
  have heq : iterate r₁ (minimum i₁) = iterate r₂ (minimum i₂) :=
    hpoint (hr₁.trans hr₂.symm)
  apply hne
  calc
    minimum i₁ = minimum (minimum i₁) := (hself i₁).symm
    _ = minimum (iterate r₁ (minimum i₁)) := (hiterate _ _).symm
    _ = minimum (iterate r₂ (minimum i₂)) := congrArg minimum heq
    _ = minimum (minimum i₂) := hiterate _ _
    _ = minimum i₂ := hself i₂

omit [Fintype J] [LinearOrder J] in
theorem cycleWords_flatten_nodup_necSuf {K : Type*} [Fintype K] [LinearOrder K]
    (minimum : K → K) (period : K → ℕ) (iterate : ℕ → K → K) (point : K → J)
    (hinj : ∀ m r s, r < period m → s < period m →
      point (iterate r m) = point (iterate s m) → r = s)
    (hself : ∀ i, minimum (minimum i) = minimum i)
    (hiterate : ∀ i r, minimum (iterate r i) = minimum i)
    (hpoint : Function.Injective point) :
    (cycleWordsOf minimum period iterate point).flatten.Nodup := by
  unfold cycleWordsOf
  rw [List.nodup_flatten]
  refine ⟨fun l hl => ?_, ?_⟩
  · obtain ⟨m, _, rfl⟩ := List.mem_map.mp hl
    exact cyclePoints_nodup_necSuf period iterate point m (hinj m)
  · rw [List.pairwise_map]
    apply List.Nodup.pairwise_of_forall_ne (Finset.sort_nodup _ _)
    intro a ha b hb hab
    apply cyclePoints_disjoint_necSuf
      minimum period iterate point
    · exact hself
    · exact hiterate
    · exact hpoint
    · exact (Finset.mem_sort _).mp ha
    · exact (Finset.mem_sort _).mp hb
    · exact hab

omit [Fintype J] [LinearOrder J] in
/-- 各点が代表点から一周期以内の反復で得られれば、閉路点列が全点を覆う。 -/
theorem cycleWords_cover_necSuf {K : Type*} [Fintype K] [LinearOrder K]
    (minimum : K → K) (period : K → ℕ) (iterate : ℕ → K → K)
    (point : K → J)
    (hcover : ∀ i : K, ∃ m ∈ cycleMinimaOf minimum,
      ∃ r : ℕ, r < period m ∧ iterate r m = i)
    (i : K) :
    point i ∈ (cycleWordsOf minimum period iterate point).flatten := by
  obtain ⟨m, hm, r, hr, hir⟩ := hcover i
  apply List.mem_flatten.mpr
  refine ⟨cyclePointsOf period iterate point m, ?_, ?_⟩
  · exact List.mem_map.mpr ⟨m, (Finset.mem_sort _).mpr hm, rfl⟩
  · exact List.mem_map.mpr ⟨r, List.mem_range.mpr hr, by rw [hir]⟩

theorem cycleWords_complete_necSuf (mate : J → J)
    (hmate_ne : ∀ e, mate e ≠ e)
    (hmate_inv : ∀ e, mate (mate e) = e)
    (hclosed : ∀ e, e ∈ A → mate e ∈ A)
    (period : {x // x ∈ A} → ℕ)
    (iterate : ℕ → {x // x ∈ A} → {x // x ∈ A})
    (hinj : ∀ m r s, r < period m → s < period m →
      (iterate r m).1 = (iterate s m).1 → r = s)
    (minimum : {x // x ∈ A} → {x // x ∈ A})
    (hself : ∀ i, minimum (minimum i) = minimum i)
    (hiterate : ∀ i r, minimum (iterate r i) = minimum i)
    (hcover : ∀ i, ∃ m ∈ cycleMinimaOf minimum,
      ∃ r, r < period m ∧
        iterate r m = i) :
    (((cycleWordsOf minimum
    period iterate Subtype.val).flatten ++
      (matchingPairOutsideEnumeration mate A).flatMap (fun p => [p.1, p.2])).Nodup ∧
      ∀ x : J, x ∈ (cycleWordsOf minimum
        period iterate Subtype.val).flatten ++
        (matchingPairOutsideEnumeration mate A).flatMap (fun p => [p.1, p.2])) := by
  constructor
  · rw [List.nodup_append]
    refine ⟨cycleWords_flatten_nodup_necSuf
      minimum
      period iterate Subtype.val
      hinj
      hself hiterate
      Subtype.val_injective,
      matchingPairOutsideEnumeration_nodup mate A hmate_ne hmate_inv, ?_⟩
    intro x hx y hy hxy
    subst hxy
    apply matchingPairOutsideEnumeration_outside mate A
      hmate_inv hclosed x hy
    obtain ⟨l, hl, hxl⟩ := List.mem_flatten.mp hx
    obtain ⟨m, _, rfl⟩ := List.mem_map.mp hl
    unfold cyclePointsOf at hxl
    obtain ⟨r, _, hr⟩ := List.mem_map.mp hxl
    rw [← hr]
    exact (iterate r m).2
  · intro x
    by_cases hx : x ∈ A
    · apply List.mem_append_left
      let xx : {x // x ∈ A} := ⟨x, hx⟩
      exact cycleWords_cover_necSuf
        minimum
        period iterate Subtype.val
        hcover xx
    · apply List.mem_append_right
      have hout' := outside_mate_outside mate A hmate_inv hclosed x hx
      rcases lt_or_gt_of_ne (hmate_ne x).symm with hlt | hgt
      · refine List.mem_flatMap.mpr ⟨(x, mate x), ?_, by simp⟩
        exact List.mem_map.mpr ⟨x, (Finset.mem_sort _).mpr
          (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hx, hlt⟩), rfl⟩
      · let y := mate x
        have hyx : mate y = x := hmate_inv x
        refine List.mem_flatMap.mpr ⟨(y, mate y), ?_, by simp [hyx]⟩
        exact List.mem_map.mpr ⟨y, (Finset.mem_sort _).mpr
          (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hout', by rw [hyx]; exact hgt⟩), rfl⟩

end Facts

end Ising2DLambda.NecSuf.KacWard
