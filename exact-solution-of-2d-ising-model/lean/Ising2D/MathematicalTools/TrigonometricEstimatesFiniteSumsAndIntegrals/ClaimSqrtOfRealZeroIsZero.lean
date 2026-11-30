/-
# 0 の平方根は 0（**具体版**）

正本: `structured-latex/content/000_calculation_formulae_20_29.ts`
（`calculation_formulae_claim_sqrt_of_real_zero_is_zero`、ラベル **`sqrt_of_real_zero_is_zero`**）

## 人手証明との対応

| 人手 | Lean |
| --- | --- |
| `0^2 = 0·0`（`square_of_real_number_is_product`（`r → 0`）） | `h0` の `calc` の 1 段目 |
| `0·0 = 0`（`real_zero_times_is_zero`（`x → 0`）） | `h0` の `calc` の 2 段目 |
| `definition_of_sqrt_r_positive`（`x → 0`）により `√0` は `y ≥ 0 ∧ y^2 = 0` を満たし（`real_sqrt_nonneg_and_sq`）、`y → 0` も `0 ≥ 0` と `0^2 = 0` を満たす。そのような `y` はただ一つ（`sqrt_nonnegative_existence_uniqueness`） | `hs` と、`pow_left_inj₀` に `hs` の二つの成分と `0 ≥ 0` と `h0` を渡す段 |

- 人手の `√·^{(ℝ_{≥0})}`（`definition_of_sqrt_r_positive`）は Lean の `Real.sqrt` である。
  定義の条件 `y ≥ 0 ∧ y^2 = x` を `√x` が満たすことは `real_sqrt_nonneg_and_sq`（`DefinitionSqrtOfNonnegativeReal.lean`）で読む。
  条件を満たす `y` がただ一つであること（`sqrt_nonnegative_existence_uniqueness`）は具体版の宣言が無いので、非負の数の二乗が等しければ数も等しいことを述べる mathlib の `pow_left_inj₀` で読む。mathlib の `Real.sqrt_zero` は使わない。
- 人手の二乗は `def_power_of_real_number` の冪で、Lean の `^ 2`（`Monoid.npow`）である。

必要十分版は置かない。主張は `ℝ_{≥0}` の上の特定の写像 `√·`（`definition_of_sqrt_r_positive`）の具体値についての主張であり、
抽象度を上げる対象の構造を持たない（`ClaimSqrtOfRealOneIsOne.lean` と同じ扱い）。`r^2 = r r` の必要十分版は
`Ising2D/NecSuf/SquareIsProduct.lean` にある。
-/
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Ising2D.MathematicalTools.TrigonometricEstimatesFiniteSumsAndIntegrals.DefinitionSqrtOfNonnegativeReal
import Ising2D.MathematicalTools.TrigonometricEstimatesFiniteSumsAndIntegrals.ClaimSquareOfRealNumberIsProduct
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealZeroTimesIsZero

namespace Ising2D

/-- **人手 `sqrt_of_real_zero_is_zero`**: `√0 = 0`。 -/
theorem sqrt_of_real_zero_is_zero : Real.sqrt 0 = 0 := by
  have h0 : (0 : ℝ) ^ 2 = 0 :=
    calc (0 : ℝ) ^ 2
        = 0 * 0 := square_of_real_number_is_product 0                        -- `square_of_real_number_is_product`（`r → 0`）
      _ = 0 := real_zero_times_is_zero 0                                       -- `real_zero_times_is_zero`（`x → 0`）
  have hs := real_sqrt_nonneg_and_sq 0 le_rfl                                   -- `definition_of_sqrt_r_positive`（`x → 0`）: `√0 ≥ 0` と `(√0)^2 = 0`
  exact (pow_left_inj₀ hs.1 le_rfl two_ne_zero).mp (hs.2.trans h0.symm)          -- `y → 0` も `0 ≥ 0` と `0^2 = 0` を満たし、そのような `y` はただ一つ（`sqrt_nonnegative_existence_uniqueness`）

end Ising2D
