/-
# 行列の反交換子（**具体版**）

対応する人手証明のラベル: `def_matrix_anticommutator`
（`structured-latex/content/002_linear_space_general.ts` の `linear_space_general_definition_matrix_anticommutator`）。

人手は `X, W ∈ Mat(n,ℂ)` について `[X, W]_+ := XW + WX` と定める。本文どおりの `Mat(n,ℂ)`（添字 `Fin n`）の版は
`ClaimCommutatorViaAnticommutators.lean` の `matAcomm` である。このファイルの `matAnticomm` は `n → 2^M` の場合
（Lean の `TensorPow M`）の版で、使う所は `DefinitionCheckNumberOperator.lean` の `ψ̌_μ^†`・`ψ̌_{M+1-μ}` の反交換子だけなので、
定義をその場合に置く。積は `mat_mult`（`TensorPow M` の積の一致の補題 `tensorPow_mul_apply_eq_mat_mult`）、
和は `def_matrix_sum`（積の値の型が `Matrix (Conf M) (Conf M) ℂ` と書かれるので、その和の一致の補題 `matrix_conf_add_apply`）である。必要十分版は置かない（定義だけで計算を含まない）。
-/
import Mathlib.Data.Matrix.Mul
import Ising2D.Basic

namespace Ising2D

open Matrix

/-- **`def_matrix_anticommutator`**（`n → 2^M`。Lean の `TensorPow M`）: `[X, W]_+ := XW + WX`。 -/
def matAnticomm {M : ℕ} (X W : TensorPow M) : TensorPow M := X * W + W * X

theorem matAnticomm_def {M : ℕ} (X W : TensorPow M) :
    matAnticomm X W = X * W + W * X :=
  rfl

end Ising2D
