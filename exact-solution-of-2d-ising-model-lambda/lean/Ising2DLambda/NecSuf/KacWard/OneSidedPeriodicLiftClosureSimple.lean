/-
「一側閉包は終点を除いて頂点を繰り返さない」（`claim_one_sided_periodic_lift_closure_simple`）の必要十分版。

主定理 `one_sided_closure_point_injective_necSuf` は、巻き付き数の住処 ℤ を線形順序可換環 `R` へ広げ、
本文の段（各部分内の相異性、六通りの交差の排除）を同じ順で示す。最後に四部分を連結する段は
補題 `one_sided_four_segment_path_injective_necSuf` が担う（点の型には構造も有限性も要らない）。
-/
import Ising2DLambda.NecSuf.KacWard.OneSidedPeriodicLiftClosure
import Ising2DLambda.NecSuf.KacWard.OneSidedParallelReturn
import Ising2DLambda.NecSuf.KacWard.WindingParallelStaircase
import Mathlib.Tactic

namespace Ising2DLambda.NecSuf.KacWard

/-- 四部分が各々単射で相互に交わらなければ、終点を除く連結路は単射である。 -/
theorem one_sided_four_segment_path_injective_necSuf
    {X : Type*} (first second third fourth : ℕ → X) (a b c : ℕ)
    (hfirst : ∀ i < a, ∀ j < a, first i = first j → i = j)
    (hsecond : ∀ i < b, ∀ j < b, second i = second j → i = j)
    (hthird : ∀ i < c, ∀ j < c, third i = third j → i = j)
    (hfourth : ∀ i, 0 < i → i ≤ b → ∀ j, 0 < j → j ≤ b →
      fourth i = fourth j → i = j)
    (h12 : ∀ i < a, ∀ j < b, first i ≠ second j)
    (h13 : ∀ i < a, ∀ j < c, first i ≠ third j)
    (h14 : ∀ i < a, ∀ j, 0 < j → j ≤ b → first i ≠ fourth j)
    (h23 : ∀ i < b, ∀ j < c, second i ≠ third j)
    (h24 : ∀ i < b, ∀ j, 0 < j → j ≤ b → second i ≠ fourth j)
    (h34 : ∀ i < c, ∀ j, 0 < j → j ≤ b → third i ≠ fourth j) :
    ∀ i < a + 2 * b + c, ∀ j < a + 2 * b + c,
      oneSidedFourSegmentPath first second third fourth a b c i =
        oneSidedFourSegmentPath first second third fourth a b c j → i = j := by
  intro i hi j hj hij
  by_cases hia : i < a
  · by_cases hja : j < a
    · have heq : first i = first j := by
        simpa [oneSidedFourSegmentPath, hia, hja] using hij
      exact hfirst i hia j hja heq
    · by_cases hjab : j < a + b
      · have heq : first i = second (j - a) := by
          simp [oneSidedFourSegmentPath, hia, hja, hjab] at hij
          exact hij
        exact False.elim (h12 i hia (j - a) (by omega) heq)
      · by_cases hjabc : j < a + b + c
        · have heq : first i = third (j - a - b) := by
            simp [oneSidedFourSegmentPath, hia, hja, hjab, hjabc] at hij
            exact hij
          exact False.elim (h13 i hia (j - a - b) (by omega) heq)
        · have heq : first i = fourth (a + 2 * b + c - j) := by
            simp [oneSidedFourSegmentPath, hia, hja, hjab, hjabc] at hij
            exact hij
          exact False.elim (h14 i hia (a + 2 * b + c - j)
            (by omega) (by omega) heq)
  · by_cases hiab : i < a + b
    · by_cases hja : j < a
      · have heq : first j = second (i - a) := by
          simp [oneSidedFourSegmentPath, hia, hiab, hja] at hij
          exact hij.symm
        exact False.elim (h12 j hja (i - a) (by omega) heq)
      · by_cases hjab : j < a + b
        · have heq : second (i - a) = second (j - a) := by
            simp [oneSidedFourSegmentPath, hia, hiab, hja, hjab] at hij
            exact hij
          have hsub := hsecond (i - a) (by omega) (j - a) (by omega) heq
          omega
        · by_cases hjabc : j < a + b + c
          · have heq : second (i - a) = third (j - a - b) := by
              simp [oneSidedFourSegmentPath, hia, hiab, hja, hjab, hjabc] at hij
              exact hij
            exact False.elim (h23 (i - a) (by omega) (j - a - b) (by omega) heq)
          · have heq : second (i - a) = fourth (a + 2 * b + c - j) := by
              simp [oneSidedFourSegmentPath, hia, hiab, hja, hjab, hjabc] at hij
              exact hij
            exact False.elim (h24 (i - a) (by omega) (a + 2 * b + c - j)
              (by omega) (by omega) heq)
    · by_cases hiabc : i < a + b + c
      · by_cases hja : j < a
        · have heq : first j = third (i - a - b) := by
            simp [oneSidedFourSegmentPath, hia, hiab, hiabc, hja] at hij
            exact hij.symm
          exact False.elim (h13 j hja (i - a - b) (by omega) heq)
        · by_cases hjab : j < a + b
          · have heq : second (j - a) = third (i - a - b) := by
              simp [oneSidedFourSegmentPath, hia, hiab, hiabc, hja, hjab] at hij
              exact hij.symm
            exact False.elim (h23 (j - a) (by omega) (i - a - b) (by omega) heq)
          · by_cases hjabc : j < a + b + c
            · have heq : third (i - a - b) = third (j - a - b) := by
                simp [oneSidedFourSegmentPath, hia, hiab, hiabc, hja, hjab, hjabc] at hij
                exact hij
              have hsub := hthird (i - a - b) (by omega) (j - a - b) (by omega) heq
              omega
            · have heq : third (i - a - b) = fourth (a + 2 * b + c - j) := by
                simp [oneSidedFourSegmentPath, hia, hiab, hiabc, hja, hjab, hjabc] at hij
                exact hij
              exact False.elim (h34 (i - a - b) (by omega)
                (a + 2 * b + c - j) (by omega) (by omega) heq)
      · by_cases hja : j < a
        · have heq : first j = fourth (a + 2 * b + c - i) := by
            simp [oneSidedFourSegmentPath, hia, hiab, hiabc, hja] at hij
            exact hij.symm
          exact False.elim (h14 j hja (a + 2 * b + c - i)
            (by omega) (by omega) heq)
        · by_cases hjab : j < a + b
          · have heq : second (j - a) = fourth (a + 2 * b + c - i) := by
              simp [oneSidedFourSegmentPath, hia, hiab, hiabc, hja, hjab] at hij
              exact hij.symm
            exact False.elim (h24 (j - a) (by omega) (a + 2 * b + c - i)
              (by omega) (by omega) heq)
          · by_cases hjabc : j < a + b + c
            · have heq : third (j - a - b) = fourth (a + 2 * b + c - i) := by
                simp [oneSidedFourSegmentPath, hia, hiab, hiabc, hja, hjab, hjabc] at hij
                exact hij.symm
              exact False.elim (h34 (j - a - b) (by omega)
                (a + 2 * b + c - i) (by omega) (by omega) heq)
            · have heq : fourth (a + 2 * b + c - i) =
                  fourth (a + 2 * b + c - j) := by
                simp [oneSidedFourSegmentPath, hia, hiab, hiabc, hja, hjab, hjabc] at hij
                exact hij
              have hsub := hfourth (a + 2 * b + c - i) (by omega) (by omega)
                (a + 2 * b + c - j) (by omega) (by omega) heq
              omega

section Winding

/-- `claim_one_sided_periodic_lift_closure_simple` の必要十分版。

点は `R × R`、横断座標 `κ` と平行座標 `par` は本文の式、`B = (L w_v, L w_h)`、`d_⊥ = (w_h, -w_v)` である。
本文が引く主張と定義は、次の仮定で一般の形のまま受ける（主張自身の段ではない）。
- `htranslate`: `def_periodic_plane_lift` の周期の並進。
- `hliftInj`: `claim_periodic_plane_lift_points_distinct`。
- `hmax`: 基点 `k₀` が一周期の横断座標の最大 `K_max` を与えること（一側閉包の定義の前提）。
- `hT0`・`hTtranslate`・`hTb`: `def_iterated_transverse_staircase` の始点・基点の並進・`b` 歩目の値。
- `hTinc`: `claim_iterated_transverse_staircase_lower_bound`（横断座標が各歩で真に増える）。
- `hbandTop`: `claim_staircase_from_band_top_meets_lift_only_at_base`。
- `hseparated`: `claim_parallel_separated_staircases_disjoint`。
- `hpath0`・`hpathn`: `def_winding_parallel_staircase` の両端点。
- `hpathInc`: `claim_winding_parallel_staircase_step_increase`。
- `hpathWidth`: `claim_parallel_staircase_transverse_width_bound`（基点を原点に取ったもの）。 -/
theorem one_sided_closure_point_injective_necSuf
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (wh wv : R) (hwind : (wh, wv) ≠ (0, 0)) (L : ℕ) (hL : 0 < L)
    (lift : ℤ → R × R) (m : ℕ) (hm : 0 < m)
    (htranslate : ∀ k a : ℤ,
      lift (k + a * m) = lift k + a • ((L : R) * wv, (L : R) * wh))
    (hliftInj : Function.Injective lift)
    (k₀ : ℤ)
    (hmax : ∀ i : ℕ, transverseCoordinateOf wh wv (lift (k₀ + i)) ≤
      transverseCoordinateOf wh wv (lift k₀))
    (T : R × R → ℕ → R × R) (t b : ℕ)
    (hT0 : ∀ X, T X 0 = X) (hTtranslate : ∀ X i, T X i = X + T 0 i)
    (hTb : ∀ X, T X b = X + t • ((wh, -wv) : R × R))
    (hTinc : ∀ X i, transverseCoordinateOf wh wv (T X i) <
      transverseCoordinateOf wh wv (T X (i + 1)))
    (hbandTop : ∀ X K, (∀ k, transverseCoordinateOf wh wv (lift k) ≤ K) →
      K ≤ transverseCoordinateOf wh wv X → ∀ j, 0 < j → j ≤ b → ∀ k, T X j ≠ lift k)
    (hseparated : ∀ X Y,
      |wh * wv| < |parallelCoordinateOf wv wh X - parallelCoordinateOf wv wh Y| →
      ∀ i j, i ≤ b → j ≤ b → T X i ≠ T Y j)
    (path : ℕ → R × R) (n : ℕ) (hn : 0 < n) (hpath0 : path 0 = 0)
    (hpathn : path n = ((L : R) * wv, (L : R) * wh))
    (hpathInc : ∀ i < n, parallelCoordinateOf wv wh (path i) <
      parallelCoordinateOf wv wh (path (i + 1)))
    (hpathWidth : ∀ i ≤ n, transverseCoordinateOf wh wv (path i) ≤ 0)
    (c : ℕ) (ht : 0 < t) (hc : 0 < c) :
    let B : R × R := ((L : R) * wv, (L : R) * wh)
    let F := oneSidedFourSegmentPath (fun i : ℕ => lift (k₀ + i)) (T (lift k₀ + c • B))
      (translatedNegativeRepeat n path B (lift k₀ + t • ((wh, -wv) : R × R)) c)
      (T (lift k₀)) (c * m) b (c * n)
    ∀ i < c * m + 2 * b + c * n, ∀ j < c * m + 2 * b + c * n, F i = F j → i = j := by
  intro B F
  set κ := transverseCoordinateOf wh wv with hκdef
  set par := parallelCoordinateOf wv wh with hpardef
  set r := translatedNegativeRepeat n path B (lift k₀ + t • ((wh, -wv) : R × R)) c with hrdef
  -- 準備: `κ(B) = 0`、`κ(d_⊥) = W_⊥ := w_h² + w_v² > 0`、`par(B) = L W_⊥`
  have hκB : κ B = 0 := by
    simp only [hκdef, B, transverseCoordinateOf, AddMonoidHom.coe_mk, ZeroHom.coe_mk]
    ring
  have hκd : κ ((wh, -wv) : R × R) = wh * wh + wv * wv := by
    simp only [hκdef, transverseCoordinateOf, AddMonoidHom.coe_mk, ZeroHom.coe_mk]
    ring
  have hparB : par B = (L : R) * (wh * wh + wv * wv) := by
    simp only [hpardef, B, parallelCoordinateOf, AddMonoidHom.coe_mk, ZeroHom.coe_mk]
    ring
  have hW : 0 < wh * wh + wv * wv := by
    by_cases hh : wh = 0
    · have hv : wv ≠ 0 := fun hv => hwind (by rw [hh, hv])
      nlinarith [mul_self_pos.mpr hv, mul_self_nonneg wh]
    · nlinarith [mul_self_pos.mpr hh, mul_self_nonneg wv]
  have htW : 0 < (t : R) * (wh * wh + wv * wv) := mul_pos (by exact_mod_cast ht) hW
  -- `K_max`: 周期持ち上げの全ての点の横断座標は `κ(lift k₀)` 以下
  -- （`claim_periodic_plane_lift_transverse_bounded` の剰余への還元。`κ(B) = 0` を使う）
  have hbound : ∀ k : ℤ, κ (lift k) ≤ κ (lift k₀) := by
    intro k
    have hm' : (0 : ℤ) < m := by exact_mod_cast hm
    have hρ0 : 0 ≤ (k - k₀) % (m : ℤ) := Int.emod_nonneg _ (ne_of_gt hm')
    have hk : k = (k₀ + (((k - k₀) % (m : ℤ)).toNat : ℤ)) + ((k - k₀) / (m : ℤ)) * m := by
      rw [Int.toNat_of_nonneg hρ0]
      have := Int.emod_add_mul_ediv (k - k₀) (m : ℤ)
      linarith
    rw [hk, htranslate, map_add, map_zsmul, hκB, smul_zero, add_zero]
    exact hmax _
  -- 横断階段: 横断座標は真に増え、頂点は相異なる（`claim_iterated_transverse_staircase_lower_bound`）
  have hTmono : ∀ X, StrictMono (fun i => κ (T X i)) :=
    fun X => strictMono_nat_of_lt_succ (hTinc X)
  have hTinj : ∀ X i j, T X i = T X j → i = j :=
    fun X i j h => (hTmono X).injective (congrArg κ h)
  -- 反転平行階段: 平行座標は各歩で真に減り、頂点は相異なる
  have hrstep : ∀ s, par (r (s + 1)) < par (r s) := by
    intro s
    have hspan : path n - path 0 = B := by rw [hpathn, hpath0, sub_zero]
    have h := congrArg par (translatedNegativeRepeat_step_necSuf n path B
      (lift k₀ + t • ((wh, -wv) : R × R)) c hn hspan s)
    simp only [map_sub, map_neg] at h
    have hinc := hpathInc (s % n) (Nat.mod_lt s hn)
    rw [hrdef]
    linarith
  have hrinj : ∀ i j, r i = r j → i = j := by
    have hanti : StrictAnti (fun s => par (r s)) := strictAnti_nat_of_succ_lt hrstep
    intro i j h
    exact hanti.injective (congrArg par h)
  -- 反転平行階段の横断座標: `κ(r j) = K_max + t W_⊥ - κ(G_b) ≥ K_max + t W_⊥`
  have hκr : ∀ j, κ (r j) = κ (lift k₀) + (t : R) * (wh * wh + wv * wv) -
      κ (path (j % n)) := by
    intro j
    rw [hrdef]
    simp only [translatedNegativeRepeat, map_sub, map_add, map_zsmul, map_nsmul, hκB, hκd,
      smul_zero, add_zero]
    rw [nsmul_eq_mul]
  have hrTop : ∀ j, κ (lift k₀) + (t : R) * (wh * wh + wv * wv) ≤ κ (r j) := by
    intro j
    rw [hκr]
    have := hpathWidth (j % n) (Nat.le_of_lt (Nat.mod_lt j hn))
    linarith
  -- 二つの横断階段の基点: `Q_1 = S + cB` と `S`
  have hQ1 : lift k₀ + c • B = lift (k₀ + ((c * m : ℕ) : ℤ)) := by
    rw [Nat.cast_mul, htranslate k₀ (c : ℤ), natCast_zsmul]
  have hκQ1 : κ (lift k₀ + c • B) = κ (lift k₀) := by
    rw [map_add, map_nsmul, hκB, smul_zero, add_zero]
  have hκshift : ∀ i, κ (T (lift k₀ + c • B) i) = κ (T (lift k₀) i) := by
    intro i
    rw [hTtranslate (lift k₀ + c • B), hTtranslate (lift k₀), map_add, map_add, map_add,
      map_nsmul, hκB, smul_zero, add_zero]
  have hκTb : κ (T (lift k₀) b) = κ (lift k₀) + (t : R) * (wh * wh + wv * wv) := by
    rw [hTb, map_add, map_nsmul, hκd, nsmul_eq_mul]
  -- 交差の排除: 上り階段と周期持ち上げは始点 `Q_1` だけで交わる（`claim_staircase_from_band_top_meets_lift_only_at_base`）
  have h12 : ∀ i < c * m, ∀ j < b, lift (k₀ + i) ≠ T (lift k₀ + c • B) j := by
    intro i hi j hj heq
    by_cases hj0 : j = 0
    · subst hj0
      rw [hT0, hQ1] at heq
      have hidx : (i : ℤ) = ((c * m : ℕ) : ℤ) := by linarith [hliftInj heq]
      have : i = c * m := by exact_mod_cast hidx
      omega
    · exact hbandTop (lift k₀ + c • B) (κ (lift k₀)) hbound (le_of_eq hκQ1.symm) j
        (Nat.pos_of_ne_zero hj0) hj.le (k₀ + i) heq.symm
  -- 下り階段と周期持ち上げは `S` だけで交わる（同じ主張を基点 `S` へ）
  have h14 : ∀ i < c * m, ∀ j, 0 < j → j ≤ b → lift (k₀ + i) ≠ T (lift k₀) j :=
    fun i _ j hj hjb heq =>
      hbandTop (lift k₀) (κ (lift k₀)) hbound le_rfl j hj hjb (k₀ + i) heq.symm
  -- 反転平行階段と周期持ち上げ: `κ(r j) ≥ K_max + t W_⊥ > K_max ≥ κ(lift(k₀+i))`
  have h13 : ∀ i < c * m, ∀ j < c * n, lift (k₀ + i) ≠ r j := by
    intro i _ j _ heq
    have hlow := hmax i
    rw [heq] at hlow
    have := hrTop j
    linarith
  -- 二つの横断階段: 基点の平行座標の差 `c L W_⊥ ≥ W_⊥ > |w_h w_v|`（`claim_parallel_separated_staircases_disjoint`）
  have h24 : ∀ i < b, ∀ j, 0 < j → j ≤ b → T (lift k₀ + c • B) i ≠ T (lift k₀) j := by
    intro i hi j _ hjb
    apply hseparated (lift k₀ + c • B) (lift k₀) _ i j hi.le hjb
    have hdiff : par (lift k₀ + c • B) - par (lift k₀) =
        (c : R) * ((L : R) * (wh * wh + wv * wv)) := by
      rw [map_add, map_nsmul, hparB, nsmul_eq_mul]
      ring
    have hcL : (1 : R) ≤ (c : R) * (L : R) := by
      have hc1 : (1 : R) ≤ c := by exact_mod_cast hc
      have hL1 : (1 : R) ≤ L := by exact_mod_cast hL
      nlinarith
    have hprod : |wh * wv| < wh * wh + wv * wv := by
      rw [abs_mul]
      nlinarith [sq_nonneg (|wh| - |wv|), abs_mul_abs_self wh, abs_mul_abs_self wv,
        abs_nonneg wh, abs_nonneg wv]
    have hnonneg : 0 ≤ (c : R) * ((L : R) * (wh * wh + wv * wv)) :=
      mul_nonneg (Nat.cast_nonneg c) (mul_nonneg (Nat.cast_nonneg L) hW.le)
    have hscale : wh * wh + wv * wv ≤ (c : R) * ((L : R) * (wh * wh + wv * wv)) := by
      have := mul_le_mul_of_nonneg_right hcL hW.le
      rw [one_mul, mul_assoc] at this
      exact this
    rw [hdiff, abs_of_nonneg hnonneg]
    linarith
  -- 上り階段と反転平行階段: 上り階段の横断座標は終点の水準 `K_max + t W_⊥` 未満
  have h23 : ∀ i < b, ∀ j < c * n, T (lift k₀ + c • B) i ≠ r j := by
    intro i hi j _ heq
    have hlt := hTmono (lift k₀) hi
    simp only at hlt
    rw [← hκshift i, heq, hκTb] at hlt
    have := hrTop j
    linarith
  -- 反転平行階段と下り階段: 共有点は接合点 `r(cn) = T(S) b` だけ
  have hrEnd : r (c * n) = T (lift k₀) b := by
    rw [hrdef, hTb]
    simp only [translatedNegativeRepeat, Nat.mul_div_cancel c hn, Nat.mul_mod_left, hpath0,
      sub_self, zero_smul, add_zero, sub_zero]
  have h34 : ∀ i < c * n, ∀ j, 0 < j → j ≤ b → r i ≠ T (lift k₀) j := by
    intro i hi j _ hjb heq
    by_cases hjeq : j = b
    · subst hjeq
      have := hrinj i (c * n) (heq.trans hrEnd.symm)
      omega
    · have hlt := hTmono (lift k₀) (lt_of_le_of_ne hjb hjeq)
      simp only at hlt
      rw [hκTb, ← heq] at hlt
      have := hrTop i
      linarith
  -- 各部分内部の相異性と六通りの交差の排除を合成する
  exact one_sided_four_segment_path_injective_necSuf
    (fun i : ℕ => lift (k₀ + i)) (T (lift k₀ + c • B)) r (T (lift k₀)) (c * m) b (c * n)
    (fun i _ j _ h => by
      have := hliftInj h
      omega)
    (fun i _ j _ h => hTinj _ i j h)
    (fun i _ j _ h => hrinj i j h)
    (fun i _ _ j _ _ h => hTinj _ i j h)
    h12 h13 h14 h23 h24 h34

end Winding

end Ising2DLambda.NecSuf.KacWard
