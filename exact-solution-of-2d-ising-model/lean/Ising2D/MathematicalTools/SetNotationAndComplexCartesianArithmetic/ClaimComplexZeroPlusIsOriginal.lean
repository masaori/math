/-
# 複素数に 0 を左から足しても変わらない（**具体版**）

正本: `structured-latex/content/000_calculation_formulae_20_29.ts`
（`calculation_formulae_claim_complex_zero_plus_is_original`、ラベル **`complex_zero_plus_is_original`**）

## 人手証明との対応

| 人手 | Lean |
| --- | --- |
| 準備: `z = (a, b)`（`a, b ∈ ℝ`） | `a := z.re`・`b := z.im`（`z = ⟨z.re, z.im⟩` は構造体の等式） |
| 1 行目: `0_ℂ = ι_{ℝ→ℂ}(0) = (0, 0)`（`inclusion_rr_to_cc`） | `calc` の 1 段目（`complex_zero_eq_ofReal_zero`・`complex_ofReal_eq_mk`） |
| 2 行目: 複素数の和の定義（`definition_of_cc`） | 2 段目（`complex_mk_add_mk`） |
| 3 行目: `0` は ℝ の加法の単位元 `0 + x = x`（`x → a`、`x → b`、`set_and_algebra_notation`）を 2 箇所へ | 3 段目（`zero_add` の `x → a`・`x → b`） |
| 4 行目: `z = (a, b)` | 4 段目（構造体の等式） |

- mathlib の `zero_add` を ℂ には使わない（人手の成分の鎖をそのまま書くため）。ℝ の `0 + x = x` は本文が
  `set_and_algebra_notation` の加法の単位元として引くもので、ℝ の `zero_add` で当てる。

必要十分版は `Ising2D/NecSuf/CartesianPairZeroAdd.lean`、具体版をその系として導くのは
`ClaimComplexZeroPlusIsOriginalFromNecSuf.lean`。
-/
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.DefinitionComplexNumbers

namespace Ising2D

/-- **人手 `complex_zero_plus_is_original`**: `z ∈ ℂ` について `0_ℂ + z = z`（人手の 4 行の鎖と 1 対 1 の `calc`）。 -/
theorem complex_zero_plus_is_original (z : ℂ) : 0 + z = z :=
  calc 0 + z
      = (⟨0, 0⟩ : ℂ) + ⟨z.re, z.im⟩ := by
        rw [complex_zero_eq_ofReal_zero, complex_ofReal_eq_mk]                -- 1 行目: `0_ℂ = ι(0) = (0, 0)`
    _ = ⟨0 + z.re, 0 + z.im⟩ := complex_mk_add_mk 0 0 z.re z.im               -- 2 行目: 複素数の和の定義
    _ = ⟨z.re, z.im⟩ := by rw [zero_add z.re, zero_add z.im]                  -- 3 行目: `0 + x = x`（`x → a, b`）を 2 箇所へ
    _ = z := rfl                                                               -- 4 行目: `z = (a, b)`

end Ising2D
