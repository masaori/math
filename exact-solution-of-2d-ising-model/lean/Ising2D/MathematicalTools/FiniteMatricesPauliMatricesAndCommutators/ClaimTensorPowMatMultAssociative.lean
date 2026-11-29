/-
# `Mat(2^M, ℂ)` の行列の積の結合律（**具体版**）

対応する人手証明のラベル: `mat_mult_associative`
（`structured-latex/content/002_linear_space_general.ts`）の、行列が `Mat(2^M, ℂ)` の場合。
証明の中の `n` は `exists_inverse_of_kronecker_numbering` が与える数で、番号 `ν` が `𝓘_M` から `{1,…,n}` への全単射なので `2^M` に等しい（等しいことは証明に使わない）。

## 人手証明との対応

人手の `Mat(2^M, ℂ)` の行列は成分を番号 `1,…,2^M` で持ち、Lean の `TensorPow M` は多重添字 `𝓘_M`（Lean の `Conf M`）で持つ。
`ν^{-1}`（Lean の `σ : Fin n → Conf M`、`exists_inverse_of_kronecker_numbering`）で番号へ移した成分 `A (σ i) (σ k)` が人手の `A_{ik}` である
（`DefinitionMatrixOperationsOverMultiIndices.lean` の冒頭）。主張は次の順に示す。

* 行列の等号を、番号で読んだ全ての成分の等号にする（`tensorPow_entries_by_kronecker_numbering`、`def_complex_matrices`）。
* 積の成分を、番号の上の本文の式へ移す（`tensorPow_mul_apply_eq_mat_mult`（`mat_mult`））。
* 番号で読んだ成分の行列（`Fin n` の添字の行列）について、人手の主張の成分の鎖（`ClaimMatMultAssociative.lean` の
  `mat_mult_associative_apply`）を引く。人手の主張は任意の `m, n, p, q` について述べてあり、ここはその `2^M` の場合である。
-/
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimMatMultAssociative
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.DefinitionMatrixOperationsOverMultiIndices

namespace Ising2D

/-- **`mat_mult_associative`**（`Mat(2^M, ℂ)`）: `(AB)C = A(BC)`（`A, B, C ∈ TensorPow M`）。 -/
theorem mat_mult_associative_tensorPow {M : ℕ} (A B C : TensorPow M) : A * B * C = A * (B * C) := by
  obtain ⟨n, σ, hord, hσ⟩ := exists_inverse_of_kronecker_numbering M
  -- 番号で読んだ成分の行列 `A_{jl}`・`B_{jl}`・`C_{jl}`（`Mat(2^M, ℂ)` の元）
  set Aν : Matrix (Fin n) (Fin n) ℂ := Matrix.of fun j l => A (σ j) (σ l) with hAν
  set Bν : Matrix (Fin n) (Fin n) ℂ := Matrix.of fun j l => B (σ j) (σ l) with hBν
  set Cν : Matrix (Fin n) (Fin n) ℂ := Matrix.of fun j l => C (σ j) (σ l) with hCν
  -- 全ての成分が一致する（`def_complex_matrices`）
  refine ((tensorPow_entries_by_kronecker_numbering M n hord σ hσ).1 _ _).2 fun i k => ?_
  calc (A * B * C) (σ i) (σ k)
      = ∑ l : Fin n, (A * B) (σ i) (σ l) * C (σ l) (σ k) :=
        tensorPow_mul_apply_eq_mat_mult M n hord σ hσ _ _ i k                     -- `mat_mult`
    _ = ∑ l : Fin n, (∑ j : Fin n, A (σ i) (σ j) * B (σ j) (σ l)) * C (σ l) (σ k) := by
        simp only [tensorPow_mul_apply_eq_mat_mult M n hord σ hσ A B]             -- `mat_mult` を `(AB)_{il}` へ
    _ = ((Aν * Bν) * Cν) i k := by
        simp only [matrix_mul_apply_sum, hAν, hBν, hCν, Matrix.of_apply]          -- `mat_mult` を 2 か所、番号で読んだ成分の行列の定義
    _ = (Aν * (Bν * Cν)) i k := mat_mult_associative_apply Aν Bν Cν i k           -- `mat_mult_associative`
    _ = ∑ j : Fin n, A (σ i) (σ j) * ∑ l : Fin n, B (σ j) (σ l) * C (σ l) (σ k) := by
        simp only [matrix_mul_apply_sum, hAν, hBν, hCν, Matrix.of_apply]          -- `mat_mult` を 2 か所、番号で読んだ成分の行列の定義
    _ = ∑ j : Fin n, A (σ i) (σ j) * (B * C) (σ j) (σ k) := by
        simp only [tensorPow_mul_apply_eq_mat_mult M n hord σ hσ B C]             -- `mat_mult` を `(BC)_{jk}` へ
    _ = (A * (B * C)) (σ i) (σ k) :=
        (tensorPow_mul_apply_eq_mat_mult M n hord σ hσ _ _ i k).symm              -- `mat_mult`

end Ising2D
