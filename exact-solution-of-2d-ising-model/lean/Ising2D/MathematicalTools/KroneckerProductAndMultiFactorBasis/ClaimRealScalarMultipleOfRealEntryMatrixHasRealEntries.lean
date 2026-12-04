/-
# 成分がすべて実数の行列の実数倍は成分がすべて実数（具体版）

正本: `structured-latex/content/002_linear_space_general.ts`
（`linear_space_general_claim_real_scalar_multiple_of_real_entry_matrix_has_real_entries`、
ラベル **`real_scalar_multiple_of_real_entry_matrix_has_real_entries`**）

## 人手証明との対応

| 人手 | Lean |
| --- | --- |
| 準備: 任意の `p, q` と、仮定（`def_matrix_with_real_entries`）から `B_{pq} = s_ℂ` を満たす `s` | `intro p q` と `hB p q` の `obtain` |
| 成分の鎖の 3 行（`def_matrix_scalar_multiple` → `s` の取り方 → `real_inclusion_preserves_product`（`a → c`, `b → s`）） | `real_smul_hasRealEntries` の `calc` の 3 段 |
| `r := cs` と取れば `def_matrix_with_real_entries` の条件が成り立つ | `refine ⟨c * s, ?_⟩` |
| （人手に無い段）`Mat(2^M, ℂ)` の行列への適用 | `real_smul_hasRealEntries_tensorPow` |

- 人手の `Mat(m, n, ℂ)` は Lean の `Matrix (Fin m) (Fin n) ℂ`、成分の番号 `p ∈ {1, …, m}`・`q ∈ {1, …, n}` は `Fin m`・`Fin n` の元である。
  人手の `m, n ≥ 1` はどの段も使わないので置かない。
- 人手の `c_ℂ`（`inclusion_rr_to_cc`）は Lean の `(c : ℂ)`、スカラー倍 `c_ℂB` は `(c : ℂ) • B` である。
  `def_matrix_scalar_multiple` の段は、本文の定義と一致させた補題 `matrix_smul_apply` で引く。
- 本文はこの主張を、`difference_of_real_entry_matrices_has_real_entries` では一般の `Mat(m, n, ℂ)` で、ほかでは `Mat(2^M, ℂ)` の行列
  （Lean の `TensorPow M`。添字は多重添字の集合 `Conf M`）で引く。`real_smul_hasRealEntries_tensorPow` は、`ν^{-1}`（Lean の `σ : Fin n → Conf M`、`exists_inverse_of_kronecker_numbering`）で番号へ移した
  `Fin n` の行列 `B'_{ik} := B_{ν^{-1}(i)ν^{-1}(k)}` に上の版を当てて得る（Lean だけの段。成分の書き換えは `tensorPow_smul_apply`）。

必要十分版は `Ising2D/NecSuf/ScalarMultipleOfClosedEntries.lean`、具体版をその特殊化として得るのは
`ClaimRealScalarMultipleOfRealEntryMatrixFromNecSuf.lean` である。
-/
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.ClaimRealInclusionPreservesProduct
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.DefinitionMatrixWithRealEntries
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.DefinitionMatrixOperationsOverMultiIndices
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimIdentityScalarMultipleAndDifferenceOnVectors

namespace Ising2D

/-- **人手 `real_scalar_multiple_of_real_entry_matrix_has_real_entries`**: `B ∈ Mat(m,n,ℂ)` の成分がすべて実数なら、`c ∈ ℝ` について `c_ℂB` の成分もすべて実数。 -/
theorem real_smul_hasRealEntries {m n : ℕ} (c : ℝ) (B : Matrix (Fin m) (Fin n) ℂ)
    (hB : MatrixHasRealEntries B) : MatrixHasRealEntries ((c : ℂ) • B) := by
  intro p q
  obtain ⟨s, hs⟩ := hB p q                                                  -- 仮定（`def_matrix_with_real_entries`）から `s`
  refine ⟨c * s, ?_⟩                                                        -- `r := cs`
  calc ((c : ℂ) • B) p q
      = (c : ℂ) * B p q := matrix_smul_apply (c : ℂ) B p q                  -- `def_matrix_scalar_multiple`（`a → c_ℂ`, `A → B`, `i → p`, `j → q`）
    _ = (c : ℂ) * (s : ℂ) := by rw [hs]                                     -- `s` の取り方
    _ = ((c * s : ℝ) : ℂ) := real_inclusion_mul c s                         -- `real_inclusion_preserves_product`（`a → c`, `b → s`）

/-- **`real_scalar_multiple_of_real_entry_matrix_has_real_entries` の `Mat(2^M, ℂ)` の版**（Lean だけの段。冒頭の説明を見よ）。 -/
theorem real_smul_hasRealEntries_tensorPow {M : ℕ} (c : ℝ) (B : TensorPow M)
    (hB : MatrixHasRealEntries B) : MatrixHasRealEntries ((c : ℂ) • B) := by
  obtain ⟨n, σ, hord, hσ⟩ := exists_inverse_of_kronecker_numbering M
  let B' : Matrix (Fin n) (Fin n) ℂ := fun i k => B (σ i) (σ k)
  have hB' : MatrixHasRealEntries B' := fun i k => hB (σ i) (σ k)
  intro I K
  obtain ⟨s, hs⟩ := hord I
  obtain ⟨t, ht⟩ := hord K
  have hI : σ s = I := kronecker_numbering_injective _ _ (by rw [hσ, hs])    -- `σ` の全射（`hord` と `ν` の単射から）
  have hK : σ t = K := kronecker_numbering_injective _ _ (by rw [hσ, ht])
  subst hI hK
  obtain ⟨r, hr⟩ := real_smul_hasRealEntries c B' hB' s t                   -- 上の版（`m = n = 2^M`, `B → B'`）
  refine ⟨r, ?_⟩
  rw [tensorPow_smul_apply, ← hr, matrix_smul_apply]                        -- `def_matrix_scalar_multiple` の二つの書き方

end Ising2D
