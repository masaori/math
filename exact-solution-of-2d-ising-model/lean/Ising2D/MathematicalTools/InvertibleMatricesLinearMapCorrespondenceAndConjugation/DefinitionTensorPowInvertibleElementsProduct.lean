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

- 上の 2 本の鎖の `mat_mult_associative` は mathlib の `Matrix.mul_assoc` を引く（`DefinitionInvertibleElementsProduct.lean` と同じ）。
  下の一致の補題の鎖は `TensorPow M` での具体版 `mat_mult_associative_tensorPow` を引く。

## 本文の `R^×` と Lean の単元の一致（`tensorPow_units_correspond_to_invertible_elements`）

本文の「`g ∈ R` が可逆」は「`gh = I` かつ `hg = I` となる `h ∈ R` がある」で、`R^×` はそのような `g` の全体、
`g^{-1}` はその `h`（ただ 1 つに定まる）である。Lean の単元 `(TensorPow M)ˣ` の元は、値 `g`・逆元 `h`・二つの等式の組
`⟨g, h, gh = I, hg = I⟩` で、値を取る写像 `u ↦ ↑u` で本文の `R^×` へ移す。補題は、この写像が `R^×` の上への全単射であることを
三つに分けて述べる: 単元の値は可逆である（像が `R^×` に入る）、可逆な `g` とその `h` の組の値は `g` である（全射）、
値の等しい単元は等しい（単射）。単射の証明の中の `h_1 = h_2` は、本文の逆元の一意性の鎖の 5 行と 1 対 1 である
（`identity_matrix_is_right_unit_of_mat_mult`・`gh_2 = I` の代入・`mat_mult_associative`・`h_1g = I` の代入・
`identity_matrix_is_left_unit_of_mat_mult`）。
四つ目は Lean の「`g` が可逆」`IsUnit g`（`g` を値に持つ単元がある）と本文の「`gh = I` かつ `hg = I` となる `h ∈ R` がある」の同値で、
(→) は一つ目、(←) は二つ目から従う。
-/
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimIdentityAndScalarMultipleInTensorPowProduct
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowMatMultAssociative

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

/-- **一致の補題（本文 `def_invertible_elements_of_R` の `R^×`、`R = Mat(2^M, ℂ)`）**: 値を取る写像
`(TensorPow M)ˣ → R^×, u ↦ ↑u` は全単射であり（(1)〜(3)）、Lean の `IsUnit` は本文の「可逆」と同値である（(4)）。(1) 単元の値 `↑u` は可逆（`↑u h = I` かつ `h ↑u = I` となる `h` がある）。
(2) 可逆な `g` と `gh = I`・`hg = I` を満たす `h` の組 `⟨g, h, _, _⟩` の値は `g`。(3) 値の等しい単元は等しい
（逆元が本文の逆元の一意性の鎖で一致するので、組の四つの成分が一致する）。(4) Lean の `IsUnit g`（`g` を値に持つ単元がある）は
本文の「`g` が可逆」と同値（(→) は (1)、(←) は (2) の組 `⟨g, h, gh = I, hg = I⟩`）。 -/
theorem tensorPow_units_correspond_to_invertible_elements :
    (∀ u : (TensorPow M)ˣ, ∃ h : TensorPow M, (u : TensorPow M) * h = 1 ∧ h * (u : TensorPow M) = 1) ∧
    (∀ (g h : TensorPow M) (hgh : g * h = 1) (hhg : h * g = 1),
      ((⟨g, h, hgh, hhg⟩ : (TensorPow M)ˣ) : TensorPow M) = g) ∧
    (∀ u v : (TensorPow M)ˣ, (u : TensorPow M) = (v : TensorPow M) → u = v) ∧
    (∀ g : TensorPow M, IsUnit g ↔ ∃ h : TensorPow M, g * h = 1 ∧ h * g = 1) := by
  -- (1): 単元 `u` の値 `↑u` は、`h := ↑u⁻¹` で可逆の定義を満たす
  have h1 : ∀ u : (TensorPow M)ˣ, ∃ h : TensorPow M, (u : TensorPow M) * h = 1 ∧ h * (u : TensorPow M) = 1 :=
    fun u => ⟨((u⁻¹ : (TensorPow M)ˣ) : TensorPow M), u.mul_inv, u.inv_mul⟩
  -- (2): 組 `⟨g, h, gh = I, hg = I⟩` の値は `g`
  have h2 : ∀ (g h : TensorPow M) (hgh : g * h = 1) (hhg : h * g = 1),
      ((⟨g, h, hgh, hhg⟩ : (TensorPow M)ˣ) : TensorPow M) = g := fun _ _ _ _ => rfl
  -- (4): `IsUnit g` から (1)、可逆の定義から (2) の組
  have h4 : ∀ g : TensorPow M, IsUnit g ↔ ∃ h : TensorPow M, g * h = 1 ∧ h * g = 1 := by
    intro g
    constructor
    · rintro ⟨u, rfl⟩
      exact h1 u
    · rintro ⟨h, hgh, hhg⟩
      exact ⟨⟨g, h, hgh, hhg⟩, h2 g h hgh hhg⟩
  refine ⟨h1, h2, fun u v huv => ?_, h4⟩
  -- 本文の逆元の一意性: `g := ↑u = ↑v`、`h_1 := ↑u⁻¹`、`h_2 := ↑v⁻¹` は `gh_1 = h_1g = I`・`gh_2 = h_2g = I` を満たす
  have hgh2 : (u : TensorPow M) * ((v⁻¹ : (TensorPow M)ˣ) : TensorPow M) = 1 := by
    rw [huv]; exact v.mul_inv
  have hinv : ((u⁻¹ : (TensorPow M)ˣ) : TensorPow M) = ((v⁻¹ : (TensorPow M)ˣ) : TensorPow M) :=
    calc ((u⁻¹ : (TensorPow M)ˣ) : TensorPow M)
        = ((u⁻¹ : (TensorPow M)ˣ) : TensorPow M) * (1 : TensorPow M) :=
          (mul_identity_matrix_tensorPow _).symm                      -- `identity_matrix_is_right_unit_of_mat_mult`
      _ = ((u⁻¹ : (TensorPow M)ˣ) : TensorPow M)
            * ((u : TensorPow M) * ((v⁻¹ : (TensorPow M)ˣ) : TensorPow M)) := by
          rw [hgh2]                                                   -- `gh_2 = I` の代入
      _ = (((u⁻¹ : (TensorPow M)ˣ) : TensorPow M) * (u : TensorPow M))
            * ((v⁻¹ : (TensorPow M)ˣ) : TensorPow M) :=
          (mat_mult_associative_tensorPow _ _ _).symm                 -- `mat_mult_associative`
      _ = (1 : TensorPow M) * ((v⁻¹ : (TensorPow M)ˣ) : TensorPow M) := by
          rw [u.inv_mul]                                              -- `h_1g = I` の代入
      _ = ((v⁻¹ : (TensorPow M)ˣ) : TensorPow M) :=
          identity_matrix_mul_tensorPow _                             -- `identity_matrix_is_left_unit_of_mat_mult`
  -- 組の四つの成分（値・逆元・二つの等式）が一致するので、単元は等しい
  rcases u with ⟨gu, hu, hu1, hu2⟩
  rcases v with ⟨gv, hv, hv1, hv2⟩
  change gu = gv at huv
  change hu = hv at hinv
  subst huv
  subst hinv
  rfl

end Ising2D
