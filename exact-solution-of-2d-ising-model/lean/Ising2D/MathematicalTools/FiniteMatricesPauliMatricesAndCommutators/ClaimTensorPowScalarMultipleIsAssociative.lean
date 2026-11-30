/-
# `Mat(2^M, ℂ)` の行列にスカラー倍を続けて施すことは積のスカラー倍に等しい（**具体版**）

対応する人手証明のラベル: `scalar_multiple_is_associative`
（`structured-latex/content/002_linear_space_general.ts`）の、行列が `Mat(2^M, ℂ)` の場合。
証明の中の `n` は `exists_inverse_of_kronecker_numbering` が与える数で、番号 `ν` が `𝓘_M` から `{1,…,n}` への全単射なので `2^M` に等しい（等しいことは証明に使わない）。

**必要十分版**: `Ising2D/NecSuf/SmulSmulMatrix.lean`。具体版をその系として導くのは
`ClaimScalarMultipleIsAssociativeFromNecSuf.lean`。

## 人手証明との対応

人手の `Mat(2^M, ℂ)` の行列は成分を番号 `1,…,2^M` で持ち、Lean の `TensorPow M` は多重添字 `𝓘_M`（Lean の `Conf M`）で持つ。
`ν^{-1}`（Lean の `σ : Fin n → Conf M`、`exists_inverse_of_kronecker_numbering`）で番号へ移した成分 `A (σ i) (σ k)` が人手の `A_{ik}` である
（`DefinitionMatrixOperationsOverMultiIndices.lean` の冒頭）。主張は次の順に示す。

* 行列の等号を、番号で読んだ全ての成分の等号にする（`tensorPow_entries_by_kronecker_numbering`、`def_complex_matrices`）。
* スカラー倍の成分を、番号の上の本文の式へ移す（`tensorPow_smul_apply`（`def_matrix_scalar_multiple`））。
* 番号で読んだ成分の行列（`Fin n` の添字の行列）について、人手の主張の成分の鎖（`ClaimScalarMultipleIsAssociative.lean` の
  `scalar_multiple_is_associative_apply`）を引く。人手の主張は任意の `m, n` について述べてあり、ここはその `2^M` の場合である。
-/
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimScalarMultipleIsAssociative
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.DefinitionMatrixOperationsOverMultiIndices

namespace Ising2D

/-- **`scalar_multiple_is_associative`**（`Mat(2^M, ℂ)`）: `a(bA) = (ab)A`（`A ∈ TensorPow M`）。 -/
theorem scalar_multiple_is_associative_tensorPow {M : ℕ} (a b : ℂ) (A : TensorPow M) :
    a • (b • A) = (a * b) • A := by
  obtain ⟨n, σ, hord, hσ⟩ := exists_inverse_of_kronecker_numbering M
  -- 番号で読んだ成分の行列 `A_{jl}`（`Mat(2^M, ℂ)` の元）
  set Aν : Matrix (Fin n) (Fin n) ℂ := Matrix.of fun j l => A (σ j) (σ l) with hAν
  -- 全ての成分が一致する（`def_complex_matrices`）
  refine ((tensorPow_entries_by_kronecker_numbering M n hord σ hσ).1 _ _).2 fun i k => ?_
  calc (a • (b • A)) (σ i) (σ k)
      = a * (b • A) (σ i) (σ k) := tensorPow_smul_apply _ _ _ _                 -- `def_matrix_scalar_multiple`
    _ = a * (b * A (σ i) (σ k)) := by rw [tensorPow_smul_apply]                 -- `def_matrix_scalar_multiple`
    _ = a * (b * Aν i k) := by simp only [hAν, Matrix.of_apply]                 -- 番号で読んだ成分の行列 `Aν` の定義
    _ = (a • (b • Aν)) i k := by
        rw [matrix_smul_apply, matrix_smul_apply]                               -- `def_matrix_scalar_multiple` を 2 か所
    _ = ((a * b) • Aν) i k := scalar_multiple_is_associative_apply a b Aν i k   -- `scalar_multiple_is_associative`
    _ = (a * b) * A (σ i) (σ k) := by
        rw [matrix_smul_apply]; simp only [hAν, Matrix.of_apply]                -- `def_matrix_scalar_multiple`、`Aν` の定義
    _ = ((a * b) • A) (σ i) (σ k) := (tensorPow_smul_apply _ _ _ _).symm        -- `def_matrix_scalar_multiple`

end Ising2D
