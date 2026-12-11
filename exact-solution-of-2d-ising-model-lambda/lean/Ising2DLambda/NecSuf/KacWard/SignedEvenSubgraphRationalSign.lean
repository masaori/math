import Mathlib

/-!
「有理点での四つの符号付き偶部分グラフ多項式の符号」（`claim_signed_even_subgraph_rational_sign`）の
積の符号の合成の段の必要十分版。

具体版 `Ising2DLambda.KacWard.rPositive_mul`・`rPositive_prod`・`rat_pos_of_rPositive`・
`signedEvenSubgraphPolynomial_rational_sign` と同じ手順で示す。

各段が使うのは次だけである。
* 正の元の積（`square_pos_mul_necSuf`）: 可換環 `K` と零因子が無いこと。
  `(s·s)(t·t) = (s·t)(s·t)` に可換性、`s·t ≠ 0` に零因子が無いことを使う。
  零因子があると、零でない二つの証人の積が零になり、正の元の積が正と言えない。逆元・順序は使わない。
* 有限積（`pos_prod_necSuf`）: 可換モノイドと、正の述語が単位元を含み積で閉じること。
  可換性は有限積 `∏` を定めるためだけに要る。
* 符号の反映（`rat_pos_of_pos_necSuf`）: 環 `K` への環準同型 `e : ℚ →+* K` と、狭義順序 `lt` について
  `0 < r ⇒ lt 0 (e r)`（`hrat`）、`lt 0 (−x) ⇒ lt x 0`（`hneg`）、`¬ lt 0 0`（`hirr`）、
  `lt a b ⇒ ¬ lt b a`（`hasymm`）。`hirr` を外すと `r = 0` を、`hasymm` を外すと `r < 0` を除けない。
  推移律・加法・乗法の単調性は使わない。
* 第一段（`selfDualQuadratic_ne_zero_necSuf`）: 可換環と、平方が `2` になる元が無いこと。
* 合成（`sign_compose_necSuf`）: 可換環 `V` の正の述語の単位元と積閉性、`e` が正の有理数を正へ送り
  正の元から正の有理数を反映すること、軌道積の値の形と因子の符号の段・所属の段の結論。
  値の分解、残りの積の正値性、特別な因子の積の値はこの中で示す。

住処: 一般の代数系。実数体・複素数体は現れない。
-/

namespace Ising2DLambda.NecSuf.KacWard

/-- 必要十分版（正の元の積）: `u − 0 = s·s`、`v − 0 = t·t`（`s, t ≠ 0`）なら `u·v − 0 = (s·t)(s·t)`、`s·t ≠ 0`。 -/
theorem square_pos_mul_necSuf {K : Type*} [CommRing K] [NoZeroDivisors K] {u v : K}
    (hu : ∃ s : K, s ≠ 0 ∧ u - 0 = s * s) (hv : ∃ t : K, t ≠ 0 ∧ v - 0 = t * t) :
    ∃ w : K, w ≠ 0 ∧ u * v - 0 = w * w := by
  obtain ⟨s, hs0, hs⟩ := hu
  obtain ⟨t, ht0, ht⟩ := hv
  refine ⟨s * t, mul_ne_zero hs0 ht0, ?_⟩
  calc u * v - 0 = (u - 0) * (v - 0) := by rw [sub_zero, sub_zero, sub_zero]
    _ = (s * s) * (t * t) := by rw [hs, ht]
    _ = (s * t) * (s * t) := by rw [mul_mul_mul_comm]

/-- 必要十分版（有限積）: 正の述語が単位元を含み積で閉じれば、正の因子の有限積は正。 -/
theorem pos_prod_necSuf {V β : Type*} [CommMonoid V] (pos : V → Prop) (h1 : pos 1)
    (hmul : ∀ a b, pos a → pos b → pos (a * b)) (A : Finset β) (f : β → V)
    (h : ∀ i ∈ A, pos (f i)) : pos (∏ i ∈ A, f i) := by
  classical
  induction A using Finset.induction_on with
  | empty => simpa using h1
  | insert a A ha ih =>
      rw [Finset.prod_insert ha]
      exact hmul _ _ (h a (Finset.mem_insert_self a A))
        (ih (fun i hi => h i (Finset.mem_insert_of_mem hi)))

/-- 必要十分版（符号の反映）: `lt 0 (e r)` なら `0 < r`。 -/
theorem rat_pos_of_pos_necSuf {K : Type*} [Ring K] (lt : K → K → Prop) (e : ℚ →+* K)
    (hrat : ∀ r : ℚ, 0 < r → lt 0 (e r)) (hneg : ∀ x : K, lt 0 (-x) → lt x 0)
    (hirr : ¬lt 0 0) (hasymm : ∀ a b : K, lt a b → ¬lt b a) {r : ℚ} (h : lt 0 (e r)) : 0 < r := by
  rcases lt_trichotomy r 0 with hr | hr | hr
  · exfalso
    -- `0 < −r` から `lt 0 (e(−r)) = lt 0 (−e r)`、よって `lt (e r) 0`
    have h' : lt 0 (-(e r)) := by
      rw [← map_neg]
      exact hrat (-r) (neg_pos.mpr hr)
    exact hasymm _ _ h (hneg _ h')
  · exfalso
    rw [hr, map_zero] at h
    exact hirr h
  · exact hr

/-- 必要十分版（第一段）: 有理数の平方が `2` にならない（`claim_no_rational_square_two`）なら
`q² + 2q − 1 ≠ 0`。零なら `(q+1)(q+1) = (q²+2q−1) + 2 = 2` となる。 -/
theorem selfDualQuadratic_ne_zero_necSuf {K : Type*} [CommRing K]
    (hno : ∀ r : K, r * r ≠ 2) (q : K) : q ^ 2 + 2 * q - 1 ≠ 0 := by
  intro h
  apply hno (q + 1)
  calc (q + 1) * (q + 1) = q ^ 2 + 2 * q + 1 := by ring
    _ = (q ^ 2 + 2 * q - 1) + 2 := by ring
    _ = 2 := by rw [h]; ring

/-- 必要十分版（合成）: 軌道積の値 `e Q = (∏_{A} f)(∏_{B} g)(∏_{C} g²)` について、
一元軌道の積 `∏_{A} f` を代表元が特別なもの（`sp`）とそれ以外に分け、特別なものの集合が
`P` のとき `{p}`、そうでないとき空で `f p = e(−c)` なら、
`c < 0` で `0 < Q`、`c > 0` かつ `P` で `Q < 0`、`¬P` で `0 < Q`。

本文の段のうち、値の分解（特別な因子の積と残りの積）、残りの積が正であること（正の因子の有限積と積）、
特別な因子の積が `e(−c)` か `1` であること、四つの符号の判定をこの中で示す。仮定は次だけである。
* `hQ`: 軌道積の主張（`claim_signed_even_subgraph_orbit_product`）を有理点で評価した値と、明示積の定義式。
* `hA`・`hB`・`hC`: 因子の符号の段の結論（それぞれの必要十分版 `one_element_factor_sign_necSuf`・
  `orbit_dispersion_pos_necSuf` で示す。導出はその導出版から供給する）。
* `hspecial`: モード `(1,1)` の所属の段の結論（必要十分版 `one_element_filter_rep_necSuf`）。
* `hp`: 代表元が `(1,1)` の一元軌道の因子の値（因子の符号の段の結論）。
* 正の述語の単位元・積閉性と、`e` が正の有理数を正へ送り正から正の有理数を反映すること
  （順序の定義と `claim_positive_rational_positive_in_real_closed`・三分法）。 -/
theorem sign_compose_necSuf {V β : Type*} [CommRing V] [DecidableEq β] (pos : V → Prop)
    (h1 : pos 1) (hmul : ∀ a b, pos a → pos b → pos (a * b)) (e : ℚ →+* V)
    (hrat : ∀ r : ℚ, 0 < r → pos (e r)) (hrefl : ∀ r : ℚ, pos (e r) → 0 < r)
    (c Q : ℚ) (A B C : Finset β) (f g : β → V) (sp : β → Prop) [DecidablePred sp]
    (hQ : e Q = (∏ i ∈ A, f i) * (∏ i ∈ B, g i) * (∏ i ∈ C, g i ^ 2))
    (hA : ∀ i ∈ A, ¬sp i → pos (f i)) (hB : ∀ i ∈ B, pos (g i)) (hC : ∀ i ∈ C, pos (g i))
    (p : β) (P : Prop) [Decidable P] (hspecial : A.filter sp = if P then {p} else ∅)
    (hp : f p = e (-c)) :
    (c < 0 → 0 < Q) ∧ (0 < c → P → Q < 0) ∧ (¬P → 0 < Q) := by
  -- 残りの積 `P'` と特別な因子の積 `F`
  set P' := (∏ i ∈ A.filter (fun i => ¬sp i), f i) * (∏ i ∈ B, g i) * (∏ i ∈ C, g i ^ 2)
    with hP'def
  set F := ∏ i ∈ A.filter sp, f i with hFdef
  -- 値の分解 `e Q = F · P'`
  have hsplit : e Q = F * P' := by
    rw [hQ, ← Finset.prod_filter_mul_prod_filter_not A sp]
    ring
  -- 残りの積は正（正の因子の有限積と積）
  have hP' : pos P' := by
    refine hmul _ _ (hmul _ _ ?_ ?_) ?_
    · exact pos_prod_necSuf pos h1 hmul _ f
        (fun i hi => hA i (Finset.mem_filter.mp hi).1 (Finset.mem_filter.mp hi).2)
    · exact pos_prod_necSuf pos h1 hmul B g hB
    · refine pos_prod_necSuf pos h1 hmul C (fun i => g i ^ 2) (fun i hi => ?_)
      rw [pow_two]
      exact hmul _ _ (hC i hi) (hC i hi)
  -- 特別な因子の積は `P` のとき `e(−c)`、そうでないとき `1`
  have hFP : P → F = e (-c) := fun hP => by
    rw [hFdef, hspecial, if_pos hP, Finset.prod_singleton, hp]
  have hFnP : ¬P → F = 1 := fun hP => by
    rw [hFdef, hspecial, if_neg hP, Finset.prod_empty]
  refine ⟨fun hc => ?_, fun hc hP => ?_, fun hP => ?_⟩
  · -- `c < 0`: `F = e(−c)`（`−c > 0`）なら積が正、`F = 1` なら `P'` そのもの
    apply hrefl
    rw [hsplit]
    by_cases hP : P
    · rw [hFP hP]
      exact hmul _ _ (hrat _ (neg_pos.mpr hc)) hP'
    · rw [hFnP hP, one_mul]
      exact hP'
  · -- `c > 0` かつ `P`: `e(−Q) = e c · P'` が正
    have h : pos (e (-Q)) := by
      have : e (-Q) = e c * P' := by
        rw [map_neg, hsplit, hFP hP, map_neg, neg_mul, neg_neg]
      rw [this]
      exact hmul _ _ (hrat c hc) hP'
    exact neg_pos.mp (hrefl _ h)
  · -- `¬P`: `e Q = P'` が正
    apply hrefl
    rw [hsplit, hFnP hP, one_mul]
    exact hP'

end Ising2DLambda.NecSuf.KacWard
