/-
# エルミート行列の実数倍はエルミート（具体版）

正本: `structured-latex/content/009_eigenvalues_of_V.ts`
の `eigenvalues_of_V_claim_real_multiple_of_hermitian_is_hermitian`（ラベル **`real_multiple_of_hermitian_is_hermitian`**）。

## 人手証明との対応

| 人手 | Lean |
| --- | --- |
| 成分の鎖の 7 行（共役転置の定義 → `def_matrix_scalar_multiple` → `complex_conjugate_of_product` → `complex_conjugate_of_real_inclusion` → 共役転置の定義 → `A^* = A` → `def_matrix_scalar_multiple`） | `real_multiple_isHermitian` の `calc` の 7 段 |
| すべての成分が等しいので `(α_ℂA)^* = α_ℂA` | `matrix_fin_isHermitian_iff` と `Matrix.ext` |
| （人手に無い段）`Mat(2^M, ℂ)` の行列への適用 | `real_multiple_isHermitian_tensorPow` |

- 人手の `Mat(n, ℂ)` は Lean の `Matrix (Fin n) (Fin n) ℂ` で、添字 `k, l ∈ {1, …, n}` は `Fin n` の元である。
  人手の `n ≥ 1` はどの段も使わないので置かない。
- 人手の共役転置とエルミート（`def_hermitian_positive_definite`）は、本文の定義と一致させた補題 `matrix_fin_conjTranspose_apply`・
  `matrix_fin_isHermitian_iff` で、行列のスカラー倍（`def_matrix_scalar_multiple`）は `matrix_smul_apply` で引く。
- `complex_conjugate_of_product` は、具体版 `complex_conjugate_of_product_eq`
  （`MathematicalTools/SetNotationAndComplexCartesianArithmetic/ClaimComplexConjugateOfSumProductDifference.lean`）を引く。
- 本文はこの主張を、`positive_real_multiple_preserves_positive_definite`・`exp_hermitian_is_positive_definite` では一般の `Mat(n, ℂ)` で、
  `V_plus_is_positive_definite`・`W_is_real_symmetric_positive_definite` の Step 2 では `Mat(2^M, ℂ)` の行列（Lean の `TensorPow M`。
  添字は多重添字の集合 `Conf M`）で引く。`real_multiple_isHermitian_tensorPow` は、
  `ν^{-1}`（Lean の `σ : Fin n → Conf M`、`exists_inverse_of_kronecker_numbering`）で番号へ移した `Fin n` の行列
  `A'_{ik} := A_{ν^{-1}(i)ν^{-1}(k)}` がエルミートであることを確かめ、上の版を当てて得る（Lean だけの段。成分の書き換えは
  `matrix_conf_conjTranspose_apply`・`matrix_conf_isHermitian_iff`・`tensorPow_smul_apply`）。

必要十分版は `Ising2D/NecSuf/StarFixedScalarMultipleOfHermitian.lean`、
具体版をその特殊化として得るのは `ClaimRealMultipleOfHermitianIsHermitianFromNecSuf.lean`。
-/
import Ising2D.MathematicalTools.TraceConjugateTransposeAndPositiveDefiniteness.ClaimRealSymmetricMatrixIsHermitian
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimComplexConjugateOfSumProductDifferenceStarForm

namespace Ising2D

open Matrix

/-- **人手 `real_multiple_of_hermitian_is_hermitian`**: `α ∈ ℝ` と `A^* = A` を満たす `A ∈ Mat(n,ℂ)` について `(α_ℂA)^* = α_ℂA`。 -/
theorem real_multiple_isHermitian {n : ℕ} (α : ℝ) {A : Matrix (Fin n) (Fin n) ℂ} (hA : A.IsHermitian) :
    ((α : ℂ) • A).IsHermitian := by
  have hA' : Aᴴ = A := (matrix_fin_isHermitian_iff A).1 hA                  -- 仮定 `A^* = A`（`def_hermitian_positive_definite`）
  apply (matrix_fin_isHermitian_iff _).2                                    -- エルミートの条件（`def_hermitian_positive_definite`）
  ext k l
  calc ((α : ℂ) • A)ᴴ k l
      = star (((α : ℂ) • A) l k) := matrix_fin_conjTranspose_apply _ k l    -- `def_hermitian_positive_definite` の共役転置
    _ = star ((α : ℂ) * A l k) := by rw [matrix_smul_apply]                 -- `def_matrix_scalar_multiple`
    _ = star (α : ℂ) * star (A l k) := complex_conjugate_of_product_eq _ _       -- `complex_conjugate_of_product`
    _ = (α : ℂ) * star (A l k) := by rw [complex_conjugate_of_real_inclusion] -- `complex_conjugate_of_real_inclusion`
    _ = (α : ℂ) * Aᴴ k l := by rw [matrix_fin_conjTranspose_apply]          -- `def_hermitian_positive_definite` の共役転置
    _ = (α : ℂ) * A k l := by rw [hA']                                      -- `A^* = A`
    _ = ((α : ℂ) • A) k l := (matrix_smul_apply _ A k l).symm               -- `def_matrix_scalar_multiple`

/-- **`real_multiple_of_hermitian_is_hermitian` の `Mat(2^M, ℂ)` の版**（Lean だけの段。冒頭の説明を見よ）。 -/
theorem real_multiple_isHermitian_tensorPow {M : ℕ} (α : ℝ) {A : TensorPow M} (hA : A.IsHermitian) :
    ((α : ℂ) • A).IsHermitian := by
  obtain ⟨n, σ, hord, hσ⟩ := exists_inverse_of_kronecker_numbering M
  have hAc : Aᴴ = A := (matrix_conf_isHermitian_iff A).1 hA
  let A' : Matrix (Fin n) (Fin n) ℂ := fun i k => A (σ i) (σ k)
  have hA' : A'.IsHermitian := by
    apply (matrix_fin_isHermitian_iff A').2
    ext i k
    calc A'ᴴ i k
        = star (A (σ k) (σ i)) := matrix_fin_conjTranspose_apply A' i k     -- `def_hermitian_positive_definite` の共役転置
      _ = Aᴴ (σ i) (σ k) := (matrix_conf_conjTranspose_apply A _ _).symm    -- 同じ（`Conf M` の添字）
      _ = A (σ i) (σ k) := by rw [hAc]                                      -- `A^* = A`
  have hH' := (matrix_fin_isHermitian_iff _).1 (real_multiple_isHermitian α hA')
                                                                            -- 上の版（`n → 2^M`, `A → A'`）
  apply (matrix_conf_isHermitian_iff _).2                                   -- エルミートの条件
  ext I K
  obtain ⟨s, hs⟩ := hord I
  obtain ⟨t, ht⟩ := hord K
  have hI : σ s = I := kronecker_numbering_injective _ _ (by rw [hσ, hs])    -- `σ` の全射（`hord` と `ν` の単射から）
  have hK : σ t = K := kronecker_numbering_injective _ _ (by rw [hσ, ht])
  subst hI hK
  calc ((α : ℂ) • A)ᴴ (σ s) (σ t)
      = star (((α : ℂ) • A) (σ t) (σ s)) := matrix_conf_conjTranspose_apply _ _ _
                                                                            -- `def_hermitian_positive_definite` の共役転置
    _ = star ((α : ℂ) * A' t s) := by rw [tensorPow_smul_apply]             -- `def_matrix_scalar_multiple`（`Conf M` の添字）と `A'` の取り方
    _ = star (((α : ℂ) • A') t s) := by rw [matrix_smul_apply]              -- `def_matrix_scalar_multiple`（`Fin n` の添字）
    _ = ((α : ℂ) • A')ᴴ s t := (matrix_fin_conjTranspose_apply _ s t).symm  -- 同じ（`Fin n` の添字）
    _ = ((α : ℂ) • A') s t := by rw [hH']                                   -- 上の版の結論
    _ = (α : ℂ) * A (σ s) (σ t) := matrix_smul_apply _ A' s t               -- `def_matrix_scalar_multiple` と `A'` の取り方
    _ = ((α : ℂ) • A) (σ s) (σ t) := (tensorPow_smul_apply _ A _ _).symm    -- `def_matrix_scalar_multiple`（`Conf M` の添字）

end Ising2D
