/-
# `1_ℂ` は ℂ の積の単位元（**具体版**）

正本: `structured-latex/content/000_calculation_formulae_20_29.ts`
（`calculation_formulae_claim_complex_one_is_multiplicative_identity`、ラベル **`complex_one_is_multiplicative_identity`**）

## 人手証明との対応

| 人手 | Lean |
| --- | --- |
| 主張 `z·1_ℂ = z` かつ `1_ℂ·z = z` | `complex_one_is_multiplicative_identity`（二つの式の組） |
| 準備: `z = (a, b)`（`a, b ∈ ℝ`） | `obtain ⟨a, b⟩ := z` |
| 一つ目の鎖の 1 行目: `z·1_ℂ = (a, b)·1_ℂ` | `complex_one_is_multiplicative_identity_right` の `calc` の左辺 |
| 2 行目: `1_ℂ = (1, 0)`（`inclusion_rr_to_cc`） | 1 段目（`complex_one_eq_ofReal_one`・`complex_ofReal_eq_mk`） |
| 3 行目: 複素数の積の定義（`definition_of_cc`） | 2 段目（`complex_mk_mul_mk`） |
| 4 行目: `1` は ℝ の乗法の単位元 `x·1 = x`（`x → a, x → b`）を 2 箇所へ | 3 段目（ℝ の `mul_one`） |
| 5 行目: `real_times_zero_is_zero`（`x → b, x → a`）を 2 箇所へ | 4 段目 |
| 6 行目: `real_minus_zero_is_self`（`a → a`） | 5 段目 |
| 7 行目: `0` は ℝ の加法の単位元 `0 + x = x`（`x → b`） | 6 段目（ℝ の `zero_add`） |
| 8 行目: `(a, b) = z` | `calc` の右辺 |
| 二つ目の鎖の 1 行目: `complex_multiplication_is_commutative`（`w → 1_ℂ, z → z`） | `complex_one_is_multiplicative_identity_left` の 1 段目 |
| 2 行目: 上の鎖 | 2 段目（`complex_one_is_multiplicative_identity_right`） |

- mathlib の ℂ の `mul_one`・`one_mul` は使わない（人手の成分の鎖をそのまま書くため）。

必要十分版は `Ising2D/NecSuf/CartesianPairMulOne.lean`、具体版をその系として導くのは
`ClaimComplexOneIsMultiplicativeIdentityFromNecSuf.lean`。
-/
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.DefinitionComplexNumbers
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealTimesZeroIsZero
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealMinusZeroIsSelf
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimComplexMultiplicationIsCommutative

namespace Ising2D

/-- **人手 `complex_one_is_multiplicative_identity`** の一つ目の式: `z ∈ ℂ` について `z·1_ℂ = z`
（人手の一つ目の 8 行の鎖と 1 対 1 の `calc`）。 -/
theorem complex_one_is_multiplicative_identity_right (z : ℂ) : z * 1 = z := by
  obtain ⟨a, b⟩ := z
  exact
    calc (⟨a, b⟩ : ℂ) * 1
        = (⟨a, b⟩ : ℂ) * ⟨1, 0⟩ := by
          rw [complex_one_eq_ofReal_one, complex_ofReal_eq_mk]            -- 2 行目: `1_ℂ = (1, 0)`
      _ = ⟨a * 1 - b * 0, a * 0 + b * 1⟩ := complex_mk_mul_mk a b 1 0     -- 3 行目: 複素数の積の定義
      _ = ⟨a - b * 0, a * 0 + b⟩ := by rw [mul_one a, mul_one b]           -- 4 行目: `x·1 = x` を 2 箇所へ
      _ = ⟨a - 0, 0 + b⟩ := by
          rw [real_times_zero_is_zero b, real_times_zero_is_zero a]       -- 5 行目: `x·0 = 0` を 2 箇所へ
      _ = ⟨a, 0 + b⟩ := by rw [real_minus_zero_is_self a]                  -- 6 行目: `a − 0 = a`
      _ = ⟨a, b⟩ := by rw [zero_add b]                                     -- 7 行目: `0 + x = x`（`x → b`）

/-- **人手 `complex_one_is_multiplicative_identity`** の二つ目の式: `z ∈ ℂ` について `1_ℂ·z = z`
（人手の二つ目の 2 行の鎖と 1 対 1 の `calc`）。 -/
theorem complex_one_is_multiplicative_identity_left (z : ℂ) : 1 * z = z :=
  calc 1 * z
      = z * 1 := complex_multiplication_is_commutative z 1                 -- 1 行目: 積の可換律（`w → 1_ℂ, z → z`）
    _ = z := complex_one_is_multiplicative_identity_right z                -- 2 行目: 上の鎖

/-- **人手 `complex_one_is_multiplicative_identity`**: `z ∈ ℂ` について `z·1_ℂ = z` かつ `1_ℂ·z = z`。 -/
theorem complex_one_is_multiplicative_identity (z : ℂ) : z * 1 = z ∧ 1 * z = z :=
  ⟨complex_one_is_multiplicative_identity_right z, complex_one_is_multiplicative_identity_left z⟩

end Ising2D
