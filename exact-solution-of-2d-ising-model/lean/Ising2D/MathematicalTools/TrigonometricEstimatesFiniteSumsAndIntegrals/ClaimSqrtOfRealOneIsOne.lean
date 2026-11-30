/-
# 1 の平方根は 1（**具体版**）

正本: `structured-latex/content/000_calculation_formulae_20_29.ts`
（`calculation_formulae_claim_sqrt_of_real_one_is_one`、ラベル **`sqrt_of_real_one_is_one`**）

## 人手証明との対応

| 人手 | Lean |
| --- | --- |
| `1^2 = 1` の 1 行（`power_of_real_one_is_one`（`m → 2`）） | `h1` |
| `definition_of_sqrt_r_positive`（`x → 1`）により `√1` は `y ≥ 0 ∧ y^2 = 1` を満たし（`real_sqrt_nonneg_and_sq`）、`y → 1` も `1 ≥ 0` と `1^2 = 1` を満たす。そのような `y` はただ一つ（`sqrt_nonnegative_existence_uniqueness`） | `hs` と、`pow_left_inj₀` に `hs` の二つの成分と `1 ≥ 0` と `h1` を渡す段 |

- 人手の `√·^{(ℝ_{≥0})}`（`definition_of_sqrt_r_positive`）は Lean の `Real.sqrt` である。
  定義の条件 `y ≥ 0 ∧ y^2 = x` を `√x` が満たすことは `real_sqrt_nonneg_and_sq`（`DefinitionSqrtOfNonnegativeReal.lean`）で読む。
  条件を満たす `y` がただ一つであること（`sqrt_nonnegative_existence_uniqueness`）は具体版の宣言が無いので、非負の数の二乗が等しければ数も等しいことを述べる mathlib の `pow_left_inj₀` で読む。mathlib の `Real.sqrt_one` は使わない。
- 人手の二乗は `def_power_of_real_number` の冪で、Lean の `^ 2`（`Monoid.npow`）である。

必要十分版は置かない。主張は `ℝ_{≥0}` の上の特定の写像 `√·`（`definition_of_sqrt_r_positive`）の具体値についての主張であり、
抽象度を上げる対象の構造を持たない（`ClaimVPlusRealEntries.lean` と同じ扱い）。使うのは `√1` が定義の条件
`y ≥ 0 ∧ y^2 = 1` を満たすことと、その条件を満たす `y` の一意性で、`sqrt_nonnegative_existence_uniqueness` の存在の構成
（上限性質）の中身には立ち入らない。`1^2 = 1` の必要十分版は `Ising2D/NecSuf/PowerOfOneIsOne.lean` にある。
-/
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Ising2D.MathematicalTools.TrigonometricEstimatesFiniteSumsAndIntegrals.DefinitionSqrtOfNonnegativeReal
import Ising2D.MathematicalTools.TrigonometricEstimatesFiniteSumsAndIntegrals.ClaimPowerOfRealOneIsOne

namespace Ising2D

/-- **人手 `sqrt_of_real_one_is_one`**: `√1 = 1`。 -/
theorem sqrt_of_real_one_is_one : Real.sqrt 1 = 1 := by
  have h1 : (1 : ℝ) ^ 2 = 1 := power_of_real_one_is_one 2                    -- `power_of_real_one_is_one`（`m → 2`）
  have hs := real_sqrt_nonneg_and_sq 1 zero_le_one                                   -- `definition_of_sqrt_r_positive`（`x → 1`）: `√1 ≥ 0` と `(√1)^2 = 1`
  exact (pow_left_inj₀ hs.1 zero_le_one two_ne_zero).mp (hs.2.trans h1.symm)          -- `y → 1` も `1 ≥ 0` と `1^2 = 1` を満たし、そのような `y` はただ一つ（`sqrt_nonnegative_existence_uniqueness`）

end Ising2D
