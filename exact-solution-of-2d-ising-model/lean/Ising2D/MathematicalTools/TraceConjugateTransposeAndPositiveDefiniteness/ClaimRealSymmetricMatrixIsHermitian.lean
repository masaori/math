/-
# 実対称な複素行列はエルミート（具体版）

正本: `structured-latex/content/009_eigenvalues_of_V.ts`
（`eigenvalues_of_V_claim_real_symmetric_matrix_is_hermitian`、ラベル **`real_symmetric_matrix_is_hermitian`**）。
鎖の 3 行目が引く `complex_conjugate_of_real_inclusion`（`structured-latex/content/005_exp_conjugation_proof.ts`）の
4 行の鎖もこのファイルが持つ。

## 人手証明との対応

| 人手 | Lean |
| --- | --- |
| `complex_conjugate_of_real_inclusion` の 4 行（`inclusion_rr_to_cc` → `def_complex_conjugate` → `real_negation_of_zero_is_zero` → `inclusion_rr_to_cc`） | `complex_conjugate_of_real_inclusion` の `calc` の 4 段 |
| `A_{lk} = r_ℂ` を満たす `r ∈ ℝ` を取る（`def_matrix_with_real_entries`（`p → l`, `q → k`）） | `obtain ⟨r, hr⟩ := hreal l k` |
| 成分の鎖の 6 行（共役転置の定義 → `r` の取り方 → `complex_conjugate_of_real_inclusion` → `r` の取り方 → `def_matrix_transpose` → `A^⊤ = A`） | `real_symmetric_isHermitian` の `calc` の 6 段 |
| 全ての成分が一致するので `A^* = A`（エルミートの条件） | `matrix_fin_isHermitian_iff` と `Matrix.ext` |
| （人手に無い段）`Mat(2^M, ℂ)` の行列への適用 | `real_symmetric_isHermitian_tensorPow` |

- 人手の `Mat(n, ℂ)` は Lean の `Matrix (Fin n) (Fin n) ℂ` で、添字 `k, l ∈ {1, …, n}` は `Fin n` の元である。
  人手の `n ≥ 1` はどの段も使わないので置かない。
- 人手の共役転置とエルミート（`def_hermitian_positive_definite`）は、本文の定義と一致させた補題 `matrix_fin_conjTranspose_apply`・
  `matrix_fin_isHermitian_iff` で引く。転置（`def_matrix_transpose`）は `matrix_transpose_apply` で引く。
  複素共役（`def_complex_conjugate`）は `ℂ` の `star`（`star ⟨x, y⟩ = ⟨x, -y⟩`。具体版 `complex_star_mk` で受ける）である。
- 本文はこの主張を、`exp_of_real_symmetric_is_real_symmetric`（`n → n`。Lean の具体版は `TensorPow M` で述べる）、
  `iH_is_real_symmetric`・`V_plus_is_positive_definite`・`W_is_real_symmetric_positive_definite` で引き、Lean の使う側はどれも
  `Mat(2^M, ℂ)` の行列（Lean の `TensorPow M`。添字は多重添字の集合 `Conf M`）に当てる。
  `real_symmetric_isHermitian_tensorPow` は、`ν^{-1}`（Lean の `σ : Fin n → Conf M`、`exists_inverse_of_kronecker_numbering`）で番号へ移した
  `Fin n` の行列 `A'_{ik} := A_{ν^{-1}(i)ν^{-1}(k)}` が実対称であることを確かめ、上の版を当てて得る（Lean だけの段。
  成分の書き換えは `matrix_conf_conjTranspose_apply`・`matrix_conf_isHermitian_iff`）。

必要十分版は `Ising2D/NecSuf/HermitianOfStarFixedSymmetricEntries.lean`、
具体版をその特殊化として得るのは `ClaimRealSymmetricMatrixIsHermitianFromNecSuf.lean`。
-/
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.DefinitionComplexConjugate
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealNegationOfZeroIsZero
import Ising2D.MathematicalTools.TraceConjugateTransposeAndPositiveDefiniteness.DefinitionRealSymmetricComplexMatrix
import Ising2D.MathematicalTools.TraceConjugateTransposeAndPositiveDefiniteness.DefinitionConjugateTransposeAndHermitian
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.DefinitionMatrixOperationsOverMultiIndices

namespace Ising2D

open Matrix

/-- **人手 `complex_conjugate_of_real_inclusion`**: `r ∈ ℝ` について `\overline{r_ℂ} = r_ℂ`。 -/
theorem complex_conjugate_of_real_inclusion (r : ℝ) : star (r : ℂ) = (r : ℂ) :=
  calc star (r : ℂ)
      = star (⟨r, 0⟩ : ℂ) := rfl                                            -- `inclusion_rr_to_cc`
    _ = ⟨r, -0⟩ := complex_star_mk _ _                                            -- `def_complex_conjugate`
    _ = ⟨r, 0⟩ := by rw [real_negation_of_zero_is_zero]                     -- `real_negation_of_zero_is_zero`
    _ = (r : ℂ) := rfl                                                      -- `inclusion_rr_to_cc`

/-- **人手 `real_symmetric_matrix_is_hermitian`**: 実対称な `A ∈ Mat(n,ℂ)` はエルミートである。 -/
theorem real_symmetric_isHermitian {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ) (hA : MatrixIsRealSymmetric A) :
    A.IsHermitian := by
  obtain ⟨hreal, hT⟩ := hA
  apply (matrix_fin_isHermitian_iff A).2                                    -- エルミートの条件 `A^* = A`（`def_hermitian_positive_definite`）
  ext k l
  obtain ⟨r, hr⟩ := hreal l k                                               -- `def_matrix_with_real_entries`（`p → l`, `q → k`）で `A_{lk} = r_ℂ` の `r` を取る
  calc Aᴴ k l
      = star (A l k) := matrix_fin_conjTranspose_apply A k l                -- `def_hermitian_positive_definite` の共役転置
    _ = star (r : ℂ) := by rw [hr]                                          -- `r` の取り方 `A_{lk} = r_ℂ`
    _ = (r : ℂ) := complex_conjugate_of_real_inclusion r                    -- `complex_conjugate_of_real_inclusion`
    _ = A l k := hr.symm                                                    -- `r` の取り方 `A_{lk} = r_ℂ`
    _ = Aᵀ k l := (matrix_transpose_apply A k l).symm                       -- `def_matrix_transpose`（`p → k`, `q → l`）
    _ = A k l := by rw [hT]                                                 -- `A^⊤ = A`（`def_real_symmetric_complex_matrix`）

/-- **`real_symmetric_matrix_is_hermitian` の `Mat(2^M, ℂ)` の版**（Lean だけの段。冒頭の説明を見よ）。 -/
theorem real_symmetric_isHermitian_tensorPow {M : ℕ} (A : TensorPow M) (hA : MatrixIsRealSymmetric A) :
    A.IsHermitian := by
  obtain ⟨n, σ, hord, hσ⟩ := exists_inverse_of_kronecker_numbering M
  let A' : Matrix (Fin n) (Fin n) ℂ := fun i k => A (σ i) (σ k)
  have hA' : MatrixIsRealSymmetric A' := by
    refine ⟨fun i k => hA.1 (σ i) (σ k), ?_⟩
    ext i k
    calc A'ᵀ i k
        = A (σ k) (σ i) := matrix_transpose_apply A' i k                    -- `def_matrix_transpose`
      _ = Aᵀ (σ i) (σ k) := rfl                                             -- `def_matrix_transpose`（`Conf M` の添字）
      _ = A (σ i) (σ k) := by rw [hA.2]                                     -- `A^⊤ = A`
  have hH' := (matrix_fin_isHermitian_iff A').1 (real_symmetric_isHermitian A' hA')
                                                                            -- 上の版（`n → n`（`ν` の番号の個数）, `A → A'`）
  apply (matrix_conf_isHermitian_iff A).2                                   -- エルミートの条件 `A^* = A`
  ext I K
  obtain ⟨s, hs⟩ := hord I
  obtain ⟨t, ht⟩ := hord K
  have hI : σ s = I := kronecker_numbering_injective _ _ (by rw [hσ, hs])    -- `σ` の全射（`hord` と `ν` の単射から）
  have hK : σ t = K := kronecker_numbering_injective _ _ (by rw [hσ, ht])
  subst hI hK
  calc Aᴴ (σ s) (σ t)
      = star (A (σ t) (σ s)) := matrix_conf_conjTranspose_apply A _ _       -- `def_hermitian_positive_definite` の共役転置
    _ = A'ᴴ s t := (matrix_fin_conjTranspose_apply A' s t).symm             -- 同じ（`Fin n` の添字）
    _ = A' s t := by rw [hH']                                               -- 上の版の結論
    _ = A (σ s) (σ t) := rfl                                                -- `A'` の取り方

end Ising2D
