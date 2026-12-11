import Ising2DLambda.NecSuf.KacWard.HighTemperatureDualBounds

/-!
「自己双対点より高温側での分配多項式の両側評価」（`claim_high_temperature_partition_bounds`）の必要十分版。

具体版 `Ising2DLambda.KacWard.highTemperaturePartitionBounds` と同じ手順で示す:
1. 各添字で `k · g i = ± f i`（符号を除いた自己双対性）と `g i > 0` から `k · g i = |f i|`、
2. `k > 0` なので `k · max g = max |f|`、
3. 符号に依存しない段 `high_temperature_dual_bounds_necSuf` の下界 `c/(d·4) · max g ≤ Z` を
   `k = c/d` で書き直して `max |f| / 4 ≤ Z`、上界はそのまま。
その前に、`t² + 2t − 1 < 0` の計算と、自己双対性の評価と単射の段を示す。

使うのは次だけである。
* 係数の体 `K` は線型順序体。`k = c/d` の割り算と、絶対値・最大 `sup'` に要る。
* 符号を除いた自己双対性 `c · g i = d · f i ∨ c · g i = −(d · f i)`（`hdual`）。符号の値は使わない。
* 双対点の値が正であること `0 < g i`（`hg`）。`k · g i` が正であることから絶対値を選ぶのに要る。
  `c > 0` も同じ理由で要る（`c ≥ 0` だけでは `k · g i = 0` の場合に絶対値を選べない）。
* 主定理は、上の段に加えて `t = (1−q)/(1+q)` の計算と、自己双対性を `x = q` で評価して単射で戻す段を
  必要十分版の中で示す（下の `high_temperature_partition_bounds_necSuf` の説明）。

住処: 一般の線型順序体。実数体・複素数体は現れない。
-/

namespace Ising2DLambda.NecSuf.KacWard

/-- 必要十分版: 各添字で `k · g i = |f i|`。 -/
theorem duality_scaled_eq_abs_necSuf {K : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] {c d gi fi : K} (hc : 0 < c) (hd : 0 < d)
    (hdual : c * gi = d * fi ∨ c * gi = -(d * fi)) (hg : 0 < gi) :
    c / d * gi = |fi| := by
  have hdne : d ≠ 0 := ne_of_gt hd
  have hlhs : 0 < c / d * gi := by positivity
  rcases hdual with h | h
  · have heq : c / d * gi = fi := by
      field_simp
      linarith
    rw [heq] at hlhs ⊢
    exact (abs_of_pos hlhs).symm
  · have heq : c / d * gi = -fi := by
      field_simp
      linarith
    rw [heq] at hlhs ⊢
    exact (abs_of_neg (neg_pos.mp hlhs)).symm

/-- 必要十分版: `k > 0` なら `k · max g = max |f|`。 -/
theorem duality_scaled_max_eq_abs_max_necSuf {K ι : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] [Fintype ι] (hne : (Finset.univ : Finset ι).Nonempty)
    (f g : ι → K) {c d : K} (hc : 0 < c) (hd : 0 < d)
    (hdual : ∀ i, c * g i = d * f i ∨ c * g i = -(d * f i)) (hg : ∀ i, 0 < g i) :
    c / d * Finset.univ.sup' hne g = Finset.univ.sup' hne (fun i => |f i|) := by
  have hk : 0 < c / d := by positivity
  apply le_antisymm
  · obtain ⟨i₀, -, hi₀⟩ := Finset.exists_mem_eq_sup' hne g
    rw [hi₀, duality_scaled_eq_abs_necSuf hc hd (hdual i₀) (hg i₀)]
    exact Finset.le_sup' (fun i => |f i|) (Finset.mem_univ i₀)
  · apply Finset.sup'_le
    intro i _
    rw [← duality_scaled_eq_abs_necSuf hc hd (hdual i) (hg i)]
    gcongr
    exact Finset.le_sup' g (Finset.mem_univ i)

/-- 本文の段: `t = (1−q)/(1+q)` なら `t² + 2t − 1 = −2(q² + 2q − 1)/(1+q)² < 0`。 -/
theorem kw_dual_self_dual_neg_necSuf {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q t : K} (hq0 : 0 < q) (hc : 0 < q ^ 2 + 2 * q - 1) (ht : t = (1 - q) / (1 + q)) :
    t ^ 2 + 2 * t - 1 < 0 := by
  have h1q : 0 < 1 + q := by linarith
  have h1qne : 1 + q ≠ 0 := ne_of_gt h1q
  calc t ^ 2 + 2 * t - 1
      = ((1 - q) / (1 + q)) ^ 2 + 2 * ((1 - q) / (1 + q)) - 1 := by rw [ht]
    _ = ((1 - q) ^ 2 + 2 * (1 - q) * (1 + q) - (1 + q) ^ 2) / (1 + q) ^ 2 := by
        field_simp
    _ = -(2 * (q ^ 2 + 2 * q - 1)) / (1 + q) ^ 2 := by ring
    _ < 0 := by
        apply div_neg_of_neg_of_pos
        · linarith
        · positivity

/-- 本文の段: 自己双対性の符号付きの等式を `x = q` で評価し、係数の体から大きい体への単射で
係数の体の等号にする。 -/
theorem duality_eval_injective_necSuf {K E ι : Type*} [Field K] [Field E] (φ : K →+* E)
    (Q : K → ι → K) (QE : E → ι → E) (N M : ℕ) (q t : K) (i : ι)
    (hq : 1 + q ≠ 0) (ht : t = (1 - q) / (1 + q))
    (hQE : ∀ r j, QE (φ r) j = φ (Q r j))
    (hdualE : (∀ x : E, 1 + x ≠ 0 → (1 + x) ^ N * QE ((1 - x) / (1 + x)) i = 2 ^ M * QE x i) ∨
      (∀ x : E, 1 + x ≠ 0 → (1 + x) ^ N * QE ((1 - x) / (1 + x)) i = -(2 ^ M * QE x i))) :
    (1 + q) ^ N * Q t i = 2 ^ M * Q q i ∨ (1 + q) ^ N * Q t i = -(2 ^ M * Q q i) := by
  have hqE : 1 + φ q ≠ 0 := by
    rw [← map_one φ, ← map_add]
    exact (map_ne_zero φ).mpr hq
  have htE : (1 - φ q) / (1 + φ q) = φ t := by
    rw [ht, map_div₀, map_sub, map_add, map_one]
  rcases hdualE with h | h
  · left
    apply φ.injective
    have h' := h (φ q) hqE
    rw [htE, hQE, hQE] at h'
    rw [map_mul, map_pow, map_add, map_one, map_mul, map_pow, map_ofNat]
    exact h'
  · right
    apply φ.injective
    have h' := h (φ q) hqE
    rw [htE, hQE, hQE] at h'
    rw [map_mul, map_pow, map_add, map_one, map_neg, map_mul, map_pow, map_ofNat]
    exact h'

/-- `claim_high_temperature_partition_bounds` の必要十分版: `max |f| / 4 ≤ Z ≤ 2 max |f|`。

本文の証明の段を同じ順に辿る。`t := (1−q)/(1+q)` は `(0,1)` に入り（引用する主張）、
`t² + 2t − 1 < 0` を計算で示し、四つの `Q(t)` の正値性と低温側の下界（引用する主張）を `t` へ適用する。
双対因数分解・自明セクターの式（引用する主張）と `G ≥ 0`（係数が非負）から下界の鎖を作る。
自己双対性（引用する主張）を `x = q` で評価し、単射で係数の体の等号にして、各添字で `k Q(t) = |Q(q)|`、
最大を取って `k M(t) = M^abs(q)`。上界は有限トーラスの式（引用する主張）から。

使うのは次だけである。
* 係数の体 `K` は線型順序体。`k = c/d` の割り算と、絶対値・最大 `sup'` に要る。自己双対性の等式は
  別の体 `E`（本文の代数的数）で述べられ、環準同型 `φ : K → E` で `K` へ戻す。
* 引用する主張の結論 `htI`・`hsign`・`hlow`・`hfac`・`htriv`・`hZ`・`hdualE`。`Q` を `E` で評価した値が
  `φ` と可換であること（`hQE`、整数係数の多項式の値）と、三つのセクター値の非負性（`h01`・`h10`・`h11`）。
* 符号 `ε` の値は使わない。
-/
theorem high_temperature_partition_bounds_necSuf {K E ι : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] [Field E] [Fintype ι] (hne : (Finset.univ : Finset ι).Nonempty)
    (hcard : Fintype.card ι = 4) (φ : K →+* E)
    (Q : K → ι → K) (QE : E → ι → E) (Zf : K → K) (N M : ℕ)
    (q t G₀₀ G₀₁ G₁₀ G₁₁ : K) (hq0 : 0 < q) (hq1 : q < 1)
    (hc : 0 < q ^ 2 + 2 * q - 1) (ht : t = (1 - q) / (1 + q))
    (htI : 0 < t ∧ t < 1)
    (hsign : ∀ u : K, 0 < u → u < 1 → u ^ 2 + 2 * u - 1 < 0 → ∀ i, 0 < Q u i)
    (hlow : ∀ u : K, 0 < u → u < 1 → u ^ 2 + 2 * u - 1 < 0 →
      Finset.univ.sup' hne (Q u) / 2 ≤ Zf u)
    (hfac : 2 ^ M * Zf q = (1 + q) ^ N * (G₀₀ + G₀₁ + G₁₀ + G₁₁))
    (h01 : 0 ≤ G₀₁) (h10 : 0 ≤ G₁₀) (h11 : 0 ≤ G₁₁) (htriv : Zf t = 2 * G₀₀)
    (hZ : 2 * Zf q = ∑ i, Q q i)
    (hQE : ∀ r j, QE (φ r) j = φ (Q r j))
    (hdualE : ∀ i, (∀ x : E, 1 + x ≠ 0 →
        (1 + x) ^ N * QE ((1 - x) / (1 + x)) i = 2 ^ M * QE x i) ∨
      (∀ x : E, 1 + x ≠ 0 →
        (1 + x) ^ N * QE ((1 - x) / (1 + x)) i = -(2 ^ M * QE x i))) :
    Finset.univ.sup' hne (fun i => |Q q i|) / 4 ≤ Zf q ∧
      Zf q ≤ 2 * Finset.univ.sup' hne (fun i => |Q q i|) := by
  have h1q : 0 < 1 + q := by linarith
  have hc' : 0 < (1 + q) ^ N := by positivity
  have hd : (0 : K) < 2 ^ M := by positivity
  -- `t² + 2t − 1 < 0`
  have htc := kw_dual_self_dual_neg_necSuf hq0 hc ht
  -- 四つの `Q(t)` は正
  have hg : ∀ i, 0 < Q t i := hsign t htI.1 htI.2 htc
  -- 自己双対性を `x = q` で評価して係数の体の等号へ
  have hdual : ∀ i, (1 + q) ^ N * Q t i = 2 ^ M * Q q i ∨
      (1 + q) ^ N * Q t i = -(2 ^ M * Q q i) := fun i =>
    duality_eval_injective_necSuf φ Q QE N M q t i (ne_of_gt h1q) ht hQE (hdualE i)
  -- 下界の鎖と上界
  obtain ⟨hlower, hupper⟩ := high_temperature_dual_bounds_necSuf hne hcard (Q q) (Zf q) (Zf t)
    (Finset.univ.sup' hne (Q t)) ((1 + q) ^ N) (2 ^ M) G₀₀ G₀₁ G₁₀ G₁₁ hd hc'.le hfac
    h01 h10 h11 htriv (hlow t htI.1 htI.2 htc) hZ
  -- 正の有理数倍は最大値を保つ
  have hmax := duality_scaled_max_eq_abs_max_necSuf hne (Q q) (Q t) hc' hd hdual hg
  have hdne : (2 : K) ^ M ≠ 0 := ne_of_gt hd
  refine ⟨?_, hupper⟩
  calc Finset.univ.sup' hne (fun i => |Q q i|) / 4
      = (1 + q) ^ N / (2 ^ M * 4) * Finset.univ.sup' hne (Q t) := by
        rw [← hmax]
        field_simp
    _ ≤ Zf q := hlower

end Ising2DLambda.NecSuf.KacWard
