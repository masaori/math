/-
# ℂ の積の結合律（**具体版**）

正本: `structured-latex/content/000_calculation_formulae_20_29.ts`
（`calculation_formulae_claim_complex_multiplication_is_associative`、ラベル **`complex_multiplication_is_associative`**）

## 人手証明との対応

| 人手 | Lean |
| --- | --- |
| 準備: `z = (a, b)`・`w = (c, d)`・`u = (e, f)`（`a, …, f ∈ ℝ`） | `obtain ⟨a, b⟩ := z` ほか |
| 1 行目: `(z·w)·u = ((a, b)·(c, d))·(e, f)` | `calc` の左辺（構成子で書いた `z`・`w`・`u`） |
| 2 行目: 複素数の積の定義（`definition_of_cc`） | 1 段目（内側の積に `complex_mk_mul_mk`） |
| 3 行目: 複素数の積の定義 | 2 段目（`complex_mk_mul_mk`） |
| 4 行目: 差の定義 `y − t = y + (−t)`（`def_real_difference`）を 3 箇所へ | 3 段目（`real_sub_eq_add_neg`） |
| 5 行目: ℝ の分配律 `(x + y)t = xt + yt` を 4 箇所へ | 4 段目（ℝ の `add_mul`） |
| 6 行目: `real_negation_times_is_negation_of_product`（`x → bd, t → e` と `x → bd, t → f`） | 5 段目 |
| 7 行目: `real_negation_of_sum_is_sum_of_negations`（`x → (ad)f, y → (bc)f`） | 6 段目 |
| 8 行目: ℝ の積の結合律 `(xy)t = x(yt)` を 8 箇所へ | 7 段目（ℝ の `mul_assoc`） |
| 9 行目: ℝ の加法の結合律を 2 箇所へ | 8 段目（ℝ の `add_assoc`） |
| 10 行目: ℝ の加法の可換律を 2 箇所へ | 9 段目（ℝ の `add_comm`） |
| 11 行目: ℝ の加法の結合律を 2 箇所へ | 10 段目（ℝ の `add_assoc`） |
| 12 行目: ℝ の加法の結合律を 2 箇所へ右辺から左辺へ | 11 段目（ℝ の `add_assoc` を逆向きに） |
| 13 行目: `real_negation_of_sum_is_sum_of_negations`（`x → b(cf), y → b(de)`）を右辺から左辺へ | 12 段目 |
| 14 行目: `real_times_negation_is_negation_of_product`（`x → a, t → df` と `x → b, t → df`）を右辺から左辺へ | 13 段目 |
| 15 行目: ℝ の分配律 `x(y + t) = xy + xt` を 4 箇所へ右辺から左辺へ | 14 段目（ℝ の `mul_add` を逆向きに） |
| 16 行目: 差の定義を 3 箇所へ右辺から左辺へ | 15 段目（`real_sub_eq_add_neg` を逆向きに） |
| 17 行目: 複素数の積の定義を右辺から左辺へ | 16 段目 |
| 18 行目: 複素数の積の定義を右辺から左辺へ | 17 段目（内側の積に） |
| 19 行目: `(a, b)·((c, d)·(e, f)) = z·(w·u)` | `calc` の右辺 |

- mathlib の ℂ の `mul_assoc` は使わない（人手の成分の鎖をそのまま書くため）。ℝ の分配律・積と和の結合律・和の可換律は
  本文が `set_and_algebra_notation` の ℝ の演算律として引くもので、ℝ の `add_mul`・`mul_add`・`mul_assoc`・`add_assoc`・`add_comm` で当てる。

必要十分版は `Ising2D/NecSuf/CartesianPairMulAssoc.lean`、具体版をその系として導くのは
`ClaimComplexMultiplicationIsAssociativeFromNecSuf.lean`。
-/
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.DefinitionComplexNumbers
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.DefinitionRealDifference
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealNegationTimesIsNegationOfProduct
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealNegationOfSumIsSumOfNegations
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealTimesNegationIsNegationOfProduct

namespace Ising2D

/-- **人手 `complex_multiplication_is_associative`**: `z, w, u ∈ ℂ` について `(z·w)·u = z·(w·u)`
（人手の 19 行の鎖と 1 対 1 の `calc`）。 -/
theorem complex_multiplication_is_associative (z w u : ℂ) : (z * w) * u = z * (w * u) := by
  obtain ⟨a, b⟩ := z
  obtain ⟨c, d⟩ := w
  obtain ⟨e, f⟩ := u
  exact
    calc ((⟨a, b⟩ : ℂ) * ⟨c, d⟩) * ⟨e, f⟩
        = (⟨a * c - b * d, a * d + b * c⟩ : ℂ) * ⟨e, f⟩ := by
          rw [complex_mk_mul_mk a b c d]                                   -- 2 行目: 複素数の積の定義
      _ = ⟨(a * c - b * d) * e - (a * d + b * c) * f, (a * c - b * d) * f + (a * d + b * c) * e⟩ :=
          complex_mk_mul_mk _ _ e f                                       -- 3 行目: 複素数の積の定義
      _ = ⟨(a * c + -(b * d)) * e + -((a * d + b * c) * f), (a * c + -(b * d)) * f + (a * d + b * c) * e⟩ := by
          rw [real_sub_eq_add_neg (a * c) (b * d),
            real_sub_eq_add_neg ((a * c + -(b * d)) * e) ((a * d + b * c) * f)]  -- 4 行目: 差の定義を 3 箇所へ
      _ = ⟨((a * c) * e + (-(b * d)) * e) + -((a * d) * f + (b * c) * f),
            ((a * c) * f + (-(b * d)) * f) + ((a * d) * e + (b * c) * e)⟩ := by
          rw [add_mul (a * c) (-(b * d)) e, add_mul (a * d) (b * c) f,
            add_mul (a * c) (-(b * d)) f, add_mul (a * d) (b * c) e]      -- 5 行目: 分配律を 4 箇所へ
      _ = ⟨((a * c) * e + -((b * d) * e)) + -((a * d) * f + (b * c) * f),
            ((a * c) * f + -((b * d) * f)) + ((a * d) * e + (b * c) * e)⟩ := by
          rw [real_negation_times_is_negation_of_product (b * d) e,
            real_negation_times_is_negation_of_product (b * d) f]          -- 6 行目: `(−x)t = −(xt)` を 2 箇所へ
      _ = ⟨((a * c) * e + -((b * d) * e)) + (-((a * d) * f) + -((b * c) * f)),
            ((a * c) * f + -((b * d) * f)) + ((a * d) * e + (b * c) * e)⟩ := by
          rw [real_negation_of_sum_is_sum_of_negations ((a * d) * f) ((b * c) * f)]  -- 7 行目: `−(x + y) = (−x) + (−y)`
      _ = ⟨(a * (c * e) + -(b * (d * e))) + (-(a * (d * f)) + -(b * (c * f))),
            (a * (c * f) + -(b * (d * f))) + (a * (d * e) + b * (c * e))⟩ := by
          rw [mul_assoc a c e, mul_assoc b d e, mul_assoc a d f, mul_assoc b c f,
            mul_assoc a c f, mul_assoc b d f, mul_assoc a d e, mul_assoc b c e]  -- 8 行目: 積の結合律を 8 箇所へ
      _ = ⟨a * (c * e) + (-(b * (d * e)) + (-(a * (d * f)) + -(b * (c * f)))),
            a * (c * f) + (-(b * (d * f)) + (a * (d * e) + b * (c * e)))⟩ := by
          rw [add_assoc (a * (c * e)) (-(b * (d * e))) (-(a * (d * f)) + -(b * (c * f))),
            add_assoc (a * (c * f)) (-(b * (d * f))) (a * (d * e) + b * (c * e))]  -- 9 行目: 加法の結合律を 2 箇所へ
      _ = ⟨a * (c * e) + ((-(a * (d * f)) + -(b * (c * f))) + -(b * (d * e))),
            a * (c * f) + ((a * (d * e) + b * (c * e)) + -(b * (d * f)))⟩ := by
          rw [add_comm (-(b * (d * e))) (-(a * (d * f)) + -(b * (c * f))),
            add_comm (-(b * (d * f))) (a * (d * e) + b * (c * e))]         -- 10 行目: 加法の可換律を 2 箇所へ
      _ = ⟨a * (c * e) + (-(a * (d * f)) + (-(b * (c * f)) + -(b * (d * e)))),
            a * (c * f) + (a * (d * e) + (b * (c * e) + -(b * (d * f))))⟩ := by
          rw [add_assoc (-(a * (d * f))) (-(b * (c * f))) (-(b * (d * e))),
            add_assoc (a * (d * e)) (b * (c * e)) (-(b * (d * f)))]       -- 11 行目: 加法の結合律を 2 箇所へ
      _ = ⟨(a * (c * e) + -(a * (d * f))) + (-(b * (c * f)) + -(b * (d * e))),
            (a * (c * f) + a * (d * e)) + (b * (c * e) + -(b * (d * f)))⟩ := by
          rw [← add_assoc (a * (c * e)) (-(a * (d * f))) (-(b * (c * f)) + -(b * (d * e))),
            ← add_assoc (a * (c * f)) (a * (d * e)) (b * (c * e) + -(b * (d * f)))]  -- 12 行目: 加法の結合律を右辺から左辺へ
      _ = ⟨(a * (c * e) + -(a * (d * f))) + -(b * (c * f) + b * (d * e)),
            (a * (c * f) + a * (d * e)) + (b * (c * e) + -(b * (d * f)))⟩ := by
          rw [← real_negation_of_sum_is_sum_of_negations (b * (c * f)) (b * (d * e))]  -- 13 行目
      _ = ⟨(a * (c * e) + a * (-(d * f))) + -(b * (c * f) + b * (d * e)),
            (a * (c * f) + a * (d * e)) + (b * (c * e) + b * (-(d * f)))⟩ := by
          rw [← real_times_negation_is_negation_of_product a (d * f),
            ← real_times_negation_is_negation_of_product b (d * f)]        -- 14 行目: `x(−t) = −(xt)` を右辺から左辺へ
      _ = ⟨a * (c * e + -(d * f)) + -(b * (c * f + d * e)),
            a * (c * f + d * e) + b * (c * e + -(d * f))⟩ := by
          rw [← mul_add a (c * e) (-(d * f)), ← mul_add b (c * f) (d * e),
            ← mul_add a (c * f) (d * e), ← mul_add b (c * e) (-(d * f))]   -- 15 行目: 分配律を 4 箇所へ右辺から左辺へ
      _ = ⟨a * (c * e - d * f) - b * (c * f + d * e), a * (c * f + d * e) + b * (c * e - d * f)⟩ := by
          rw [← real_sub_eq_add_neg (c * e) (d * f),
            ← real_sub_eq_add_neg (a * (c * e - d * f)) (b * (c * f + d * e))]  -- 16 行目: 差の定義を右辺から左辺へ
      _ = (⟨a, b⟩ : ℂ) * ⟨c * e - d * f, c * f + d * e⟩ :=
          (complex_mk_mul_mk a b _ _).symm                                -- 17 行目: 複素数の積の定義を右辺から左辺へ
      _ = (⟨a, b⟩ : ℂ) * ((⟨c, d⟩ : ℂ) * ⟨e, f⟩) := by
          rw [complex_mk_mul_mk c d e f]                                   -- 18 行目: 複素数の積の定義を右辺から左辺へ

end Ising2D
