/-
# 複素数に 0 を左から掛けると 0 になる（**具体版**）

正本: `structured-latex/content/000_calculation_formulae_20_29.ts`
（`calculation_formulae_claim_complex_zero_times_is_zero`、ラベル **`complex_zero_times_is_zero`**）

## 人手証明との対応

| 人手 | Lean |
| --- | --- |
| 準備: `z = (a, b)`（`a, b ∈ ℝ`） | `a := z.re`・`b := z.im`（`z = ⟨z.re, z.im⟩` は構造体の等式） |
| 1 行目: `0_ℂ = ι_{ℝ→ℂ}(0) = (0, 0)`（`inclusion_rr_to_cc`） | `calc` の 1 段目（`complex_zero_eq_ofReal_zero`・`complex_ofReal_eq_mk`） |
| 2 行目: 複素数の積の定義（`definition_of_cc`） | 2 段目（`complex_mk_mul_mk`） |
| 3 行目: `real_zero_times_is_zero` を 4 箇所へ | 3 段目（`real_zero_times_is_zero` の `x → a`・`x → b` を書き換えで全ての出現へ） |
| 4 行目: `real_minus_zero_is_self`（`a → 0`） | 4 段目 |
| 5 行目: `0` は ℝ の加法の単位元 `x + 0 = x`（`x → 0`、`set_and_algebra_notation`） | 5 段目（`add_zero`） |
| 6 行目: `inclusion_rr_to_cc` を右辺から左辺へ | 6 段目（1 段目と同じ 2 本を逆向きに） |

- mathlib の `zero_mul`・`MulZeroClass` は使わない（人手の成分の鎖をそのまま書くため）。

必要十分版は `Ising2D/NecSuf/CartesianPairZeroMul.lean`、具体版をその系として導くのは
`ClaimComplexZeroTimesIsZeroFromNecSuf.lean`。
-/
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.DefinitionComplexNumbers
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealZeroTimesIsZero
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealMinusZeroIsSelf

namespace Ising2D

/-- **人手 `complex_zero_times_is_zero`**: `z ∈ ℂ` について `0_ℂ·z = 0_ℂ`（人手の 6 行の鎖と 1 対 1 の `calc`）。 -/
theorem complex_zero_times_is_zero (z : ℂ) : 0 * z = 0 :=
  calc 0 * z
      = (⟨0, 0⟩ : ℂ) * ⟨z.re, z.im⟩ := by
        rw [complex_zero_eq_ofReal_zero, complex_ofReal_eq_mk]                -- 1 行目: `0_ℂ = ι(0) = (0, 0)`
    _ = ⟨0 * z.re - 0 * z.im, 0 * z.im + 0 * z.re⟩ :=
        complex_mk_mul_mk 0 0 z.re z.im                                       -- 2 行目: 複素数の積の定義
    _ = ⟨0 - 0, 0 + 0⟩ := by
        rw [real_zero_times_is_zero z.re, real_zero_times_is_zero z.im]       -- 3 行目: `0·x = 0` を 4 箇所へ
    _ = ⟨0, 0 + 0⟩ := by rw [real_minus_zero_is_self 0]                       -- 4 行目: `a − 0 = a`（`a → 0`）
    _ = ⟨0, 0⟩ := by rw [add_zero (0 : ℝ)]                                    -- 5 行目: `x + 0 = x`（`x → 0`）
    _ = 0 := by
        rw [complex_zero_eq_ofReal_zero, complex_ofReal_eq_mk]                -- 6 行目: `inclusion_rr_to_cc`

end Ising2D
