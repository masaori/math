/-
# 単位行列のトレース（`Mat(2^M, ℂ)` の場合、**具体版**）

対応する人手証明のラベル: `trace_basic_properties` (3)
（`structured-latex/content/009_eigenvalues_of_V.ts` の `eigenvalues_of_V_002_claim_trace_properties`）の、
`n → 2^M`（行列が `Mat(2^M, ℂ)`、Lean の `TensorPow M`）の場合。

**必要十分版**は置かない（`DefinitionTrace.lean` の冒頭の理由と同じ）。

## 人手証明との対応

本文の (3) は `Mat(n, ℂ)` の添字 `1,…,n` について述べ、その具体版は `DefinitionTrace.lean` の `trace_identity_eq_sum_one`
（添字 `Fin n`）である。Lean の `TensorPow M` の添字は `𝓘_M`（Lean の `Conf M`）なので、本文の
`def_inverse_of_kronecker_numbering` の `ν^{-1}`（Lean の `σ`）で番号 `{1,…,2^M}` へ移し、そこで `trace_identity_eq_sum_one` を当てる。
番号へ移す段・戻す段は Lean だけの段で、根拠は `def_trace`・`def_identity_matrix` の `TensorPow M` の一致の補題
（`tensorPow_trace_eq_def_trace`・`tensorPow_one_apply_eq_identity_matrix`）と
`def_finite_sum_of_complex_numbers_over_multi_indices`（`finset_sum_conf_complex_eq_finite_sum_over_multi_indices`）である。
-/
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.DefinitionMatrixOperationsOverMultiIndices

namespace Ising2D

/-- **人手 `trace_basic_properties` (3)**（`Mat(2^M, ℂ)`、和の添字を `𝓘_M` の元で書いた形）: `tr(I) = Σ_{l∈𝓘_M} 1_ℂ`。
`ν^{-1}` で番号へ移し、`Fin n` の版 `trace_identity_eq_sum_one` を当ててから `𝓘_M` の上の和へ戻す。 -/
theorem tensorPow_trace_identity_eq_sum_one (M : ℕ) :
    (1 : TensorPow M).trace = ∑ _l : Conf M, (1 : ℂ) := by
  obtain ⟨n, σ, hord, hσ⟩ := exists_inverse_of_kronecker_numbering M     -- `def_inverse_of_kronecker_numbering`
  calc (1 : TensorPow M).trace
      = ∑ k : Fin n, (1 : TensorPow M) (σ k) (σ k) :=
        tensorPow_trace_eq_def_trace M n hord σ hσ 1                      -- `def_trace`（`ν^{-1}` で番号へ移す）
    _ = ∑ k : Fin n, kroneckerDelta k k :=
        Finset.sum_congr rfl fun k _ => tensorPow_one_apply_eq_identity_matrix M n σ hσ k k
                                                                          -- `def_identity_matrix`
    _ = ∑ k : Fin n, (1 : Matrix (Fin n) (Fin n) ℂ) k k :=
        Finset.sum_congr rfl fun k _ => (identity_matrix_apply k k).symm  -- `def_identity_matrix`（`Mat(n, ℂ)` の成分へ戻す）
    _ = (1 : Matrix (Fin n) (Fin n) ℂ).trace := (trace_eq_sum_diag _).symm   -- `def_trace`
    _ = ∑ _k : Fin n, (1 : ℂ) := trace_identity_eq_sum_one n              -- `trace_basic_properties` (3)（`Mat(n, ℂ)`）
    _ = ∑ _l : Conf M, (1 : ℂ) :=
        (finset_sum_conf_complex_eq_finite_sum_over_multi_indices M n hord σ hσ (fun _ => (1 : ℂ))).symm
                                                                          -- `def_finite_sum_of_complex_numbers_over_multi_indices`

end Ising2D
