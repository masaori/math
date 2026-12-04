/-
# 実数列の収束（具体版）

正本: `structured-latex/content/002_linear_space_general.ts`
（`linear_space_general_definition_nonnegative_real_sequence_converges_to_zero`、ラベル **`def_nonnegative_real_sequence_converges_to_zero`**、
`linear_space_general_002b_definition_matrix_norm`、ラベル **`def_matrix_norm`**）

人手は `def_nonnegative_real_sequence_converges_to_zero` で、非負の実数列 `(r_N)_{N ∈ ℤ_{≥0}}` の `0` への収束 `r_N → 0` を
`∀ ε ∈ ℝ_{>0}, ∃ N_0 ∈ ℤ_{≥0}, ∀ N ∈ ℤ_{≥N_0}, r_N < ε` と定め、`def_matrix_norm` で `K = ℝ` の列 `(a_N)` と `a ∈ ℝ` について
`a_N → a` を `|a_N − a| → 0`、すなわち `∀ ε ∈ ℝ_{>0}, ∃ N_0, ∀ N ∈ ℤ_{≥N_0}, |a_N − a| < ε` と定める。
Lean は実数列の収束を mathlib の `Filter.Tendsto a atTop (𝓝 r)`（`atTop` は添字の `ℕ` の後の方、`𝓝 r` は `ℝ` の距離 `|x − y|` による
`r` の近傍）で書くので、それを人手の収束として使い、一致を二つの定義ごとに補題一本ずつで述べる。
人手の添字の `ℤ_{≥0}` は Lean の `ℕ` で書く（`inclusion_nn_to_zz`）。

定義であり、主張に固有の構造は定義の式だけなので、必要十分版は置かない。
-/
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Topology.Instances.Real.Lemmas

namespace Ising2D

open Filter
open scoped Topology

/-- **`def_nonnegative_real_sequence_converges_to_zero`**: 非負の実数列について
`r_N → 0 ⟺ ∀ ε ∈ ℝ_{>0}, ∃ N_0, ∀ N ≥ N_0, r_N < ε`。 -/
theorem nonnegative_real_sequence_tendsto_zero_iff (r : ℕ → ℝ) (hr : ∀ N, 0 ≤ r N) :
    Tendsto r atTop (𝓝 0) ↔ ∀ ε > 0, ∃ N₀ : ℕ, ∀ N ≥ N₀, r N < ε := by
  have habs : ∀ N, |r N| = r N := fun N => abs_of_nonneg (hr N)
  rw [Metric.tendsto_atTop]
  simp only [Real.dist_eq, sub_zero, habs]

/-- **`def_matrix_norm`** の `K = ℝ` の列の収束: `a_N → r ⟺ |a_N − r| → 0 ⟺ ∀ ε ∈ ℝ_{>0}, ∃ N_0, ∀ N ≥ N_0, |a_N − r| < ε`。 -/
theorem real_sequence_tendsto_iff (a : ℕ → ℝ) (r : ℝ) :
    Tendsto a atTop (𝓝 r) ↔ ∀ ε > 0, ∃ N₀ : ℕ, ∀ N ≥ N₀, |a N - r| < ε := by
  rw [← nonnegative_real_sequence_tendsto_zero_iff (fun N => |a N - r|) (fun N => abs_nonneg _)]
                                                    -- `def_nonnegative_real_sequence_converges_to_zero` を `r_N = |a_N − r|` に
  rw [tendsto_iff_dist_tendsto_zero]                -- `a_N → r` を `|a_N − r| → 0` で読む（`def_matrix_norm`）
  simp only [Real.dist_eq]

end Ising2D
