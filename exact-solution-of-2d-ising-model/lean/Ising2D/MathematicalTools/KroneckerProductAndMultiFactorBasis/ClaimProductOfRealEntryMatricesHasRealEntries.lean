/-
# 成分がすべて実数の行列の積は成分がすべて実数（具体版）

正本: `structured-latex/content/002_linear_space_general.ts`
（`linear_space_general_claim_product_of_real_entry_matrices_has_real_entries`、ラベル **`product_of_real_entry_matrices_has_real_entries`**）

## 人手証明との対応

| 人手 | Lean |
| --- | --- |
| 準備: 任意の `i, k` と、仮定（`def_matrix_with_real_entries`）から各 `j` について `A_{ij} = (s_j)_ℂ`・`B_{jk} = (t_j)_ℂ` を満たす `s_j, t_j ∈ ℝ` | `intro i k` と `hA i j`・`hB j k` の `choose` |
| 成分の鎖の 1 行目（`mat_mult`） | `calc` の 1 段目 |
| 2 行目（`s_j, t_j` の取り方） | 2 段目 |
| 3 行目（`real_inclusion_preserves_product`（`a → s_j`, `b → t_j`）を `n` 個の項へ同時に適用） | 3 段目（`real_inclusion_mul` を各項へ） |
| 4 行目（`real_inclusion_preserves_finite_sum`（`m → n`, `r_j → s_jt_j`）） | 4 段目 |
| `Σ_j s_jt_j ∈ ℝ`（`def_finite_sum_of_real_numbers`）で、`i, k` は任意なので `def_matrix_with_real_entries` の条件が成り立つ | `refine ⟨∑ j, s j * t j, ?_⟩` |
| （人手に無い段）`Mat(2^M, ℂ)` の行列への適用 | `matrix_mul_hasRealEntries_tensorPow` |

- 人手の `Mat(m, n, ℂ)`・`Mat(n, p, ℂ)` は Lean の `Matrix (Fin m) (Fin n) ℂ`・`Matrix (Fin n) (Fin p) ℂ` で、成分の番号は `Fin m`・`Fin n`・`Fin p` の元である。
  人手の `n ≥ 1` は `Nonempty (Fin n)` である。これは人手の 4 行目が引く `real_inclusion_preserves_finite_sum`（`m → n`）の前提 `m ≥ 1` に当たる
  （必要十分版でもこの仮定が効く。`NecSuf/ProductOfClosedEntries.lean` の冒頭）。具体版 `real_inclusion_of_finite_sum_fintype` もこの仮定を使う。
  `m, p ≥ 1` はどの段も使わないので置かない。
- 1 段目の `mat_mult` は、本文の定義と一致させた補題 `matrix_mul_apply_sum` で引く。
- 4 段目の `real_inclusion_preserves_finite_sum` は具体版 `real_inclusion_of_finite_sum_fintype` を引く。
- 本文はこの主張を、`real_matrix_of_real_entry_matrix_preserves_product`・`real_matrix_of_real_entry_matrix_preserves_power` では一般の
  `Mat(m, n, ℂ)` で、ほかでは `Mat(2^M, ℂ)` の行列（Lean の `TensorPow M`。
  添字は多重添字の集合 `Conf M`）で引く。`matrix_mul_hasRealEntries_tensorPow` は、`ν^{-1}`（Lean の `σ : Fin n → Conf M`、
  `exists_inverse_of_kronecker_numbering`）で番号へ移した `Fin n` の行列 `A'_{ik} := A_{ν^{-1}(i)ν^{-1}(k)}`・`B'_{ik} := B_{ν^{-1}(i)ν^{-1}(k)}` に
  上の版を当てて得る（Lean だけの段。成分の書き換えは `tensorPow_mul_apply_eq_mat_mult`）。

必要十分版は `Ising2D/NecSuf/ProductOfClosedEntries.lean`、具体版をその特殊化として得るのは
`ClaimProductOfRealEntryMatricesFromNecSuf.lean` である。
-/
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.DefinitionMatrixWithRealEntries
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.ClaimRealInclusionPreservesFiniteSum
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.ClaimRealInclusionPreservesProduct
import Mathlib.Data.Complex.BigOperators
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.DefinitionMatrixOperationsOverMultiIndices
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimIdentityAndScalarMultipleInMatrixProduct

namespace Ising2D

/-- **人手 `product_of_real_entry_matrices_has_real_entries`**: `A ∈ Mat(m,n,ℂ)`・`B ∈ Mat(n,p,ℂ)`（`n ≥ 1`）の成分がすべて実数なら、`AB` の成分もすべて実数。 -/
theorem matrix_mul_hasRealEntries {m n p : ℕ} [Nonempty (Fin n)]
    (A : Matrix (Fin m) (Fin n) ℂ) (B : Matrix (Fin n) (Fin p) ℂ)
    (hA : MatrixHasRealEntries A) (hB : MatrixHasRealEntries B) : MatrixHasRealEntries (A * B) := by
  intro i k
  choose s hs using fun j => hA i j                                         -- 仮定（`def_matrix_with_real_entries`）から各 `j` の `s_j`
  choose t ht using fun j => hB j k                                         -- 仮定（`def_matrix_with_real_entries`）から各 `j` の `t_j`
  refine ⟨∑ j, s j * t j, ?_⟩                                               -- `Σ_j s_jt_j ∈ ℝ`（`def_finite_sum_of_real_numbers`）
  calc (A * B) i k
      = ∑ j, A i j * B j k := matrix_mul_apply_sum A B i k                  -- `mat_mult`
    _ = ∑ j, (s j : ℂ) * (t j : ℂ) :=
        Finset.sum_congr rfl fun j _ => by rw [hs j, ht j]                  -- `s_j, t_j` の取り方
    _ = ∑ j, ((s j * t j : ℝ) : ℂ) :=
        Finset.sum_congr rfl fun j _ => real_inclusion_mul (s j) (t j)      -- `real_inclusion_preserves_product`（`a → s_j`, `b → t_j`）を `n` 個の項へ同時に適用
    _ = ((∑ j, s j * t j : ℝ) : ℂ) :=
        real_inclusion_of_finite_sum_fintype _                              -- `real_inclusion_preserves_finite_sum`（`m → n`, `r_j → s_jt_j`）

/-- **`product_of_real_entry_matrices_has_real_entries` の `Mat(2^M, ℂ)` の版**（Lean だけの段。冒頭の説明を見よ）。 -/
theorem matrix_mul_hasRealEntries_tensorPow {M : ℕ} (A B : TensorPow M)
    (hA : MatrixHasRealEntries A) (hB : MatrixHasRealEntries B) : MatrixHasRealEntries (A * B) := by
  obtain ⟨n, σ, hord, hσ⟩ := exists_inverse_of_kronecker_numbering M
  haveI : Nonempty (Fin n) := ⟨(hord (Classical.arbitrary (Conf M))).choose⟩
  let A' : Matrix (Fin n) (Fin n) ℂ := fun i k => A (σ i) (σ k)
  let B' : Matrix (Fin n) (Fin n) ℂ := fun i k => B (σ i) (σ k)
  have hA' : MatrixHasRealEntries A' := fun i k => hA (σ i) (σ k)
  have hB' : MatrixHasRealEntries B' := fun i k => hB (σ i) (σ k)
  intro I K
  obtain ⟨s, hs⟩ := hord I
  obtain ⟨t, ht⟩ := hord K
  have hI : σ s = I := kronecker_numbering_injective _ _ (by rw [hσ, hs])    -- `σ` の全射（`hord` と `ν` の単射から）
  have hK : σ t = K := kronecker_numbering_injective _ _ (by rw [hσ, ht])
  subst hI hK
  obtain ⟨r, hr⟩ := matrix_mul_hasRealEntries A' B' hA' hB' s t            -- 上の版（`m = n = p = 2^M`, `A → A'`, `B → B'`）
  refine ⟨r, ?_⟩
  rw [tensorPow_mul_apply_eq_mat_mult M n hord σ hσ A B s t, ← hr, matrix_mul_apply_sum]
                                                                            -- `mat_mult` の二つの書き方

end Ising2D
