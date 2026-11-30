/-
# スカラー倍を続けて施すことは積のスカラー倍に等しい（必要十分版）

具体版: `Ising2D/MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimScalarMultipleIsAssociative.lean`
（人手 `scalar_multiple_is_associative`）。具体版をこのファイルの系として導くのは
`Ising2D/MathematicalTools/FiniteMatricesPauliMatricesAndCommutators/ClaimScalarMultipleIsAssociativeFromNecSuf.lean`。

| 具体版の段 | 必要十分版 |
| --- | --- |
| `scalar_multiple_is_associative_apply`（スカラー倍の定義 2 回 → `ℂ` の積の結合律 → スカラー倍の定義） | `smul_smul_matrix_apply'`（スカラー倍の定義 2 回 → `a • (b • x) = (ab) • x` → スカラー倍の定義） |
| `scalar_multiple_is_associative`（全ての成分が一致する） | `smul_smul_matrix'` |

## 何が効いているか / 効いていないか

- `a(bA) = (ab)A` に効くのは、係数一つについての同じ等式 `a • (b • x) = (a * b) • x`（仮定 `hm`）だけである。
  具体版ではスカラー倍が `ℂ` の積で、`hm` は `ℂ` の積の結合律である。
  スカラーと係数が同じ集合であること、スカラーの積の単位元・可換律、係数の加法は効いていない。
- 行列の添字の集合は任意で、有限であることは効いていない。複素数であること、体であることは効いていない。
-/
import Mathlib.Data.Matrix.Basic

namespace Ising2D.NecSuf

open Matrix

variable {ι κ : Type*}

/-- **`(a(bA))_{ij} = ((ab)A)_{ij}`**（具体版 `scalar_multiple_is_associative_apply`）。 -/
theorem smul_smul_matrix_apply' {α R : Type*} [Mul α] [SMul α R]
    (hm : ∀ (a b : α) (x : R), a • (b • x) = (a * b) • x) (a b : α) (A : Matrix ι κ R) (i : ι) (j : κ) :
    (a • (b • A)) i j = ((a * b) • A) i j :=
  calc (a • (b • A)) i j
      = a • (b • A) i j := rfl              -- スカラー倍の定義
    _ = a • (b • A i j) := rfl              -- スカラー倍の定義
    _ = (a * b) • A i j := hm _ _ _          -- `a • (b • x) = (ab) • x`
    _ = ((a * b) • A) i j := rfl            -- スカラー倍の定義

/-- **`a(bA) = (ab)A`**（具体版 `scalar_multiple_is_associative`）。 -/
theorem smul_smul_matrix' {α R : Type*} [Mul α] [SMul α R]
    (hm : ∀ (a b : α) (x : R), a • (b • x) = (a * b) • x) (a b : α) (A : Matrix ι κ R) :
    a • (b • A) = (a * b) • A :=
  Matrix.ext (smul_smul_matrix_apply' hm a b A)   -- 行列の等号は成分ごと

end Ising2D.NecSuf
