/-
# 可逆元の積の逆元の 2 本の鎖（`def_invertible_elements_of_R` (ii)、`Mat(2^M, ℂ)` の具体版）

正本: `structured-latex/content/008_TV1_hatZ_hatY_part1.ts`

* `TV1_hatZ_hatY_009_definition_invertible_elements`（ラベル **`def_invertible_elements_of_R`**）の (ii) の証明の
  2 本の 6 行の鎖を、人手の `R = Mat(2^M, ℂ)` のとおり `TensorPow M`（添字 `Conf M`）について書いたもの

`DefinitionInvertibleElementsProduct.lean` の具体版は添字 `Fin n` の行列について述べてあり、`Conf M` の行列には当てはまらない。
右単位元の段は `identity_matrix_is_right_unit_of_mat_mult` の `Mat(2^M, ℂ)` の具体版 `mul_identity_matrix_tensorPow` を引く。

## 人手証明との対応

| 人手 | Lean |
| --- | --- |
| (ii) の 1 本目の鎖 `(g_1g_2)h = I`（`h := g_2^{-1}g_1^{-1}`。代入・`mat_mult_associative` 2 回・`g_2g_2^{-1} = I`・`identity_matrix_is_right_unit_of_mat_mult`・`g_1g_1^{-1} = I`） | `invertible_product_right_inverse_tensorPow` の `calc` の 6 段 |
| (ii) の 2 本目の鎖 `h(g_1g_2) = I`（代入・`mat_mult_associative` 2 回・`g_1^{-1}g_1 = I`・`identity_matrix_is_right_unit_of_mat_mult`・`g_2^{-1}g_2 = I`） | `invertible_product_left_inverse_tensorPow` の `calc` の 6 段 |

- `mat_mult_associative` は具体版が無く、mathlib の `Matrix.mul_assoc` を引く（`DefinitionInvertibleElementsProduct.lean` と同じ）。
-/
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimIdentityAndScalarMultipleInTensorPowProduct

namespace Ising2D

variable {M : ℕ}

/-- **人手 `def_invertible_elements_of_R` (ii) の 1 本目の鎖**（`R = Mat(2^M, ℂ)`）: `g_1h_1 = I`、`g_2h_2 = I` なら
`(g_1g_2)(h_2h_1) = I`（`h_1 = g_1^{-1}`、`h_2 = g_2^{-1}`、`h := g_2^{-1}g_1^{-1}`）。 -/
theorem invertible_product_right_inverse_tensorPow {g1 g2 h1 h2 : TensorPow M}
    (hg1 : g1 * h1 = 1) (hg2 : g2 * h2 = 1) :
    (g1 * g2) * (h2 * h1) = 1 :=
  calc (g1 * g2) * (h2 * h1)
      = (g1 * g2) * (h2 * h1) := rfl                                -- `h = g_2^{-1}g_1^{-1}` の代入
    _ = ((g1 * g2) * h2) * h1 := (Matrix.mul_assoc _ _ _).symm      -- `mat_mult_associative`
    _ = (g1 * (g2 * h2)) * h1 := by rw [Matrix.mul_assoc g1 g2 h2]  -- `mat_mult_associative`
    _ = (g1 * 1) * h1 := by rw [hg2]                                -- `g_2g_2^{-1} = I`
    _ = g1 * h1 := by rw [mul_identity_matrix_tensorPow]            -- `identity_matrix_is_right_unit_of_mat_mult`
    _ = 1 := hg1                                                    -- `g_1g_1^{-1} = I`

/-- **人手 `def_invertible_elements_of_R` (ii) の 2 本目の鎖**（`R = Mat(2^M, ℂ)`）: `h_1g_1 = I`、`h_2g_2 = I` なら
`(h_2h_1)(g_1g_2) = I`。 -/
theorem invertible_product_left_inverse_tensorPow {g1 g2 h1 h2 : TensorPow M}
    (hh1 : h1 * g1 = 1) (hh2 : h2 * g2 = 1) :
    (h2 * h1) * (g1 * g2) = 1 :=
  calc (h2 * h1) * (g1 * g2)
      = (h2 * h1) * (g1 * g2) := rfl                                -- `h = g_2^{-1}g_1^{-1}` の代入
    _ = ((h2 * h1) * g1) * g2 := (Matrix.mul_assoc _ _ _).symm      -- `mat_mult_associative`
    _ = (h2 * (h1 * g1)) * g2 := by rw [Matrix.mul_assoc h2 h1 g1]  -- `mat_mult_associative`
    _ = (h2 * 1) * g2 := by rw [hh1]                                -- `g_1^{-1}g_1 = I`
    _ = h2 * g2 := by rw [mul_identity_matrix_tensorPow]            -- `identity_matrix_is_right_unit_of_mat_mult`
    _ = 1 := hh2                                                    -- `g_2^{-1}g_2 = I`

end Ising2D
