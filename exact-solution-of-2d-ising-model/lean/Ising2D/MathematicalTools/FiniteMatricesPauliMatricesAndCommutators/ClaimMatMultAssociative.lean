/-
# 行列の積の結合律（**具体版**）

対応する人手証明のラベル: `mat_mult_associative`
（`structured-latex/content/002_linear_space_general.ts` の `linear_space_general_claim_mat_mult_associative`）。

## 人手証明との対応

* 成分の鎖の 8 行は、`mat_mult_associative_apply` の `calc` の 8 段と 1 対 1 である。
  成分の式との接点は `matrix_mul_apply_sum`（`mat_mult`）である。
* `ℂ` の分配律を有限和の項の数だけ繰り返す 2 行は `Finset.sum_mul`・`Finset.mul_sum` を各項へ当てる段、
  `ℂ` の積の結合律の行は `mul_assoc`、和の順序の入れ替えの行は `Finset.sum_comm` で出す
  （どれも `complex_numbers_form_a_field` の和・積の法則）。
* 右の因子が数ベクトルの場合（`q = 1`）の `mat_mult_associative_mulVec` は、数ベクトル `v` を `def_complex_number_vectors` の
  `p` 行 1 列の行列 `vecToColumn v` として、成分の鎖 `mat_mult_associative_apply` を引く。
* 人手の `m, n, p, q ∈ ℤ_{≥1}` に対し、Lean は `ℕ` で `0` も許す（成分が無いだけで、主張はそのまま成り立つ）。

**必要十分版**: `Ising2D/NecSuf/MatMulAssoc.lean`。具体版をその系として導くのは `ClaimMatMultAssociativeFromNecSuf.lean`。
-/
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimIdentityAndScalarMultipleInMatrixProduct

namespace Ising2D

open Matrix

/-- **`mat_mult_associative`** の成分の鎖: `((AB)C)_{ik} = (A(BC))_{ik}`。 -/
theorem mat_mult_associative_apply {m n p q : ℕ} (A : Matrix (Fin m) (Fin n) ℂ)
    (B : Matrix (Fin n) (Fin p) ℂ) (C : Matrix (Fin p) (Fin q) ℂ) (i : Fin m) (k : Fin q) :
    ((A * B) * C) i k = (A * (B * C)) i k :=
  calc ((A * B) * C) i k
      = ∑ l, (A * B) i l * C l k := matrix_mul_apply_sum _ _ _ _              -- `mat_mult`
    _ = ∑ l, (∑ j, A i j * B j l) * C l k := by
        simp only [matrix_mul_apply_sum A B]                                  -- `mat_mult` を `(AB)_{il}` へ
    _ = ∑ l, ∑ j, (A i j * B j l) * C l k :=
        Finset.sum_congr rfl fun _ _ => Finset.sum_mul _ _ _                  -- `ℂ` の分配律を有限和の項の数だけ繰り返す
    _ = ∑ l, ∑ j, A i j * (B j l * C l k) := by
        simp only [mul_assoc]                                                 -- `ℂ` の積の結合律
    _ = ∑ j, ∑ l, A i j * (B j l * C l k) := Finset.sum_comm                  -- 有限個の項の和の順序の入れ替え
    _ = ∑ j, A i j * ∑ l, B j l * C l k :=
        Finset.sum_congr rfl fun _ _ => (Finset.mul_sum _ _ _).symm           -- `ℂ` の分配律を有限和の項の数だけ繰り返す
    _ = ∑ j, A i j * (B * C) j k := by
        simp only [matrix_mul_apply_sum B C]                                  -- `mat_mult` を `(BC)_{jk}` へ
    _ = (A * (B * C)) i k := (matrix_mul_apply_sum _ _ _ _).symm              -- `mat_mult`

/-- **`mat_mult_associative`**: `(AB)C = A(BC)`。 -/
theorem mat_mult_associative {m n p q : ℕ} (A : Matrix (Fin m) (Fin n) ℂ)
    (B : Matrix (Fin n) (Fin p) ℂ) (C : Matrix (Fin p) (Fin q) ℂ) :
    (A * B) * C = A * (B * C) :=
  Matrix.ext (mat_mult_associative_apply A B C)   -- 全ての成分が一致する

/-- **`mat_mult_associative`**（`q = 1`。右の因子が数ベクトル）: `(AB)v = A(Bv)`。 -/
theorem mat_mult_associative_mulVec {m n p : ℕ} (A : Matrix (Fin m) (Fin n) ℂ)
    (B : Matrix (Fin n) (Fin p) ℂ) (v : Fin p → ℂ) :
    (A * B) *ᵥ v = A *ᵥ (B *ᵥ v) := by
  funext i
  calc ((A * B) *ᵥ v) i
      = ((A * B) * vecToColumn v) i 0 := rfl                                   -- `def_complex_number_vectors`
    _ = (A * (B * vecToColumn v)) i 0 := mat_mult_associative_apply A B (vecToColumn v) i 0  -- `mat_mult_associative`（`q → 1`）
    _ = (A *ᵥ (B *ᵥ v)) i := rfl                                               -- `def_complex_number_vectors`

end Ising2D
