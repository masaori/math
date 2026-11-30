/-
# 非負実数の平方根（具体版）

正本: `structured-latex/content/000_calculation_formulae_00_09.ts`
（`calc_formulae_001_sqrt_nonnegative_real`、ラベル **`definition_of_sqrt_r_positive`**）

人手は `x ∈ ℝ_{≥0}` について、`y ∈ ℝ_{≥0}` で `y ≥ 0 ∧ y^2 = x` を満たすものがただ一つ存在すること
（`sqrt_nonnegative_existence_uniqueness`）を引き、その `y` を `√x^{(ℝ_{≥0})}` と定める。二乗は `def_power_of_real_number` の冪
（`m = 2`）で、Lean の `^ 2`（`Monoid.npow`）である。
mathlib の `Real.sqrt x` は `NNReal.sqrt (Real.toNNReal x)`（`Real.toNNReal x` の値は `max x 0`）として定められており、この条件から定めたものではないので、
Lean の `Real.sqrt x` を人手の `√x` として使い、`x ≥ 0` のとき `Real.sqrt x` が定義の条件 `y ≥ 0 ∧ y^2 = x` を満たすことを
補題一本 `real_sqrt_nonneg_and_sq` で述べる。条件を満たす `y` はただ一つ（`sqrt_nonnegative_existence_uniqueness`）なので、
`x ≥ 0` の `Real.sqrt x` は人手の `√x` に等しい。人手の証明が `definition_of_sqrt_r_positive` の `y ≥ 0`・`y^2 = x` を引く行は、
具体版ではこの補題の一つ目・二つ目の成分を引く。条件を満たす `y` がただ一つであることはこの補題に入れない
（それは主張 `sqrt_nonnegative_existence_uniqueness` の中身である）。
人手の `√·` の定義域は `ℝ_{≥0}` で、`Real.sqrt` の負の数での値（`0`）は人手の `√·` に対応しない。

定義であり、主張に固有の構造は定義の条件だけなので、必要十分版は置かない。
-/
import Mathlib.Analysis.SpecialFunctions.Sqrt

namespace Ising2D

/-- **`definition_of_sqrt_r_positive`**: `x ∈ ℝ_{≥0}` なら、`y := √x` は `y ≥ 0` と `y^2 = x` を満たす。 -/
theorem real_sqrt_nonneg_and_sq (x : ℝ) (hx : x ≥ 0) :
    Real.sqrt x ≥ 0 ∧ Real.sqrt x ^ 2 = x :=
  ⟨Real.sqrt_nonneg x, Real.sq_sqrt hx⟩

end Ising2D
