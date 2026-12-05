/-
# 具体版: `hat(Z)_μ^{(±)}, hat(Y)_μ` についてのテイラー係数の抽出

対応する人手の主張は、本文から参照用ノート `structured-latex/notes/integer_momentum_route_not_adopted.ts` へ
退避した次のものである。本ファイルはその形式化の記録である。

* もと `TV1_hatZ_hatY_005_claim_extract_taylor_coefficient`（ラベル `extract_taylor_coefficient_of_Z_Y`）
  — (h1.z)・(h1.y)・(h2.z−)・(h2.y) の級数の和が `cosh K_1`、`i e^{-i2πμ/M} sinh K_1` 等の係数になること

## ノートとの対応

ノートの `K_1, K_2^* ∈ ℝ` は Lean の `K1 K2star : ℝ`、その像は `(K1 : ℂ)`、`G_1 := (i/2)K_1H_1^{(±)}` は
`((1/2 : ℂ) * i * (K1 : ℂ)) • H1 M η`、`G_2 := iK_2^*H_2` は `(i * (K2star : ℂ)) • H2 M`、
`e_- = exp(-i2πμ/M)`・`e_+ = exp(i2πμ/M)` は `expPhase M μ`・`expPhase M (-μ)`、`cosh K_1` は `((Real.cosh K1 : ℝ) : ℂ)` である。

ノートの各式の鎖は、
1. `n = 0` の項を分け、`n ≥ 1` の各項へ `cosh_sinh_coefficient_conversion` を当てる、
2. `n = 0` の項を偶数側の和へ吸収する、
3. `n` に依らない行列と係数を和の外へ出す、
4. 「sinh, cosh のテイラー展開」、
（(h1.y)・(h2.y) は続けて 5. 行列の和の可換律）である。
1 の各項は `adPow_G1_*_of_even`・`_of_odd` ほかで、`cosh_sinh_coefficient_conversion` の具体版
（`ClaimCoefficientConversionHatZHatY.lean`）を `n = 2k`・`2k+1` の形から引き、`exponential_series_of_even_odd_power_terms` の
仮定の形に並べ替える（並べ替えと ℝ から ℂ への移し替えの段はノートの行ではない）。
ノートの 1〜4 の鎖は、無限和を偶数項と奇数項へ分けて並べ替える段の根拠を書いていない。本文の経路は、同じ鎖を
主張 `exponential_series_of_even_odd_power_terms`（部分和の極限としての級数の和を、偶数項・奇数項の評価で cosh・sinh に結ぶ）
に置き換えた。本ファイルもノートの 1〜4 をその具体版 1 段で受ける（印 `ノート 1〜4` の段）。
この主張の偶数側の仮定は `n = 0` を含むので、ノートの「`n = 0` の項を分ける」「偶数側の和へ吸収する」は Lean では生じない。
本文の経路の `extract_taylor_coefficient_of_check_Z_Y`（`EigenvalueProblem/ReductionToATheta/ClaimExtractTaylor.lean`）と同じ当て方で、
行列の添字を `Φ := toFinPowAlgEquiv M` で `Fin (2^M)` へ移して当て、逆写像で戻す（移す段・戻す段はノートの行ではない）。
ノートの 5 は `matrix_add_comm`。

ノートの級数の和は部分和の極限である。各主張は、`Φ` で移した部分和がその値の像へ収束すること（`exponential_series_of_even_odd_power_terms`
の 1 つ目）と、Lean の級数の和 `∑'` の値の 2 つを述べる。`∑'` と部分和の極限を結ぶ段が使う `HasSum` は
`exp_X_Y_exp_-X` の具体版 `hasSum_matExp_conj` から取る（人手の行ではない）。

必要十分版は置かない。理由は本文の経路の `ClaimExtractTaylor.lean` と同じで、このファイル固有の段は ℂ の積の並べ替えだけである。
-/
import Ising2D.RoutesNotAdopted.IntegerMomentum.ClaimCoefficientConversionHatZHatY
import Ising2D.EigenvalueProblem.ReductionToATheta.ClaimExtractTaylor

namespace Ising2D

open Nat Filter Topology

variable {M : ℕ}

attribute [local instance] Matrix.frobeniusNormedAddCommGroup Matrix.frobeniusNormSMulClass

/-! ## 各項（`cosh_sinh_coefficient_conversion` を `exponential_series_of_even_odd_power_terms` の仮定の形へ） -/

/-- **ノート (h1.z) の `n` 偶数の場合**: `ad^n_{G_1}(hat(Z)_μ^{(±)}) = (K_1)_ℂ^n hat(Z)_μ^{(±)}`。 -/
theorem adPow_G1_hatZ_of_even (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (K1 : ℝ) (μ : ℤ) {n : ℕ} (hn : Even n) :
    adPow (((1 / 2 : ℂ) * Complex.I * (K1 : ℂ)) • H1 M η) n (hatZ M η μ)
      = (K1 : ℂ) ^ n • hatZ M η μ := by
  obtain ⟨k, rfl⟩ := hn
  rw [← two_mul]
  exact conversion_H1_hatZ_even hM hη (K1 : ℂ) μ k  -- ノート 1 の各項: (h1.z) の偶数の場合

/-- **ノート (h1.z) の `n` 奇数の場合**: `ad^n_{G_1}(hat(Z)_μ^{(±)}) = ((ie_-)(K_1)_ℂ^n)hat(Y)_μ`。
2〜4 段目は `exponential_series_of_even_odd_power_terms` の仮定の形 `(c x^n) B` に合わせる並べ替えで、ノートの行ではない。 -/
theorem adPow_G1_hatZ_of_odd (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (K1 : ℝ) (μ : ℤ) {n : ℕ} (hn : Odd n) :
    adPow (((1 / 2 : ℂ) * Complex.I * (K1 : ℂ)) • H1 M η) n (hatZ M η μ)
      = ((Complex.I * expPhase M μ) * (K1 : ℂ) ^ n) • hatY M μ :=
  calc adPow (((1 / 2 : ℂ) * Complex.I * (K1 : ℂ)) • H1 M η) n (hatZ M η μ)
      = (Complex.I * (K1 : ℂ) ^ n * expPhase M μ) • hatY M μ := by
        obtain ⟨k, rfl⟩ := hn
        exact conversion_H1_hatZ_odd hM hη (K1 : ℂ) μ k   -- ノート 1 の各項: (h1.z) の奇数の場合
    _ = (Complex.I * ((K1 : ℂ) ^ n * expPhase M μ)) • hatY M μ := by
        rw [complex_numbers_form_a_field_mul_assoc]           -- 積の結合律（ノートの行ではない）
    _ = (Complex.I * (expPhase M μ * (K1 : ℂ) ^ n)) • hatY M μ := by
        rw [complex_numbers_form_a_field_mul_comm ((K1 : ℂ) ^ n)] -- 積の可換律（ノートの行ではない）
    _ = ((Complex.I * expPhase M μ) * (K1 : ℂ) ^ n) • hatY M μ := by
        rw [← complex_numbers_form_a_field_mul_assoc]         -- 積の結合律（ノートの行ではない）

/-- **ノート (h1.y) の `n` 偶数の場合**: `ad^n_{G_1}(hat(Y)_μ) = (K_1)_ℂ^n hat(Y)_μ`。 -/
theorem adPow_G1_hatY_of_even (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (K1 : ℝ) (μ : ℤ) {n : ℕ} (hn : Even n) :
    adPow (((1 / 2 : ℂ) * Complex.I * (K1 : ℂ)) • H1 M η) n (hatY M μ)
      = (K1 : ℂ) ^ n • hatY M μ := by
  obtain ⟨k, rfl⟩ := hn
  rw [← two_mul]
  exact conversion_H1_hatY_even hM hη (K1 : ℂ) μ k  -- ノート 1 の各項: (h1.y) の偶数の場合

/-- **ノート (h1.y) の `n` 奇数の場合**: `ad^n_{G_1}(hat(Y)_μ) = (((-i)e_+)(K_1)_ℂ^n)hat(Z)_μ^{(±)}`。
2〜4 段目は `exponential_series_of_even_odd_power_terms` の仮定の形 `(c x^n) B` に合わせる並べ替えで、ノートの行ではない。 -/
theorem adPow_G1_hatY_of_odd (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (K1 : ℝ) (μ : ℤ) {n : ℕ} (hn : Odd n) :
    adPow (((1 / 2 : ℂ) * Complex.I * (K1 : ℂ)) • H1 M η) n (hatY M μ)
      = ((-Complex.I * expPhase M (-μ)) * (K1 : ℂ) ^ n) • hatZ M η μ :=
  calc adPow (((1 / 2 : ℂ) * Complex.I * (K1 : ℂ)) • H1 M η) n (hatY M μ)
      = (-Complex.I * (K1 : ℂ) ^ n * expPhase M (-μ)) • hatZ M η μ := by
        obtain ⟨k, rfl⟩ := hn
        exact conversion_H1_hatY_odd hM hη (K1 : ℂ) μ k   -- ノート 1 の各項: (h1.y) の奇数の場合
    _ = (-Complex.I * ((K1 : ℂ) ^ n * expPhase M (-μ))) • hatZ M η μ := by
        rw [complex_numbers_form_a_field_mul_assoc]           -- 積の結合律（ノートの行ではない）
    _ = (-Complex.I * (expPhase M (-μ) * (K1 : ℂ) ^ n)) • hatZ M η μ := by
        rw [complex_numbers_form_a_field_mul_comm ((K1 : ℂ) ^ n)] -- 積の可換律（ノートの行ではない）
    _ = ((-Complex.I * expPhase M (-μ)) * (K1 : ℂ) ^ n) • hatZ M η μ := by
        rw [← complex_numbers_form_a_field_mul_assoc]         -- 積の結合律（ノートの行ではない）

/-- **ノート (h2.z−) の `n` 偶数の場合**: `ad^n_{G_2}(hat(Z)_μ^{(-)}) = ((2K_2^*)_ℂ)^n hat(Z)_μ^{(-)}`。
2 段目は `exponential_series_of_even_odd_power_terms` の仮定の形 `x^n` に合わせる ℝ から ℂ への移し替えで、ノートの行ではない。 -/
theorem adPow_G2_hatZMinus_of_even (hM : M ≠ 0) (K2star : ℝ) (μ : ℤ) {n : ℕ} (hn : Even n) :
    adPow ((Complex.I * (K2star : ℂ)) • H2 M) n (hatZ M 1 μ)
      = ((2 * K2star : ℝ) : ℂ) ^ n • hatZ M 1 μ :=
  calc adPow ((Complex.I * (K2star : ℂ)) • H2 M) n (hatZ M 1 μ)
      = (2 * (K2star : ℂ)) ^ n • hatZ M 1 μ := by
        obtain ⟨k, rfl⟩ := hn
        rw [← two_mul]
        exact conversion_H2_hatZMinus_even hM (K2star : ℂ) μ k      -- ノート 1 の各項: (h2.z−) の偶数の場合
    _ = ((2 * K2star : ℝ) : ℂ) ^ n • hatZ M 1 μ := by
        rw [two_mul_real_inclusion]                           -- `2(K_2^*)_ℂ = (2K_2^*)_ℂ`（ノートの行ではない）

/-- **ノート (h2.z−) の `n` 奇数の場合**: `ad^n_{G_2}(hat(Z)_μ^{(-)}) = ((-i)((2K_2^*)_ℂ)^n)hat(Y)_μ`。
2 段目は `exponential_series_of_even_odd_power_terms` の仮定の形 `x^n` に合わせる ℝ から ℂ への移し替えで、ノートの行ではない。 -/
theorem adPow_G2_hatZMinus_of_odd (hM : M ≠ 0) (K2star : ℝ) (μ : ℤ) {n : ℕ} (hn : Odd n) :
    adPow ((Complex.I * (K2star : ℂ)) • H2 M) n (hatZ M 1 μ)
      = (-Complex.I * ((2 * K2star : ℝ) : ℂ) ^ n) • hatY M μ :=
  calc adPow ((Complex.I * (K2star : ℂ)) • H2 M) n (hatZ M 1 μ)
      = (-Complex.I * (2 * (K2star : ℂ)) ^ n) • hatY M μ := by
        obtain ⟨k, rfl⟩ := hn
        exact conversion_H2_hatZMinus_odd hM (K2star : ℂ) μ k       -- ノート 1 の各項: (h2.z−) の奇数の場合
    _ = (-Complex.I * ((2 * K2star : ℝ) : ℂ) ^ n) • hatY M μ := by
        rw [two_mul_real_inclusion]                           -- `2(K_2^*)_ℂ = (2K_2^*)_ℂ`（ノートの行ではない）

/-- **ノート (h2.y) の `n` 偶数の場合**: `ad^n_{G_2}(hat(Y)_μ) = ((2K_2^*)_ℂ)^n hat(Y)_μ`。
2 段目は `exponential_series_of_even_odd_power_terms` の仮定の形 `x^n` に合わせる ℝ から ℂ への移し替えで、ノートの行ではない。 -/
theorem adPow_G2_hatY_of_even (hM : M ≠ 0) (K2star : ℝ) (μ : ℤ) {n : ℕ} (hn : Even n) :
    adPow ((Complex.I * (K2star : ℂ)) • H2 M) n (hatY M μ)
      = ((2 * K2star : ℝ) : ℂ) ^ n • hatY M μ :=
  calc adPow ((Complex.I * (K2star : ℂ)) • H2 M) n (hatY M μ)
      = (2 * (K2star : ℂ)) ^ n • hatY M μ := by
        obtain ⟨k, rfl⟩ := hn
        rw [← two_mul]
        exact conversion_H2_hatY_even hM (K2star : ℂ) μ k      -- ノート 1 の各項: (h2.y) の偶数の場合
    _ = ((2 * K2star : ℝ) : ℂ) ^ n • hatY M μ := by
        rw [two_mul_real_inclusion]                           -- `2(K_2^*)_ℂ = (2K_2^*)_ℂ`（ノートの行ではない）

/-- **ノート (h2.y) の `n` 奇数の場合**: `ad^n_{G_2}(hat(Y)_μ) = (i((2K_2^*)_ℂ)^n)hat(Z)_μ^{(-)}`。
2 段目は `exponential_series_of_even_odd_power_terms` の仮定の形 `x^n` に合わせる ℝ から ℂ への移し替えで、ノートの行ではない。 -/
theorem adPow_G2_hatY_of_odd (hM : M ≠ 0) (K2star : ℝ) (μ : ℤ) {n : ℕ} (hn : Odd n) :
    adPow ((Complex.I * (K2star : ℂ)) • H2 M) n (hatY M μ)
      = (Complex.I * ((2 * K2star : ℝ) : ℂ) ^ n) • hatZ M 1 μ :=
  calc adPow ((Complex.I * (K2star : ℂ)) • H2 M) n (hatY M μ)
      = (Complex.I * (2 * (K2star : ℂ)) ^ n) • hatZ M 1 μ := by
        obtain ⟨k, rfl⟩ := hn
        exact conversion_H2_hatY_odd hM (K2star : ℂ) μ k       -- ノート 1 の各項: (h2.y) の奇数の場合
    _ = (Complex.I * ((2 * K2star : ℝ) : ℂ) ^ n) • hatZ M 1 μ := by
        rw [two_mul_real_inclusion]                           -- `2(K_2^*)_ℂ = (2K_2^*)_ℂ`（ノートの行ではない）

/-! ## 4 つの級数（`exponential_series_of_even_odd_power_terms` を `Φ` で移して当てる） -/

/-- **ノート (h1.z)**: `Σ_{n=0}^{∞}(1/n!)_ℂ ad^n_{G_1}(hat(Z)_μ^{(±)}) = (cosh K_1)_ℂ hat(Z)_μ^{(±)} + ((ie_-)(sinh K_1)_ℂ)hat(Y)_μ`。
1 つ目は `Φ` で移した部分和の収束、2 つ目は級数の和の値である。印 `ノート 1〜4` の段がノートの 1〜4 行目に当たる。 -/
theorem extract_taylor_H1_hatZ (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (K1 : ℝ) (μ : ℤ) :
    Tendsto (fun N => evenOddPartialSum (fun n => toFinPowAlgEquiv M
          (adPow (((1 / 2 : ℂ) * Complex.I * (K1 : ℂ)) • H1 M η) n (hatZ M η μ))) N) atTop
        (𝓝 (toFinPowAlgEquiv M (((Real.cosh K1 : ℝ) : ℂ) • hatZ M η μ
          + ((Complex.I * expPhase M μ) * ((Real.sinh K1 : ℝ) : ℂ)) • hatY M μ)))
      ∧ ∑' n : ℕ, ((n ! : ℂ))⁻¹ •
          adPow (((1 / 2 : ℂ) * Complex.I * (K1 : ℂ)) • H1 M η) n (hatZ M η μ)
        = ((Real.cosh K1 : ℝ) : ℂ) • hatZ M η μ
          + ((Complex.I * expPhase M μ) * ((Real.sinh K1 : ℝ) : ℂ)) • hatY M μ := by
  set G := ((1 / 2 : ℂ) * Complex.I * (K1 : ℂ)) • H1 M η with hG
  set Φ := toFinPowAlgEquiv M with hΦ
  -- `exponential_series_of_even_odd_power_terms` を `A = Φ(hat(Z)_μ^{(±)})`、`B = Φ(hat(Y)_μ)`、`x = K_1`、`c = ie_-`、
  -- `T_n := Φ(ad^n_{G_1}(hat(Z)_μ^{(±)}))` で当てる（仮定は各項の 2 つの場合。続く `map_smul` は `Φ` をスカラー倍の内側へ移す段で、ノートの行ではない）
  have h := exponential_series_of_even_odd_power_terms (Φ (hatZ M η μ)) (Φ (hatY M μ)) K1
    (Complex.I * expPhase M μ) (fun n => Φ (adPow G n (hatZ M η μ)))
    (fun _ hn => by rw [hG, adPow_G1_hatZ_of_even hM hη K1 μ hn, map_smul])
    (fun _ hn => by rw [hG, adPow_G1_hatZ_of_odd hM hη K1 μ hn, map_smul])
  -- 1 つ目（部分和の収束）: `Φ` を右辺の和とスカラー倍へ移す段（ノートの行ではない）のあと `h.1`
  refine ⟨by rw [map_add, map_smul, map_smul]; exact h.1, ?_⟩
  calc ∑' n : ℕ, ((n ! : ℂ))⁻¹ • adPow G n (hatZ M η μ)
      = Φ.symm (Φ (∑' n : ℕ, ((n ! : ℂ))⁻¹ • adPow G n (hatZ M η μ))) :=
        (Φ.symm_apply_apply _).symm                           -- `Φ` で移して戻す
    _ = Φ.symm (evenOddSeriesSum (fun n => Φ (adPow G n (hatZ M η μ)))) := by
        rw [toFinPow_eq_evenOddSeriesSum_of_hasSum (hasSum_matExp_conj G (hatZ M η μ)).summable.hasSum]
                                                              -- 級数の和を部分和の極限で読む
    _ = Φ.symm (((Real.cosh K1 : ℝ) : ℂ) • Φ (hatZ M η μ)
          + ((Complex.I * expPhase M μ) * ((Real.sinh K1 : ℝ) : ℂ)) • Φ (hatY M μ)) := by
        rw [h.2]                                              -- ノート 1〜4: `exponential_series_of_even_odd_power_terms`
    _ = ((Real.cosh K1 : ℝ) : ℂ) • hatZ M η μ
          + ((Complex.I * expPhase M μ) * ((Real.sinh K1 : ℝ) : ℂ)) • hatY M μ := by
        rw [map_add, map_smul, map_smul, AlgEquiv.symm_apply_apply, AlgEquiv.symm_apply_apply]
                                                              -- `Φ^{-1}` で戻す

/-- **ノート (h1.y)**: `Σ_{n=0}^{∞}(1/n!)_ℂ ad^n_{G_1}(hat(Y)_μ) = (((-i)e_+)(sinh K_1)_ℂ)hat(Z)_μ^{(±)} + (cosh K_1)_ℂ hat(Y)_μ`。
印 `ノート 1〜4` の段がノートの 1〜4 行目に、印 `ノート 5` の段が 5 行目に当たる。 -/
theorem extract_taylor_H1_hatY (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (K1 : ℝ) (μ : ℤ) :
    Tendsto (fun N => evenOddPartialSum (fun n => toFinPowAlgEquiv M
          (adPow (((1 / 2 : ℂ) * Complex.I * (K1 : ℂ)) • H1 M η) n (hatY M μ))) N) atTop
        (𝓝 (toFinPowAlgEquiv M (((-Complex.I * expPhase M (-μ)) * ((Real.sinh K1 : ℝ) : ℂ)) • hatZ M η μ
          + ((Real.cosh K1 : ℝ) : ℂ) • hatY M μ)))
      ∧ ∑' n : ℕ, ((n ! : ℂ))⁻¹ •
          adPow (((1 / 2 : ℂ) * Complex.I * (K1 : ℂ)) • H1 M η) n (hatY M μ)
        = ((-Complex.I * expPhase M (-μ)) * ((Real.sinh K1 : ℝ) : ℂ)) • hatZ M η μ
          + ((Real.cosh K1 : ℝ) : ℂ) • hatY M μ := by
  set G := ((1 / 2 : ℂ) * Complex.I * (K1 : ℂ)) • H1 M η with hG
  set Φ := toFinPowAlgEquiv M with hΦ
  -- `A = Φ(hat(Y)_μ)`、`B = Φ(hat(Z)_μ^{(±)})`、`x = K_1`、`c = (-i)e_+` で当てる
  have h := exponential_series_of_even_odd_power_terms (Φ (hatY M μ)) (Φ (hatZ M η μ)) K1
    (-Complex.I * expPhase M (-μ)) (fun n => Φ (adPow G n (hatY M μ)))
    (fun _ hn => by rw [hG, adPow_G1_hatY_of_even hM hη K1 μ hn, map_smul])
    (fun _ hn => by rw [hG, adPow_G1_hatY_of_odd hM hη K1 μ hn, map_smul])
  -- 1 つ目（部分和の収束）: `Φ` を右辺の和とスカラー倍へ移す段（ノートの行ではない）と
  -- `matrix_sum_is_commutative`（`matrix_add_comm`。ノート 5）のあと `h.1`
  refine ⟨by rw [map_add, map_smul, map_smul, matrix_add_comm]; exact h.1, ?_⟩
  calc ∑' n : ℕ, ((n ! : ℂ))⁻¹ • adPow G n (hatY M μ)
      = Φ.symm (Φ (∑' n : ℕ, ((n ! : ℂ))⁻¹ • adPow G n (hatY M μ))) :=
        (Φ.symm_apply_apply _).symm                           -- `Φ` で移して戻す
    _ = Φ.symm (evenOddSeriesSum (fun n => Φ (adPow G n (hatY M μ)))) := by
        rw [toFinPow_eq_evenOddSeriesSum_of_hasSum (hasSum_matExp_conj G (hatY M μ)).summable.hasSum]
                                                              -- 級数の和を部分和の極限で読む
    _ = Φ.symm (((Real.cosh K1 : ℝ) : ℂ) • Φ (hatY M μ)
          + ((-Complex.I * expPhase M (-μ)) * ((Real.sinh K1 : ℝ) : ℂ)) • Φ (hatZ M η μ)) := by
        rw [h.2]                                              -- ノート 1〜4: `exponential_series_of_even_odd_power_terms`
    _ = Φ.symm (((-Complex.I * expPhase M (-μ)) * ((Real.sinh K1 : ℝ) : ℂ)) • Φ (hatZ M η μ)
          + ((Real.cosh K1 : ℝ) : ℂ) • Φ (hatY M μ)) := by
        rw [matrix_add_comm]                                  -- ノート 5: `matrix_sum_is_commutative`
    _ = ((-Complex.I * expPhase M (-μ)) * ((Real.sinh K1 : ℝ) : ℂ)) • hatZ M η μ
          + ((Real.cosh K1 : ℝ) : ℂ) • hatY M μ := by
        rw [map_add, map_smul, map_smul, AlgEquiv.symm_apply_apply, AlgEquiv.symm_apply_apply]
                                                              -- `Φ^{-1}` で戻す

/-- **ノート (h2.z−)**: `Σ_{n=0}^{∞}(1/n!)_ℂ ad^n_{G_2}(hat(Z)_μ^{(-)}) = (cosh 2K_2^*)_ℂ hat(Z)_μ^{(-)} + ((-i)(sinh 2K_2^*)_ℂ)hat(Y)_μ`。
印 `ノート 1〜4` の段がノートの 1〜4 行目に当たる。 -/
theorem extract_taylor_H2_hatZMinus (hM : M ≠ 0) (K2star : ℝ) (μ : ℤ) :
    Tendsto (fun N => evenOddPartialSum (fun n => toFinPowAlgEquiv M
          (adPow ((Complex.I * (K2star : ℂ)) • H2 M) n (hatZ M 1 μ))) N) atTop
        (𝓝 (toFinPowAlgEquiv M (((Real.cosh (2 * K2star) : ℝ) : ℂ) • hatZ M 1 μ
          + (-Complex.I * ((Real.sinh (2 * K2star) : ℝ) : ℂ)) • hatY M μ)))
      ∧ ∑' n : ℕ, ((n ! : ℂ))⁻¹ • adPow ((Complex.I * (K2star : ℂ)) • H2 M) n (hatZ M 1 μ)
        = ((Real.cosh (2 * K2star) : ℝ) : ℂ) • hatZ M 1 μ
          + (-Complex.I * ((Real.sinh (2 * K2star) : ℝ) : ℂ)) • hatY M μ := by
  set G := (Complex.I * (K2star : ℂ)) • H2 M with hG
  set Φ := toFinPowAlgEquiv M with hΦ
  -- `A = Φ(hat(Z)_μ^{(-)})`、`B = Φ(hat(Y)_μ)`、`x = 2K_2^*`、`c = -i` で当てる
  have h := exponential_series_of_even_odd_power_terms (Φ (hatZ M 1 μ)) (Φ (hatY M μ)) (2 * K2star)
    (-Complex.I) (fun n => Φ (adPow G n (hatZ M 1 μ)))
    (fun _ hn => by rw [hG, adPow_G2_hatZMinus_of_even hM K2star μ hn, map_smul])
    (fun _ hn => by rw [hG, adPow_G2_hatZMinus_of_odd hM K2star μ hn, map_smul])
  -- 1 つ目（部分和の収束）: `Φ` を右辺の和とスカラー倍へ移す段（ノートの行ではない）のあと `h.1`
  refine ⟨by rw [map_add, map_smul, map_smul]; exact h.1, ?_⟩
  calc ∑' n : ℕ, ((n ! : ℂ))⁻¹ • adPow G n (hatZ M 1 μ)
      = Φ.symm (Φ (∑' n : ℕ, ((n ! : ℂ))⁻¹ • adPow G n (hatZ M 1 μ))) :=
        (Φ.symm_apply_apply _).symm                           -- `Φ` で移して戻す
    _ = Φ.symm (evenOddSeriesSum (fun n => Φ (adPow G n (hatZ M 1 μ)))) := by
        rw [toFinPow_eq_evenOddSeriesSum_of_hasSum (hasSum_matExp_conj G (hatZ M 1 μ)).summable.hasSum]
                                                              -- 級数の和を部分和の極限で読む
    _ = Φ.symm (((Real.cosh (2 * K2star) : ℝ) : ℂ) • Φ (hatZ M 1 μ)
          + (-Complex.I * ((Real.sinh (2 * K2star) : ℝ) : ℂ)) • Φ (hatY M μ)) := by
        rw [h.2]                                              -- ノート 1〜4: `exponential_series_of_even_odd_power_terms`
    _ = ((Real.cosh (2 * K2star) : ℝ) : ℂ) • hatZ M 1 μ
          + (-Complex.I * ((Real.sinh (2 * K2star) : ℝ) : ℂ)) • hatY M μ := by
        rw [map_add, map_smul, map_smul, AlgEquiv.symm_apply_apply, AlgEquiv.symm_apply_apply]
                                                              -- `Φ^{-1}` で戻す

/-- **ノート (h2.y)**: `Σ_{n=0}^{∞}(1/n!)_ℂ ad^n_{G_2}(hat(Y)_μ) = (i(sinh 2K_2^*)_ℂ)hat(Z)_μ^{(-)} + (cosh 2K_2^*)_ℂ hat(Y)_μ`。
印 `ノート 1〜4` の段がノートの 1〜4 行目に、印 `ノート 5` の段が 5 行目に当たる。 -/
theorem extract_taylor_H2_hatY (hM : M ≠ 0) (K2star : ℝ) (μ : ℤ) :
    Tendsto (fun N => evenOddPartialSum (fun n => toFinPowAlgEquiv M
          (adPow ((Complex.I * (K2star : ℂ)) • H2 M) n (hatY M μ))) N) atTop
        (𝓝 (toFinPowAlgEquiv M ((Complex.I * ((Real.sinh (2 * K2star) : ℝ) : ℂ)) • hatZ M 1 μ
          + ((Real.cosh (2 * K2star) : ℝ) : ℂ) • hatY M μ)))
      ∧ ∑' n : ℕ, ((n ! : ℂ))⁻¹ • adPow ((Complex.I * (K2star : ℂ)) • H2 M) n (hatY M μ)
        = (Complex.I * ((Real.sinh (2 * K2star) : ℝ) : ℂ)) • hatZ M 1 μ
          + ((Real.cosh (2 * K2star) : ℝ) : ℂ) • hatY M μ := by
  set G := (Complex.I * (K2star : ℂ)) • H2 M with hG
  set Φ := toFinPowAlgEquiv M with hΦ
  -- `A = Φ(hat(Y)_μ)`、`B = Φ(hat(Z)_μ^{(-)})`、`x = 2K_2^*`、`c = i` で当てる
  have h := exponential_series_of_even_odd_power_terms (Φ (hatY M μ)) (Φ (hatZ M 1 μ)) (2 * K2star)
    Complex.I (fun n => Φ (adPow G n (hatY M μ)))
    (fun _ hn => by rw [hG, adPow_G2_hatY_of_even hM K2star μ hn, map_smul])
    (fun _ hn => by rw [hG, adPow_G2_hatY_of_odd hM K2star μ hn, map_smul])
  -- 1 つ目（部分和の収束）: `Φ` を右辺の和とスカラー倍へ移す段（ノートの行ではない）と
  -- `matrix_sum_is_commutative`（`matrix_add_comm`。ノート 5）のあと `h.1`
  refine ⟨by rw [map_add, map_smul, map_smul, matrix_add_comm]; exact h.1, ?_⟩
  calc ∑' n : ℕ, ((n ! : ℂ))⁻¹ • adPow G n (hatY M μ)
      = Φ.symm (Φ (∑' n : ℕ, ((n ! : ℂ))⁻¹ • adPow G n (hatY M μ))) :=
        (Φ.symm_apply_apply _).symm                           -- `Φ` で移して戻す
    _ = Φ.symm (evenOddSeriesSum (fun n => Φ (adPow G n (hatY M μ)))) := by
        rw [toFinPow_eq_evenOddSeriesSum_of_hasSum (hasSum_matExp_conj G (hatY M μ)).summable.hasSum]
                                                              -- 級数の和を部分和の極限で読む
    _ = Φ.symm (((Real.cosh (2 * K2star) : ℝ) : ℂ) • Φ (hatY M μ)
          + (Complex.I * ((Real.sinh (2 * K2star) : ℝ) : ℂ)) • Φ (hatZ M 1 μ)) := by
        rw [h.2]                                              -- ノート 1〜4: `exponential_series_of_even_odd_power_terms`
    _ = Φ.symm ((Complex.I * ((Real.sinh (2 * K2star) : ℝ) : ℂ)) • Φ (hatZ M 1 μ)
          + ((Real.cosh (2 * K2star) : ℝ) : ℂ) • Φ (hatY M μ)) := by
        rw [matrix_add_comm]                                  -- ノート 5: `matrix_sum_is_commutative`
    _ = (Complex.I * ((Real.sinh (2 * K2star) : ℝ) : ℂ)) • hatZ M 1 μ
          + ((Real.cosh (2 * K2star) : ℝ) : ℂ) • hatY M μ := by
        rw [map_add, map_smul, map_smul, AlgEquiv.symm_apply_apply, AlgEquiv.symm_apply_apply]
                                                              -- `Φ^{-1}` で戻す

end Ising2D
