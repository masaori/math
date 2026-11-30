/-
# 実数の絶対値（具体版）

正本: `structured-latex/content/000_calculation_formulae_00_09.ts`
（`calc_formulae_definition_real_absolute_value`、ラベル **`def_real_absolute_value`**）

人手は `q ∈ ℝ` について、`q ≥ 0` なら `|q| := q`、`q < 0` なら `|q| := −q` と場合分けで定める。
`≥`・`<`・`−` は `set_and_algebra_notation`・`def_real_strict_order` の `ℝ` の順序・狭義の順序・符号反転である。
mathlib の `ℝ` の `|q|` は束の上限 `q ⊔ (−q)` として定められており、場合分けの式と定義として等しくはないので、
Lean の `|q|` を人手の `|q|` として使い、場合分けの二つの式と、人手が定義に続けて述べる `|q| ∈ ℝ_{≥0}` が成り立つことを補題一本
`real_abs_of_nonneg_and_of_neg` で述べる。人手の証明が `def_real_absolute_value` の場合 `q ≥ 0`・`q < 0`・`|q| ≥ 0` を引く行は、
具体版ではこの補題の一つ目・二つ目・三つ目の成分を引く。三つ目は人手と同じく、二つの場合の式から示す
（`q ≥ 0` なら `|q| = q ≥ 0`、`q < 0` なら `|q| = −q > 0`）。

定義であり、主張に固有の構造は定義の式とその二つの場合から従う非負性だけなので、必要十分版は置かない。
-/
import Mathlib.Data.Real.Basic

namespace Ising2D

/-- **`def_real_absolute_value`**: `q ≥ 0` なら `|q| = q`、`q < 0` なら `|q| = −q`、どちらの場合も `|q| ≥ 0`（`q ∈ ℝ`）。 -/
theorem real_abs_of_nonneg_and_of_neg (q : ℝ) :
    (q ≥ 0 → |q| = q) ∧ (q < 0 → |q| = -q) ∧ |q| ≥ 0 := by
  have hnn : q ≥ 0 → |q| = q := fun h => abs_of_nonneg h
  have hng : q < 0 → |q| = -q := fun h => abs_of_neg h
  refine ⟨hnn, hng, ?_⟩
  rcases le_or_gt 0 q with hq | hq
  · -- `q ≥ 0` のとき
    calc |q|
        = q := hnn hq                                                         -- 一つ目の式
      _ ≥ 0 := hq                                                             -- `q ≥ 0`
  · -- `q < 0` のとき
    calc |q|
        = -q := hng hq                                                        -- 二つ目の式
      _ ≥ 0 := (neg_pos.mpr hq).le                                            -- `q < 0` の両辺の符号を反転した `−q > 0`

end Ising2D
