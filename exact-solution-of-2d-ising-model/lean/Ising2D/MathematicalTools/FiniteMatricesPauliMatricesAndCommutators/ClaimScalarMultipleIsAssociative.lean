/-
# スカラー倍を続けて施すことは積のスカラー倍に等しい（**具体版**）

対応する人手証明のラベル: `scalar_multiple_is_associative`
（`structured-latex/content/002_linear_space_general.ts` の `linear_space_general_claim_scalar_multiple_is_associative`）。

**必要十分版**: `Ising2D/NecSuf/SmulSmulMatrix.lean`。具体版をその系として導くのは
`ClaimScalarMultipleIsAssociativeFromNecSuf.lean`。

## 人手証明との対応

* 成分の鎖の 4 行は `scalar_multiple_is_associative_apply` の `calc` の 4 段と 1 対 1 である。
  1・2・4 行目は `matrix_smul_apply`（`def_matrix_scalar_multiple`）、3 行目の「`ℂ` の積の結合律」
  （`complex_numbers_form_a_field`）は、主張から取り出した `complex_numbers_form_a_field_mul_assoc`。
* 最後の「全ての成分が一致する」は `Matrix.ext`。
* 人手の `m, n ∈ ℤ_{≥1}` に対し、Lean は `ℕ` で `0` も許す（成分が無いだけで、主張はそのまま成り立つ）。
-/
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimComplexNumbersFormAField
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimIdentityScalarMultipleAndDifferenceOnVectors

namespace Ising2D

open Matrix

/-- **`scalar_multiple_is_associative`** の成分の鎖: `(a(bA))_{ij} = ((ab)A)_{ij}`。 -/
theorem scalar_multiple_is_associative_apply {m n : ℕ} (a b : ℂ) (A : Matrix (Fin m) (Fin n) ℂ)
    (i : Fin m) (j : Fin n) : (a • (b • A)) i j = ((a * b) • A) i j :=
  calc (a • (b • A)) i j
      = a * (b • A) i j := matrix_smul_apply _ _ _ _              -- `def_matrix_scalar_multiple`
    _ = a * (b * A i j) := by rw [matrix_smul_apply]              -- `def_matrix_scalar_multiple`
    _ = (a * b) * A i j := (complex_numbers_form_a_field_mul_assoc _ _ _).symm                 -- `ℂ` の積の結合律（`complex_numbers_form_a_field`）
    _ = ((a * b) • A) i j := (matrix_smul_apply _ _ _ _).symm     -- `def_matrix_scalar_multiple`

/-- **`scalar_multiple_is_associative`**: `a(bA) = (ab)A`。 -/
theorem scalar_multiple_is_associative {m n : ℕ} (a b : ℂ) (A : Matrix (Fin m) (Fin n) ℂ) :
    a • (b • A) = (a * b) • A :=
  Matrix.ext (scalar_multiple_is_associative_apply a b A)   -- 全ての成分が一致する

end Ising2D
