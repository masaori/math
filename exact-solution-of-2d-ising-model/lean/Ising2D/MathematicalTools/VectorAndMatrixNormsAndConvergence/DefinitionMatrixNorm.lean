/-
# 行列のノルム（具体版）

正本: `structured-latex/content/002_linear_space_general.ts`
（`linear_space_general_002b_definition_matrix_norm`、ラベル **`def_matrix_norm`**）

人手は `A = (a_{ij})_{1≤i,j≤n} ∈ Mat(n, ℂ)` のノルムを `‖A‖ := √(Σ_{i=1}^{n} Σ_{j=1}^{n} |a_{ij}|²)^{(ℝ_{≥0})}` と定める。
`|·|` は `def_abs_arg` の絶対値（Lean の `‖·‖`。`DefinitionComplexAbsoluteValue.lean`）、和は `def_finite_sum_of_real_numbers` の有限和、
二乗は `def_power_of_real_number` の冪（`m = 2`）、`√` は `definition_of_sqrt_r_positive`（Lean の `Real.sqrt`）である。
人手の添字 `{1,…,n}` は Lean の `Fin n` で書く。
Lean の具体版は行列のノルムを mathlib の `Matrix.frobeniusNormedAddCommGroup`（成分のノルムの二乗和の `1/2` 乗。
各ファイルで局所的なインスタンスにする）で書く。これは実数の冪 `^ (2 : ℝ)`・`^ (1/2 : ℝ)` で定められており、人手の式と定義として等しくはないので、
一致を補題一本 `matrix_frobenius_norm_eq_sqrt_sum_sq` で述べる。人手の `‖A‖ ∈ ℝ_{≥0}` は、この式と `definition_of_sqrt_r_positive` の
`√t ≥ 0`（`real_sqrt_nonneg_and_sq`。根号の中は非負の実数の有限和）から出る（`matrix_frobenius_norm_nonneg`。Lean だけの段で、人手は定義の式の値域として書く）。

人手の本文は `K = ℝ` の行列と `K^d` の数ベクトルのノルムも同じ式で定めるが、具体版の定義と主張に出るのは `Mat(n, ℂ)` の場合だけなので、
その場合だけを置く。

定義であり、主張に固有の構造は定義の式だけなので、必要十分版は置かない。
-/
import Ising2D.MathematicalTools.TrigonometricEstimatesFiniteSumsAndIntegrals.DefinitionSqrtOfNonnegativeReal
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Sqrt

namespace Ising2D

attribute [local instance] Matrix.frobeniusNormedAddCommGroup

/-- **`def_matrix_norm`**: `A ∈ Mat(n, ℂ)` について `‖A‖ = √(Σ_i Σ_j |a_{ij}|²)`。 -/
theorem matrix_frobenius_norm_eq_sqrt_sum_sq {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ) :
    ‖A‖ = Real.sqrt (∑ i, ∑ j, ‖A i j‖ ^ 2) := by
  rw [Matrix.frobenius_norm_def, Real.sqrt_eq_rpow]   -- mathlib の定義 `(Σ Σ ‖a_{ij}‖^(2:ℝ))^(1/2)`、`√t = t^(1/2)`
  congr 1
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  exact Real.rpow_two _                               -- 実数の冪 `t^(2:ℝ)` は自然数の冪 `t^2`

/-- Lean だけの段: `def_matrix_norm` の `‖A‖ ∈ ℝ_{≥0}`（定義の式と、根号の中が非負の実数の有限和であることから）。 -/
theorem matrix_frobenius_norm_nonneg {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ) : ‖A‖ ≥ 0 := by
  have hsum : ∑ i, ∑ j, ‖A i j‖ ^ 2 ≥ 0 :=
    Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => sq_nonneg _   -- 非負の実数の有限和
  rw [matrix_frobenius_norm_eq_sqrt_sum_sq]                                -- `def_matrix_norm`
  exact (real_sqrt_nonneg_and_sq _ hsum).1                                 -- `definition_of_sqrt_r_positive` の `√t ≥ 0`

end Ising2D
