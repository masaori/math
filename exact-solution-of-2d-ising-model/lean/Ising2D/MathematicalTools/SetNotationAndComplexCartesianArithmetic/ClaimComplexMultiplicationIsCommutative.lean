/-
# ℂ の積の可換律（**具体版**）

正本: `structured-latex/content/000_calculation_formulae_20_29.ts`
（`calculation_formulae_claim_complex_multiplication_is_commutative`、ラベル **`complex_multiplication_is_commutative`**）

## 人手証明との対応

| 人手 | Lean |
| --- | --- |
| 準備: `z = (a, b)`・`w = (c, d)`（`a, b, c, d ∈ ℝ`） | `obtain ⟨a, b⟩ := z`・`obtain ⟨c, d⟩ := w` |
| 1 行目: `w·z = (c, d)·(a, b)` | `calc` の左辺（構成子で書いた `w`・`z`） |
| 2 行目: 複素数の積の定義（`definition_of_cc`） | 1 段目（`complex_mk_mul_mk`） |
| 3 行目: ℝ の積の可換律 `xy = yx`（`x → c, y → a` と `x → d, y → b`）を 2 箇所へ | 2 段目（`mul_comm c a`・`mul_comm d b`） |
| 4 行目: ℝ の積の可換律（`x → c, y → b` と `x → d, y → a`）を 2 箇所へ | 3 段目（`mul_comm c b`・`mul_comm d a`） |
| 5 行目: ℝ の和の可換律 `x + y = y + x`（`x → bc, y → ad`） | 4 段目（`add_comm (b * c) (a * d)`） |
| 6 行目: 複素数の積の定義を右辺から左辺へ | 5 段目（`complex_mk_mul_mk` を逆向きに） |
| 7 行目: `(a, b)·(c, d) = z·w` | `calc` の右辺（構成子で書いた `z`・`w`） |

- mathlib の ℂ の `mul_comm` は使わない（人手の成分の鎖をそのまま書くため）。ℝ の積と和の可換律は本文が
  `set_and_algebra_notation` の ℝ の演算律として引くもので、ℝ の `mul_comm`・`add_comm` で当てる。

必要十分版は `Ising2D/NecSuf/CartesianPairMulComm.lean`、具体版をその系として導くのは
`ClaimComplexMultiplicationIsCommutativeFromNecSuf.lean`。
-/
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.DefinitionComplexNumbers

namespace Ising2D

/-- **人手 `complex_multiplication_is_commutative`**: `z, w ∈ ℂ` について `w·z = z·w`（人手の 7 行の鎖と 1 対 1 の `calc`）。 -/
theorem complex_multiplication_is_commutative (z w : ℂ) : w * z = z * w := by
  obtain ⟨a, b⟩ := z
  obtain ⟨c, d⟩ := w
  exact
    calc (⟨c, d⟩ : ℂ) * ⟨a, b⟩
        = ⟨c * a - d * b, c * b + d * a⟩ := complex_mk_mul_mk c d a b     -- 2 行目: 複素数の積の定義
      _ = ⟨a * c - b * d, c * b + d * a⟩ := by
          rw [mul_comm c a, mul_comm d b]                                 -- 3 行目: ℝ の積の可換律を 2 箇所へ
      _ = ⟨a * c - b * d, b * c + a * d⟩ := by
          rw [mul_comm c b, mul_comm d a]                                 -- 4 行目: ℝ の積の可換律を 2 箇所へ
      _ = ⟨a * c - b * d, a * d + b * c⟩ := by
          rw [add_comm (b * c) (a * d)]                                   -- 5 行目: ℝ の和の可換律
      _ = (⟨a, b⟩ : ℂ) * ⟨c, d⟩ := (complex_mk_mul_mk a b c d).symm       -- 6 行目: 複素数の積の定義を右辺から左辺へ

end Ising2D
