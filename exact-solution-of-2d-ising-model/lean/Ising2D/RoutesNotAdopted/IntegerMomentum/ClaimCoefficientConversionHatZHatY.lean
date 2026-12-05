/-
# 具体版: `hat(Z)_μ^{(±)}, hat(Y)_μ` についての cosh / sinh の展開係数への変換

対応する人手の主張は、本文から参照用ノート `structured-latex/notes/integer_momentum_route_not_adopted.ts` へ
退避した次のものである。本ファイルはその形式化の記録である。

* もと `TV1_hatZ_hatY_003_claim_cosh_sinh_coefficient_conversion`（ラベル `cosh_sinh_coefficient_conversion`）
  — (h1.z)・(h1.y)・(h2.z−)・(h2.y) の `n` 重の入れ子交換子（生成子 `(i/2)K_1H_1^{(±)}`・`iK_2^*H_2`）を
  `cosh`・`sinh` の展開係数の形に直す

ノートの証明は、補題 1（生成子のスカラー倍 `ad_{αX}^n = α^n ad_X^n`）と補題 2（`i^n` の偶奇）を用意し、
4 式それぞれで「補題 1 → `nesting_of_commutator_of_H_and_Z` の代入 → スカラーの整理 → 補題 2 → 符号の整理」の鎖を書く。
補題 1・補題 2 は本文の経路の `cosh_sinh_coefficient_conversion_for_check` と同じ主張なので、その具体版
`adPow_smul_left`・`I_pow_even`・`I_pow_odd`・`half_I_pow`・`two_pow_inv_mul`
（`EigenvalueProblem/ReductionToATheta/ClaimCoefficientConversion.lean`）を引く。
代入する `nesting_of_commutator_of_H_and_Z` は `ClaimNestingCommutatorHatZHatY.lean` の具体版である。
鎖の段の分け方は本文の経路の `conversion_*` と同じである。各 `calc` の最初の段（生成子を `α` と `X` に分ける
`((1/2)·i·K_1)H = (i/2)(K_1H)`、`(iK_2^*)H_2 = i(K_2^*H_2)`）は、ノートの生成子の読み方に当たり、ノートの行ではない。
「ℂ の分配律・交換律」の段は、ノートの「スカラーの整理」の行に当たる。

## 記法の対応

* ノートの `H_1^{(±)}, hat(Z)_μ^{(±)}`（複号同順）は `H1 M η`, `hatZ M η μ`（`η * η = 1`）。`hat(Z)_μ^{(-)}` は `hatZ M 1 μ`。
* `exp(-i2πμ/M)` は `expPhase M μ`、`exp(i2πμ/M)` は `expPhase M (-μ)`。
* 右辺は `n` の偶奇で場合分けされているので、`n = 2k` と `n = 2k+1` を別の定理にする
  （`(-1)^{n/2} = (-1)^k`、`(-1)^{(n-1)/2} = (-1)^k`、`(-1)^{(n+1)/2} = (-1)^{k+1}`）。
* ノートは `K_1, K_2^* ∈ ℝ` と置くが、この主張の証明は実数であることを使わないので、`K1 K2star : ℂ` で立てる
  （本文の経路の `conversion_*` と同じ。実数の `K` には `((K : ℝ) : ℂ)` で当てる）。

必要十分版は置かない。このファイル固有の段は ℂ のスカラーの整理だけで、引く補題 1 と
`nesting_of_commutator_of_H_and_Z` はそれぞれ必要十分版を持つ（`NecSuf.iterComm_smul_left`、
`Ising2D/NecSuf/NestedCommutatorTwoDim.lean`）。
-/
import Ising2D.EigenvalueProblem.ReductionToATheta.ClaimCoefficientConversion
import Ising2D.RoutesNotAdopted.IntegerMomentum.ClaimNestingCommutatorHatZHatY

namespace Ising2D

variable {M : ℕ}

/-! ## ノート (h1.z)・(h1.y): `α = i/2`、`X = K_1 H_1^{(±)}` -/

/-- **ノート (h1.z) 偶数側**: `n = 2k` のとき `K_1^{2k} hat(Z)_μ^{(±)}`（符号が消える）。 -/
theorem conversion_H1_hatZ_even (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (K1 : ℂ) (μ : ℤ) (k : ℕ) :
    adPow (((1 / 2 : ℂ) * Complex.I * K1) • H1 M η) (2 * k) (hatZ M η μ)
      = (K1 ^ (2 * k)) • hatZ M η μ := by
  calc adPow (((1 / 2 : ℂ) * Complex.I * K1) • H1 M η) (2 * k) (hatZ M η μ)
      = adPow (((1 / 2 : ℂ) * Complex.I) • (K1 • H1 M η)) (2 * k) (hatZ M η μ) := by
        rw [scalar_multiple_is_associative_tensorPow]
    -- 補題 1
    _ = ((1 / 2 : ℂ) * Complex.I) ^ (2 * k) • adPow (K1 • H1 M η) (2 * k) (hatZ M η μ) :=
        adPow_smul_left _ _ _ _
    -- `nesting_of_commutator_of_H_and_Z` (h1.z)
    _ = ((1 / 2 : ℂ) * Complex.I) ^ (2 * k)
          • (((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k)) • hatZ M η μ) := by
        rw [nesting_H1_hatZ_even hM hη K1 μ k]
    -- `(i/2)^n = i^n 2^{-n}`
    _ = (Complex.I ^ (2 * k) * ((2 : ℂ) ^ (2 * k))⁻¹)
          • (((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k)) • hatZ M η μ) := by
        rw [half_I_pow]
    -- `(2K_1)^n = 2^n K_1^n`
    _ = (Complex.I ^ (2 * k) * ((2 : ℂ) ^ (2 * k))⁻¹)
          • (((-1 : ℂ) ^ k * ((2 : ℂ) ^ (2 * k) * K1 ^ (2 * k))) • hatZ M η μ) := by
        rw [mul_pow]
    -- ℂ の分配律・交換律
    _ = (Complex.I ^ (2 * k) * (((2 : ℂ) ^ (2 * k))⁻¹ * (2 : ℂ) ^ (2 * k))
          * (-1 : ℂ) ^ k * K1 ^ (2 * k)) • hatZ M η μ := by
        rw [scalar_multiple_is_associative_tensorPow]
        congr 1
        ring
    -- `2^{-n} 2^n = 1`
    _ = (Complex.I ^ (2 * k) * (-1 : ℂ) ^ k * K1 ^ (2 * k)) • hatZ M η μ := by
        rw [two_pow_inv_mul, mul_one]
    -- 補題 2
    _ = ((-1 : ℂ) ^ k * (-1 : ℂ) ^ k * K1 ^ (2 * k)) • hatZ M η μ := by
        rw [I_pow_even]
    -- `n/2 + n/2 = n`
    _ = ((-1 : ℂ) ^ (2 * k) * K1 ^ (2 * k)) • hatZ M η μ := by
        rw [← pow_add, ← two_mul]
    -- `n` 偶数なら `(-1)^n = 1`
    _ = (K1 ^ (2 * k)) • hatZ M η μ := by
        rw [pow_mul, neg_one_sq, one_pow, one_mul]

/-- **ノート (h1.z) 奇数側**: `n = 2k+1` のとき `i K_1^{2k+1} e^{-i2πμ/M} hat(Y)_μ`。 -/
theorem conversion_H1_hatZ_odd (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (K1 : ℂ) (μ : ℤ) (k : ℕ) :
    adPow (((1 / 2 : ℂ) * Complex.I * K1) • H1 M η) (2 * k + 1) (hatZ M η μ)
      = (Complex.I * K1 ^ (2 * k + 1) * expPhase M μ) • hatY M μ := by
  calc adPow (((1 / 2 : ℂ) * Complex.I * K1) • H1 M η) (2 * k + 1) (hatZ M η μ)
      = adPow (((1 / 2 : ℂ) * Complex.I) • (K1 • H1 M η)) (2 * k + 1) (hatZ M η μ) := by
        rw [scalar_multiple_is_associative_tensorPow]
    -- 補題 1
    _ = ((1 / 2 : ℂ) * Complex.I) ^ (2 * k + 1)
          • adPow (K1 • H1 M η) (2 * k + 1) (hatZ M η μ) :=
        adPow_smul_left _ _ _ _
    -- `nesting_of_commutator_of_H_and_Z` (h1.z)
    _ = ((1 / 2 : ℂ) * Complex.I) ^ (2 * k + 1)
          • (((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k + 1) * expPhase M μ) • hatY M μ) := by
        rw [nesting_H1_hatZ_odd hM hη K1 μ k]
    -- `(i/2)^n = i^n 2^{-n}`
    _ = (Complex.I ^ (2 * k + 1) * ((2 : ℂ) ^ (2 * k + 1))⁻¹)
          • (((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k + 1) * expPhase M μ) • hatY M μ) := by
        rw [half_I_pow]
    -- `(2K_1)^n = 2^n K_1^n`
    _ = (Complex.I ^ (2 * k + 1) * ((2 : ℂ) ^ (2 * k + 1))⁻¹)
          • (((-1 : ℂ) ^ k * ((2 : ℂ) ^ (2 * k + 1) * K1 ^ (2 * k + 1)) * expPhase M μ)
            • hatY M μ) := by
        rw [mul_pow]
    -- ℂ の分配律・交換律
    _ = (Complex.I ^ (2 * k + 1) * (((2 : ℂ) ^ (2 * k + 1))⁻¹ * (2 : ℂ) ^ (2 * k + 1))
          * (-1 : ℂ) ^ k * K1 ^ (2 * k + 1) * expPhase M μ) • hatY M μ := by
        rw [scalar_multiple_is_associative_tensorPow]
        congr 1
        ring
    -- `2^{-n} 2^n = 1`
    _ = (Complex.I ^ (2 * k + 1) * (-1 : ℂ) ^ k * K1 ^ (2 * k + 1) * expPhase M μ)
          • hatY M μ := by
        rw [two_pow_inv_mul, mul_one]
    -- 補題 2
    _ = (Complex.I * (-1 : ℂ) ^ k * (-1 : ℂ) ^ k * K1 ^ (2 * k + 1) * expPhase M μ)
          • hatY M μ := by
        rw [I_pow_odd]
    -- `(n-1)/2 + (n-1)/2 = n-1`
    _ = (Complex.I * (-1 : ℂ) ^ (2 * k) * K1 ^ (2 * k + 1) * expPhase M μ) • hatY M μ := by
        rw [mul_assoc Complex.I, ← pow_add, ← two_mul]
    -- `n` 奇数なら `(-1)^{n-1} = 1`
    _ = (Complex.I * K1 ^ (2 * k + 1) * expPhase M μ) • hatY M μ := by
        rw [pow_mul, neg_one_sq, one_pow, mul_one]

/-- **ノート (h1.y) 偶数側**: `n = 2k` のとき `K_1^{2k} hat(Y)_μ`。 -/
theorem conversion_H1_hatY_even (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (K1 : ℂ) (μ : ℤ) (k : ℕ) :
    adPow (((1 / 2 : ℂ) * Complex.I * K1) • H1 M η) (2 * k) (hatY M μ)
      = (K1 ^ (2 * k)) • hatY M μ := by
  calc adPow (((1 / 2 : ℂ) * Complex.I * K1) • H1 M η) (2 * k) (hatY M μ)
      = adPow (((1 / 2 : ℂ) * Complex.I) • (K1 • H1 M η)) (2 * k) (hatY M μ) := by
        rw [scalar_multiple_is_associative_tensorPow]
    -- 補題 1
    _ = ((1 / 2 : ℂ) * Complex.I) ^ (2 * k) • adPow (K1 • H1 M η) (2 * k) (hatY M μ) :=
        adPow_smul_left _ _ _ _
    -- `nesting_of_commutator_of_H_and_Z` (h1.y)
    _ = ((1 / 2 : ℂ) * Complex.I) ^ (2 * k)
          • (((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k)) • hatY M μ) := by
        rw [nesting_H1_hatY_even hM hη K1 μ k]
    -- `(i/2)^n = i^n 2^{-n}`
    _ = (Complex.I ^ (2 * k) * ((2 : ℂ) ^ (2 * k))⁻¹)
          • (((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k)) • hatY M μ) := by
        rw [half_I_pow]
    -- `(2K_1)^n = 2^n K_1^n`
    _ = (Complex.I ^ (2 * k) * ((2 : ℂ) ^ (2 * k))⁻¹)
          • (((-1 : ℂ) ^ k * ((2 : ℂ) ^ (2 * k) * K1 ^ (2 * k))) • hatY M μ) := by
        rw [mul_pow]
    -- ℂ の分配律・交換律
    _ = (Complex.I ^ (2 * k) * (((2 : ℂ) ^ (2 * k))⁻¹ * (2 : ℂ) ^ (2 * k))
          * (-1 : ℂ) ^ k * K1 ^ (2 * k)) • hatY M μ := by
        rw [scalar_multiple_is_associative_tensorPow]
        congr 1
        ring
    -- `2^{-n} 2^n = 1`
    _ = (Complex.I ^ (2 * k) * (-1 : ℂ) ^ k * K1 ^ (2 * k)) • hatY M μ := by
        rw [two_pow_inv_mul, mul_one]
    -- 補題 2
    _ = ((-1 : ℂ) ^ k * (-1 : ℂ) ^ k * K1 ^ (2 * k)) • hatY M μ := by
        rw [I_pow_even]
    -- `n/2 + n/2 = n`
    _ = ((-1 : ℂ) ^ (2 * k) * K1 ^ (2 * k)) • hatY M μ := by
        rw [← pow_add, ← two_mul]
    -- `n` 偶数なら `(-1)^n = 1`
    _ = (K1 ^ (2 * k)) • hatY M μ := by
        rw [pow_mul, neg_one_sq, one_pow, one_mul]

/-- **ノート (h1.y) 奇数側**: `n = 2k+1` のとき `-i K_1^{2k+1} e^{i2πμ/M} hat(Z)_μ^{(±)}`。 -/
theorem conversion_H1_hatY_odd (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (K1 : ℂ) (μ : ℤ) (k : ℕ) :
    adPow (((1 / 2 : ℂ) * Complex.I * K1) • H1 M η) (2 * k + 1) (hatY M μ)
      = (-Complex.I * K1 ^ (2 * k + 1) * expPhase M (-μ)) • hatZ M η μ := by
  calc adPow (((1 / 2 : ℂ) * Complex.I * K1) • H1 M η) (2 * k + 1) (hatY M μ)
      = adPow (((1 / 2 : ℂ) * Complex.I) • (K1 • H1 M η)) (2 * k + 1) (hatY M μ) := by
        rw [scalar_multiple_is_associative_tensorPow]
    -- 補題 1
    _ = ((1 / 2 : ℂ) * Complex.I) ^ (2 * k + 1)
          • adPow (K1 • H1 M η) (2 * k + 1) (hatY M μ) :=
        adPow_smul_left _ _ _ _
    -- `nesting_of_commutator_of_H_and_Z` (h1.y)
    _ = ((1 / 2 : ℂ) * Complex.I) ^ (2 * k + 1)
          • (((-1 : ℂ) ^ (k + 1) * (2 * K1) ^ (2 * k + 1) * expPhase M (-μ))
            • hatZ M η μ) := by
        rw [nesting_H1_hatY_odd hM hη K1 μ k]
    -- `(i/2)^n = i^n 2^{-n}`
    _ = (Complex.I ^ (2 * k + 1) * ((2 : ℂ) ^ (2 * k + 1))⁻¹)
          • (((-1 : ℂ) ^ (k + 1) * (2 * K1) ^ (2 * k + 1) * expPhase M (-μ))
            • hatZ M η μ) := by
        rw [half_I_pow]
    -- `(2K_1)^n = 2^n K_1^n`
    _ = (Complex.I ^ (2 * k + 1) * ((2 : ℂ) ^ (2 * k + 1))⁻¹)
          • (((-1 : ℂ) ^ (k + 1) * ((2 : ℂ) ^ (2 * k + 1) * K1 ^ (2 * k + 1))
              * expPhase M (-μ)) • hatZ M η μ) := by
        rw [mul_pow]
    -- ℂ の分配律・交換律
    _ = (Complex.I ^ (2 * k + 1) * (((2 : ℂ) ^ (2 * k + 1))⁻¹ * (2 : ℂ) ^ (2 * k + 1))
          * (-1 : ℂ) ^ (k + 1) * K1 ^ (2 * k + 1) * expPhase M (-μ)) • hatZ M η μ := by
        rw [scalar_multiple_is_associative_tensorPow]
        congr 1
        ring
    -- `2^{-n} 2^n = 1`
    _ = (Complex.I ^ (2 * k + 1) * (-1 : ℂ) ^ (k + 1) * K1 ^ (2 * k + 1) * expPhase M (-μ))
          • hatZ M η μ := by
        rw [two_pow_inv_mul, mul_one]
    -- 補題 2
    _ = (Complex.I * (-1 : ℂ) ^ k * (-1 : ℂ) ^ (k + 1) * K1 ^ (2 * k + 1)
          * expPhase M (-μ)) • hatZ M η μ := by
        rw [I_pow_odd]
    -- `(n-1)/2 + (n+1)/2 = n`
    _ = (Complex.I * (-1 : ℂ) ^ (2 * k + 1) * K1 ^ (2 * k + 1) * expPhase M (-μ))
          • hatZ M η μ := by
        rw [mul_assoc Complex.I, ← pow_add, show k + (k + 1) = 2 * k + 1 by ring]
    -- `n` 奇数なら `(-1)^n = -1`
    _ = (-Complex.I * K1 ^ (2 * k + 1) * expPhase M (-μ)) • hatZ M η μ := by
        rw [pow_succ, pow_mul, neg_one_sq, one_pow, one_mul, mul_neg_one]

/-! ## ノート (h2.z−)・(h2.y): `α = i`、`X = K_2^* H_2`（`2` の冪は現れない） -/

/-- **ノート (h2.z−) 偶数側**: `n = 2k` のとき `(2K_2^*)^{2k} hat(Z)_μ^{(-)}`。 -/
theorem conversion_H2_hatZMinus_even (hM : M ≠ 0) (K2star : ℂ) (μ : ℤ) (k : ℕ) :
    adPow ((Complex.I * K2star) • H2 M) (2 * k) (hatZ M 1 μ)
      = ((2 * K2star) ^ (2 * k)) • hatZ M 1 μ := by
  calc adPow ((Complex.I * K2star) • H2 M) (2 * k) (hatZ M 1 μ)
      = adPow (Complex.I • (K2star • H2 M)) (2 * k) (hatZ M 1 μ) := by rw [scalar_multiple_is_associative_tensorPow]
    -- 補題 1
    _ = Complex.I ^ (2 * k) • adPow (K2star • H2 M) (2 * k) (hatZ M 1 μ) :=
        adPow_smul_left _ _ _ _
    -- `nesting_of_commutator_of_H_and_Z` (h2.z−)
    _ = Complex.I ^ (2 * k) • (((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k)) • hatZ M 1 μ) := by
        rw [nesting_H2_hatZMinus_even hM K2star μ k]
    -- 補題 2
    _ = ((-1 : ℂ) ^ k * ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k))) • hatZ M 1 μ := by
        rw [I_pow_even, scalar_multiple_is_associative_tensorPow]
    -- `n/2 + n/2 = n`
    _ = ((-1 : ℂ) ^ (2 * k) * (2 * K2star) ^ (2 * k)) • hatZ M 1 μ := by
        rw [← mul_assoc, ← pow_add, ← two_mul]
    -- `n` 偶数なら `(-1)^n = 1`
    _ = ((2 * K2star) ^ (2 * k)) • hatZ M 1 μ := by
        rw [pow_mul, neg_one_sq, one_pow, one_mul]

/-- **ノート (h2.z−) 奇数側**: `n = 2k+1` のとき `-i (2K_2^*)^{2k+1} hat(Y)_μ`。 -/
theorem conversion_H2_hatZMinus_odd (hM : M ≠ 0) (K2star : ℂ) (μ : ℤ) (k : ℕ) :
    adPow ((Complex.I * K2star) • H2 M) (2 * k + 1) (hatZ M 1 μ)
      = (-Complex.I * (2 * K2star) ^ (2 * k + 1)) • hatY M μ := by
  calc adPow ((Complex.I * K2star) • H2 M) (2 * k + 1) (hatZ M 1 μ)
      = adPow (Complex.I • (K2star • H2 M)) (2 * k + 1) (hatZ M 1 μ) := by rw [scalar_multiple_is_associative_tensorPow]
    -- 補題 1
    _ = Complex.I ^ (2 * k + 1) • adPow (K2star • H2 M) (2 * k + 1) (hatZ M 1 μ) :=
        adPow_smul_left _ _ _ _
    -- `nesting_of_commutator_of_H_and_Z` (h2.z−)
    _ = Complex.I ^ (2 * k + 1)
          • (((-1 : ℂ) ^ (k + 1) * (2 * K2star) ^ (2 * k + 1)) • hatY M μ) := by
        rw [nesting_H2_hatZMinus_odd hM K2star μ k]
    -- 補題 2
    _ = (Complex.I * (-1 : ℂ) ^ k * ((-1 : ℂ) ^ (k + 1) * (2 * K2star) ^ (2 * k + 1)))
          • hatY M μ := by
        rw [I_pow_odd, scalar_multiple_is_associative_tensorPow]
    -- `(n-1)/2 + (n+1)/2 = n`
    _ = (Complex.I * (-1 : ℂ) ^ (2 * k + 1) * (2 * K2star) ^ (2 * k + 1)) • hatY M μ := by
        rw [← mul_assoc, mul_assoc Complex.I, ← pow_add, show k + (k + 1) = 2 * k + 1 by ring]
    -- `n` 奇数なら `(-1)^n = -1`
    _ = (-Complex.I * (2 * K2star) ^ (2 * k + 1)) • hatY M μ := by
        rw [pow_succ, pow_mul, neg_one_sq, one_pow, one_mul, mul_neg_one]

/-- **ノート (h2.y) 偶数側**: `n = 2k` のとき `(2K_2^*)^{2k} hat(Y)_μ`。 -/
theorem conversion_H2_hatY_even (hM : M ≠ 0) (K2star : ℂ) (μ : ℤ) (k : ℕ) :
    adPow ((Complex.I * K2star) • H2 M) (2 * k) (hatY M μ)
      = ((2 * K2star) ^ (2 * k)) • hatY M μ := by
  calc adPow ((Complex.I * K2star) • H2 M) (2 * k) (hatY M μ)
      = adPow (Complex.I • (K2star • H2 M)) (2 * k) (hatY M μ) := by rw [scalar_multiple_is_associative_tensorPow]
    -- 補題 1
    _ = Complex.I ^ (2 * k) • adPow (K2star • H2 M) (2 * k) (hatY M μ) :=
        adPow_smul_left _ _ _ _
    -- `nesting_of_commutator_of_H_and_Z` (h2.y)
    _ = Complex.I ^ (2 * k) • (((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k)) • hatY M μ) := by
        rw [nesting_H2_hatY_even hM K2star μ k]
    -- 補題 2
    _ = ((-1 : ℂ) ^ k * ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k))) • hatY M μ := by
        rw [I_pow_even, scalar_multiple_is_associative_tensorPow]
    -- `n/2 + n/2 = n`
    _ = ((-1 : ℂ) ^ (2 * k) * (2 * K2star) ^ (2 * k)) • hatY M μ := by
        rw [← mul_assoc, ← pow_add, ← two_mul]
    -- `n` 偶数なら `(-1)^n = 1`
    _ = ((2 * K2star) ^ (2 * k)) • hatY M μ := by
        rw [pow_mul, neg_one_sq, one_pow, one_mul]

/-- **ノート (h2.y) 奇数側**: `n = 2k+1` のとき `i (2K_2^*)^{2k+1} hat(Z)_μ^{(-)}`。 -/
theorem conversion_H2_hatY_odd (hM : M ≠ 0) (K2star : ℂ) (μ : ℤ) (k : ℕ) :
    adPow ((Complex.I * K2star) • H2 M) (2 * k + 1) (hatY M μ)
      = (Complex.I * (2 * K2star) ^ (2 * k + 1)) • hatZ M 1 μ := by
  calc adPow ((Complex.I * K2star) • H2 M) (2 * k + 1) (hatY M μ)
      = adPow (Complex.I • (K2star • H2 M)) (2 * k + 1) (hatY M μ) := by rw [scalar_multiple_is_associative_tensorPow]
    -- 補題 1
    _ = Complex.I ^ (2 * k + 1) • adPow (K2star • H2 M) (2 * k + 1) (hatY M μ) :=
        adPow_smul_left _ _ _ _
    -- `nesting_of_commutator_of_H_and_Z` (h2.y)
    _ = Complex.I ^ (2 * k + 1)
          • (((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k + 1)) • hatZ M 1 μ) := by
        rw [nesting_H2_hatY_odd hM K2star μ k]
    -- 補題 2
    _ = (Complex.I * (-1 : ℂ) ^ k * ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k + 1)))
          • hatZ M 1 μ := by
        rw [I_pow_odd, scalar_multiple_is_associative_tensorPow]
    -- `(n-1)/2 + (n-1)/2 = n-1`
    _ = (Complex.I * (-1 : ℂ) ^ (2 * k) * (2 * K2star) ^ (2 * k + 1)) • hatZ M 1 μ := by
        rw [← mul_assoc, mul_assoc Complex.I, ← pow_add, ← two_mul]
    -- `n` 奇数なら `(-1)^{n-1} = 1`
    _ = (Complex.I * (2 * K2star) ^ (2 * k + 1)) • hatZ M 1 μ := by
        rw [pow_mul, neg_one_sq, one_pow, mul_one]

end Ising2D
