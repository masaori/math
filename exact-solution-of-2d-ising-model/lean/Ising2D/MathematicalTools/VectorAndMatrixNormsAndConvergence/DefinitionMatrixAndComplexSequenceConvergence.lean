/-
# 複素数の列と複素行列の列の収束、行列の列の極限（具体版）

正本: `structured-latex/content/002_linear_space_general.ts`
（`linear_space_general_002b_definition_matrix_norm`、ラベル **`def_matrix_norm`**）

人手は `def_matrix_norm` で、`Mat(n, ℂ)` の列 `(A_N)_{N ∈ ℤ_{≥0}}` と `A ∈ Mat(n, ℂ)` について `A_N → A` を
`‖A_N − A‖ → 0`（`def_nonnegative_real_sequence_converges_to_zero` の意味での非負の実数列の `0` への収束）と定め、
このときの `A` を `lim_{N→∞} A_N` と書く。`ℂ` の列 `(a_N)` と `a ∈ ℂ` についても `a_N → a` を `|a_N − a| → 0` と定める。

Lean は行列の列と複素数の列の収束を mathlib の `Filter.Tendsto A atTop (𝓝 A₀)` で書く。行列の `𝓝` は成分ごとの位相
（`instTopologicalSpaceMatrix`）、複素数の `𝓝` は距離 `‖z − w‖` による位相で、どちらも人手の式と定義として等しくないので、
一致を補題一本ずつで述べる。右辺の `Tendsto (fun N => r_N) atTop (𝓝 0)` は `def_nonnegative_real_sequence_converges_to_zero` の
`r_N → 0`（一致の補題 `nonnegative_real_sequence_tendsto_zero_iff`）である。
- `ℂ` の列: `complex_sequence_tendsto_iff`。`|·|` は `def_abs_arg` の絶対値（Lean の `‖·‖`。`DefinitionComplexAbsoluteValue.lean`）。
- `Mat(n, ℂ)`（添字 `Fin n`）の列: `matrix_sequence_tendsto_iff`。`‖·‖` は `def_matrix_norm` の行列のノルム
  （Lean の Frobenius ノルム。一致は `matrix_frobenius_norm_eq_sqrt_sum_sq`）。
- `TensorPow M`（本文の `Mat(2^M, ℂ)`。添字は多重添字の集合 `𝓘_M` で、Lean の `Conf M`）の列: `tensorPow_sequence_tendsto_iff`。
  `‖A‖` は `def_matrix_norm` の式 `√(Σ_I Σ_J |a_{IJ}|²)` を `𝓘_M` の上の実数の和
  （`def_finite_sum_of_real_numbers_over_multi_indices`）で書いたものである。
- 極限 `lim_{N→∞} A_N`（`Mat(n, ℂ)`）: 人手の `lim` は収束する列にだけ定める。Lean は mathlib の `limUnder atTop A`
  （収束する列ならその極限、そうでなければ選択で決まる何かの行列）で書き、収束する列での値が人手の `lim` に一致することを
  補題一本 `limUnder_matrix_eq_of_tendsto` で述べる（`definition_of_sqrt_r_positive` の `Real.sqrt` と同じく、本文の定義域の外の値は
  人手の `lim` に対応しない）。人手が `lim` を一つに決められる理由（極限の一意性、`matrix_norm_triangle_inequality` (4)）は、
  Lean ではこの補題の証明の `Filter.Tendsto.limUnder_eq` で効く。

人手の添字の `ℤ_{≥0}` は Lean の `ℕ` で書く（`inclusion_nn_to_zz`）。
定義であり、主張に固有の構造は定義の式だけなので、必要十分版は置かない。
-/
import Ising2D.MathematicalTools.VectorAndMatrixNormsAndConvergence.DefinitionMatrixNorm
import Ising2D.MathematicalTools.VectorAndMatrixNormsAndConvergence.DefinitionRealSequenceConvergence
import Ising2D.MathematicalTools.TrigonometricEstimatesFiniteSumsAndIntegrals.DefinitionComplexAbsoluteValue
import Ising2D.Basic
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Topology.Algebra.Module.FiniteDimension

namespace Ising2D

open Filter
open scoped Topology

/-- **`def_matrix_norm`** の `K = ℂ` の列の収束: `a_N → z ⟺ |a_N − z| → 0`。 -/
theorem complex_sequence_tendsto_iff (a : ℕ → ℂ) (z : ℂ) :
    Tendsto a atTop (𝓝 z) ↔ Tendsto (fun N => ‖a N - z‖) atTop (𝓝 0) :=
  tendsto_iff_norm_sub_tendsto_zero          -- `ℂ` の `𝓝` は距離 `‖z − w‖` による位相

section Frobenius

attribute [local instance] Matrix.frobeniusNormedAddCommGroup

/-- **`def_matrix_norm`** の `Mat(n, ℂ)` の列の収束: `A_N → A₀ ⟺ ‖A_N − A₀‖ → 0`（`‖·‖` は `def_matrix_norm` の行列のノルム）。
左辺の `𝓝` は成分ごとの位相 `instTopologicalSpaceMatrix` で、Frobenius ノルムの与える位相と定義として同じである。 -/
theorem matrix_sequence_tendsto_iff {n : ℕ} (A : ℕ → Matrix (Fin n) (Fin n) ℂ) (A₀ : Matrix (Fin n) (Fin n) ℂ) :
    Tendsto A atTop (𝓝 A₀) ↔ Tendsto (fun N => ‖A N - A₀‖) atTop (𝓝 0) :=
  tendsto_iff_norm_sub_tendsto_zero

/-- **`def_matrix_norm`** の `Mat(2^M, ℂ)`（Lean の `TensorPow M`、添字 `𝓘_M`）の列の収束:
`A_N → A₀ ⟺ √(Σ_I Σ_J |(A_N − A₀)_{IJ}|²) → 0`。 -/
theorem tensorPow_sequence_tendsto_iff {M : ℕ} (A : ℕ → TensorPow M) (A₀ : TensorPow M) :
    Tendsto A atTop (𝓝 A₀) ↔
      Tendsto (fun N => Real.sqrt (∑ I, ∑ J, ‖(A N - A₀) I J‖ ^ 2)) atTop (𝓝 0) := by
  have hnorm : ∀ B : TensorPow M, ‖B‖ = Real.sqrt (∑ I, ∑ J, ‖B I J‖ ^ 2) := fun B => by
    rw [Matrix.frobenius_norm_def, Real.sqrt_eq_rpow]   -- mathlib の定義 `(Σ Σ ‖b_{IJ}‖^(2:ℝ))^(1/2)`、`√t = t^(1/2)`
    congr 1
    refine Finset.sum_congr rfl fun I _ => Finset.sum_congr rfl fun J _ => ?_
    exact Real.rpow_two _                               -- 実数の冪 `t^(2:ℝ)` は自然数の冪 `t^2`
  simp only [← hnorm]
  exact tendsto_iff_norm_sub_tendsto_zero               -- 成分ごとの位相は Frobenius ノルムの与える位相と定義として同じ

end Frobenius

/-- **`def_matrix_norm`** の極限: `A_N → A₀` ならば `lim_{N→∞} A_N = A₀`（Lean の `lim` は `limUnder atTop`）。 -/
theorem limUnder_matrix_eq_of_tendsto {n : ℕ} (A : ℕ → Matrix (Fin n) (Fin n) ℂ) (A₀ : Matrix (Fin n) (Fin n) ℂ)
    (h : Tendsto A atTop (𝓝 A₀)) : limUnder atTop A = A₀ :=
  h.limUnder_eq                                         -- 極限の一意性（`matrix_norm_triangle_inequality` (4)）

end Ising2D
