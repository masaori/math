/-
# トレースの線型性（`Mat(2^M, ℂ)` の場合、**具体版**）

対応する人手証明のラベル: `trace_basic_properties` (1)
（`structured-latex/content/009_eigenvalues_of_V.ts` の `eigenvalues_of_V_002_claim_trace_properties`）の、
`n → 2^M`（行列が `Mat(2^M, ℂ)`、Lean の `TensorPow M`）の場合。

**必要十分版**は置かない（`DefinitionTrace.lean` の冒頭の理由と同じ）。

## 人手証明との対応

本文の (1) は `Mat(n, ℂ)` の添字 `1,…,n` について述べ、その具体版は `DefinitionTrace.lean` の `trace_linear`
（添字 `Fin n`）である。Lean の `TensorPow M` の添字は `𝓘_M`（Lean の `Conf M`）なので、本文の
`def_inverse_of_kronecker_numbering` の `ν^{-1}`（Lean の `σ`）で番号 `{1,…,2^M}` へ移し、番号で読んだ成分の行列
`A_{ik} := A (σ i) (σ k)` について `trace_linear` を当てる。
番号へ移す段・戻す段は Lean だけの段で、根拠は `def_trace`・`def_matrix_sum`・`def_matrix_scalar_multiple` の `TensorPow M` と `Fin n` の
一致の補題（`tensorPow_trace_eq_def_trace`・`tensorPow_add_apply`・`tensorPow_smul_apply`・`trace_eq_sum_diag`・`matrix_sum_apply`・`matrix_smul_apply`）である。
-/
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.DefinitionMatrixOperationsOverMultiIndices
import Ising2D.MathematicalTools.TraceConjugateTransposeAndPositiveDefiniteness.DefinitionTrace

namespace Ising2D

/-- **人手 `trace_basic_properties` (1)**（`Mat(2^M, ℂ)`）: `tr(αA + βB) = α tr(A) + β tr(B)`。
`ν^{-1}` で番号へ移した成分の行列に `Fin n` の版 `trace_linear` を当ててから戻す。 -/
theorem tensorPow_trace_linear {M : ℕ} (α β : ℂ) (A B : TensorPow M) :
    (α • A + β • B).trace = α * A.trace + β * B.trace := by
  obtain ⟨n, σ, hord, hσ⟩ := exists_inverse_of_kronecker_numbering M     -- `def_inverse_of_kronecker_numbering`
  -- 番号で読んだ成分の行列（Lean だけの段。本文の `A_{ik}` は Lean の `A (σ i) (σ k)`）
  let A' : Matrix (Fin n) (Fin n) ℂ := fun i k => A (σ i) (σ k)
  let B' : Matrix (Fin n) (Fin n) ℂ := fun i k => B (σ i) (σ k)
  calc (α • A + β • B).trace
      = ∑ k : Fin n, (α • A + β • B) (σ k) (σ k) :=
        tensorPow_trace_eq_def_trace M n hord σ hσ _                      -- `def_trace`（`ν^{-1}` で番号へ移す）
    _ = ∑ k : Fin n, ((α • A) (σ k) (σ k) + (β • B) (σ k) (σ k)) :=
        Finset.sum_congr rfl fun k _ => tensorPow_add_apply _ _ _ _       -- `def_matrix_sum`
    _ = ∑ k : Fin n, (α * A (σ k) (σ k) + β * B (σ k) (σ k)) := by
        refine Finset.sum_congr rfl fun k _ => ?_
        rw [tensorPow_smul_apply, tensorPow_smul_apply]                   -- `def_matrix_scalar_multiple`（二つの項へ同時に）
    _ = ∑ k : Fin n, ((α • A') k k + (β • B') k k) := by
        refine Finset.sum_congr rfl fun k _ => ?_
        rw [matrix_smul_apply, matrix_smul_apply]                         -- `def_matrix_scalar_multiple`（`Mat(n, ℂ)` の成分へ戻す。二つの項へ同時に）
    _ = ∑ k : Fin n, (α • A' + β • B') k k :=
        Finset.sum_congr rfl fun k _ => (matrix_sum_apply _ _ k k).symm   -- `def_matrix_sum`（`Mat(n, ℂ)` の成分へ戻す）
    _ = (α • A' + β • B').trace := (trace_eq_sum_diag _).symm             -- `def_trace`
    _ = α * A'.trace + β * B'.trace := trace_linear α β A' B'            -- `trace_basic_properties` (1)（`Mat(n, ℂ)`）
    _ = α * ∑ k : Fin n, A (σ k) (σ k) + β * ∑ k : Fin n, B (σ k) (σ k) := by
        rw [trace_eq_sum_diag A', trace_eq_sum_diag B']                   -- `def_trace`
    _ = α * A.trace + β * B.trace := by
        rw [← tensorPow_trace_eq_def_trace M n hord σ hσ A, ← tensorPow_trace_eq_def_trace M n hord σ hσ B]
                                                                          -- `def_trace`（`ν^{-1}` で番号へ移した形から戻す）

end Ising2D
