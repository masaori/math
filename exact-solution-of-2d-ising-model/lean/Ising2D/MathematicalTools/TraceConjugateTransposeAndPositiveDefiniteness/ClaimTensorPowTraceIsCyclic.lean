/-
# トレースの巡回性（`Mat(2^M, ℂ)` の場合、**具体版**）

対応する人手証明のラベル: `trace_basic_properties` (2)
（`structured-latex/content/009_eigenvalues_of_V.ts` の `eigenvalues_of_V_002_claim_trace_properties`）の、
`n → 2^M`（行列が `Mat(2^M, ℂ)`、Lean の `TensorPow M`）の場合。

**必要十分版**は置かない（`DefinitionTrace.lean` の冒頭の理由と同じ）。

## 人手証明との対応

本文の (2) は `Mat(n, ℂ)` の添字 `1,…,n` について述べ、その具体版は `DefinitionTrace.lean` の `trace_cyclic`
（添字 `Fin n`）である。Lean の `TensorPow M` の添字は `𝓘_M`（Lean の `Conf M`）なので、本文の
`def_inverse_of_kronecker_numbering` の `ν^{-1}`（Lean の `σ`）で番号 `{1,…,2^M}` へ移し、番号で読んだ成分の行列
`A_{ik} := A (σ i) (σ k)` について `trace_cyclic` を当てる。
番号へ移す段・戻す段は Lean だけの段で、根拠は `def_trace`・`mat_mult` の `TensorPow M` と `Fin n` の
一致の補題（`tensorPow_trace_eq_def_trace`・`tensorPow_mul_apply_eq_mat_mult`・`trace_eq_sum_diag`・`matrix_mul_apply_sum`）である。
-/
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.DefinitionMatrixOperationsOverMultiIndices
import Ising2D.MathematicalTools.TraceConjugateTransposeAndPositiveDefiniteness.DefinitionTrace

namespace Ising2D

/-- **人手 `trace_basic_properties` (2)**（`Mat(2^M, ℂ)`）: `tr(AB) = tr(BA)`。
`ν^{-1}` で番号へ移した成分の行列に `Fin n` の版 `trace_cyclic` を当ててから戻す。 -/
theorem tensorPow_trace_cyclic {M : ℕ} (A B : TensorPow M) : (A * B).trace = (B * A).trace := by
  obtain ⟨n, σ, hord, hσ⟩ := exists_inverse_of_kronecker_numbering M     -- `def_inverse_of_kronecker_numbering`
  -- 番号で読んだ成分の行列（Lean だけの段。本文の `A_{ik}` は Lean の `A (σ i) (σ k)`）
  let A' : Matrix (Fin n) (Fin n) ℂ := fun i k => A (σ i) (σ k)
  let B' : Matrix (Fin n) (Fin n) ℂ := fun i k => B (σ i) (σ k)
  calc (A * B).trace
      = ∑ k : Fin n, (A * B) (σ k) (σ k) :=
        tensorPow_trace_eq_def_trace M n hord σ hσ _                      -- `def_trace`（`ν^{-1}` で番号へ移す）
    _ = ∑ k : Fin n, ∑ j : Fin n, A (σ k) (σ j) * B (σ j) (σ k) :=
        Finset.sum_congr rfl fun k _ => tensorPow_mul_apply_eq_mat_mult M n hord σ hσ A B k k  -- `mat_mult`
    _ = ∑ k : Fin n, (A' * B') k k :=
        Finset.sum_congr rfl fun k _ => (matrix_mul_apply_sum A' B' k k).symm
                                                                          -- `mat_mult`（`Mat(n, ℂ)` の成分へ戻す）
    _ = (A' * B').trace := (trace_eq_sum_diag _).symm                     -- `def_trace`
    _ = (B' * A').trace := trace_cyclic A' B'                             -- `trace_basic_properties` (2)（`Mat(n, ℂ)`）
    _ = ∑ k : Fin n, (B' * A') k k := trace_eq_sum_diag _                 -- `def_trace`
    _ = ∑ k : Fin n, ∑ j : Fin n, B (σ k) (σ j) * A (σ j) (σ k) :=
        Finset.sum_congr rfl fun k _ => matrix_mul_apply_sum B' A' k k    -- `mat_mult`
    _ = ∑ k : Fin n, (B * A) (σ k) (σ k) :=
        Finset.sum_congr rfl fun k _ => (tensorPow_mul_apply_eq_mat_mult M n hord σ hσ B A k k).symm
                                                                          -- `mat_mult`（`ν^{-1}` で番号へ移した形から戻す）
    _ = (B * A).trace := (tensorPow_trace_eq_def_trace M n hord σ hσ _).symm
                                                                          -- `def_trace`（`ν^{-1}` で番号へ移した形から戻す）

end Ising2D
