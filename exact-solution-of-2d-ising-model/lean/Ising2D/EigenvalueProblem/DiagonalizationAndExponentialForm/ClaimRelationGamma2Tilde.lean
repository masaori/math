/-
# `γ_2(-θ~_μ) = -\overline{γ_2(θ~_μ)}` とその帰結（**具体版**）

対応する人手証明のラベル: `relation_of_gamma_2_theta_tilde`
（`structured-latex/content/eigenvalue_problem_diagonalization_and_exponential_form.ts` の
`Athetatilde_003_claim_relation_of_gamma2`）

**必要十分版**: `Ising2D/NecSuf/NegConjPair.lean`
（`Ising2D.NecSuf.mul_of_eq_neg_conj` / `sq_absOf_eq_neg_mul` / `sq_I_mul_absOf_eq_mul`）。
具体版は人手の鎖どおりに示し、必要十分版の特殊化としての導出は `ClaimRelationGamma2TildeFromNecSuf.lean` に置く
（このファイルは必要十分版を import しない）。

## 形式化の方針

* (1) は既存の `Ising2D.gamma2_neg_eq_neg_conj`（`EigenvalueProblem/ReductionToATheta/DefinitionThetaGamma.lean`）
  そのままである（人手証明も「008 章 `relation_of_gamma_2` と同じ計算で、
  `θ` が実数でありさえすれば成り立つ」と書いている）。
* 人手証明の `|γ_2(θ~_μ)|` は `Ising2D.absGamma2 K θ := √(normSq(γ_2(θ)))` として置く
  （`Complex.normSq` は既存ファイルで使われている API）。
* **(3)(4)(5) の複素平方根 `√` は形式化しない。** 人手証明は `arg^{[0,2π)}` 分岐の
  一価写像 `def_sqrt_cc` を導入して `√(-γ_2γ_2(-θ)) = |γ_2|`、`√(γ_2γ_2(-θ)) = i|γ_2|` と
  書くが、後段（固有値・固有ベクトル・対角化）が使うのはこの 2 つの値の**2 乗が何か**だけである。
  そこで `RoutesNotAdopted/IntegerMomentum/ClaimEigenvectorsAndDiagonalizationOfATheta.lean` と同じ方針で
  `(|γ_2|)^2 = -γ_2γ_2(-θ)`（`sq_absGamma2`）と `(i|γ_2|)^2 = γ_2γ_2(-θ)`（`sq_I_absGamma2`）
  として述べる。分岐の選択は「`|γ_2|` と `-|γ_2|` のどちらを取るか」に還元され、
  人手証明が `arg^{[0,2π)}` で固定しているのは非負の方である。
  (3)（偏角が `π`）は `def_sqrt_cc` を経由するための中間段階なので、
  この方針では対応物が不要になる。積が負の実数であることは (2) で述べている。
* (2) の狭義の負は、人手の `0 < |γ_2(θ)|^2` の 3 行の鎖と `-|γ_2(θ)|^2 < 0` の 2 行の鎖を
  `absGamma2_thetaTilde_sq_pos`・`neg_absGamma2_thetaTilde_sq_neg` の `calc` と 1 対 1 に置く。
  人手の二乗は `def_power_of_real_number` の冪（`m = 2`）で、Lean の `r ^ 2`（`Monoid.npow`）である。
  積 `|γ_2||γ_2|` との行き来は `square_of_real_number_is_product` を右辺から左辺へ引く。
  必要十分版は `NecSuf.sq_pos_of_pos_chain`・`NecSuf.neg_neg_of_pos_chain`（`NecSuf/NegConjPair.lean`）、
  具体版をその系として導くのは `ClaimRelationGamma2TildeFromNecSuf.lean`。
-/
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimComplexNumbersFormAField
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealNegationOfZeroIsZero
import Ising2D.EigenvalueProblem.DiagonalizationAndExponentialForm.ClaimGamma2TildeNonzero
import Ising2D.MathematicalTools.TrigonometricEstimatesFiniteSumsAndIntegrals.ClaimSquareOfRealNumberIsProduct
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealZeroTimesIsZero
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.DefinitionComplexNegationAndDifference
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.ClaimRealInclusionPreservesProduct

namespace Ising2D

variable (K : IsingConst) (θ : ℝ)

/-- 人手証明の `|γ_2(θ)|`。 -/
noncomputable def absGamma2 : ℝ := Real.sqrt (Complex.normSq (gamma2 K θ))

/-- `|γ_2(θ)| ≥ 0`。 -/
theorem absGamma2_nonneg : 0 ≤ absGamma2 K θ := Real.sqrt_nonneg _

/-- `|γ_2(θ)|^2 = normSq(γ_2(θ))`。 -/
theorem absGamma2_sq : absGamma2 K θ ^ 2 = Complex.normSq (gamma2 K θ) :=
  Real.sq_sqrt (Complex.normSq_nonneg _)

/-- **人手証明 (1)**: `γ_2(-θ~_μ) = -\overline{γ_2(θ~_μ)}`（既存の定理の特殊化）。 -/
theorem gamma2_neg_thetaTilde_eq (M : ℕ) (μ : ℤ) :
    gamma2 K (-thetaTilde M μ) = -star (gamma2 K (thetaTilde M μ)) :=
  gamma2_neg_eq_neg_conj K (thetaTilde M μ)

/-- **人手証明 (2) の等式**: `γ_2(θ)γ_2(-θ) = (-|γ_2(θ)|^2)_ℂ`（右辺は実数 `-|γ_2(θ)|^2` の像。人手の (2) と同じ形）。
人手の (2) の 9 行の鎖に 1 段ずつ対応する。`complex_numbers_form_a_field`（積の結合律・可換律）は、主張から取り出した
`complex_numbers_form_a_field_mul_assoc`・`complex_numbers_form_a_field_mul_comm` を当てる。
`complex_conjugate_times_self` は本文に具体版の宣言が無く、
`Complex.normSq_eq_conj_mul_self`（`absGamma2_sq` で `normSq` を `|γ_2(θ)|^2` に戻す）で受け取る。
必要十分版 `NecSuf.mul_of_eq_neg_conj` の特殊化としての導出は `ClaimRelationGamma2TildeFromNecSuf.lean` に置く。 -/
theorem gamma2_mul_gamma2_neg_eq_neg_absSq :
    gamma2 K θ * gamma2 K (-θ) = ((-(absGamma2 K θ ^ 2) : ℝ) : ℂ) :=
  calc gamma2 K θ * gamma2 K (-θ)
      = gamma2 K θ * (-star (gamma2 K θ)) := by
        rw [gamma2_neg_eq_neg_conj K θ]                                      -- (1)
    _ = gamma2 K θ * (((-1 : ℝ) : ℂ) * star (gamma2 K θ)) := by
        rw [complex_neg_eq_ofReal_neg_one_mul (star (gamma2 K θ))]           -- `multiply_by_minus_one`
    _ = (gamma2 K θ * ((-1 : ℝ) : ℂ)) * star (gamma2 K θ) :=
        (complex_numbers_form_a_field_mul_assoc _ _ _).symm                                               -- `complex_numbers_form_a_field` の積の結合律
    _ = (((-1 : ℝ) : ℂ) * gamma2 K θ) * star (gamma2 K θ) := by
        rw [complex_numbers_form_a_field_mul_comm (gamma2 K θ) ((-1 : ℝ) : ℂ)]                            -- `complex_numbers_form_a_field` の積の可換律
    _ = ((-1 : ℝ) : ℂ) * (gamma2 K θ * star (gamma2 K θ)) :=
        complex_numbers_form_a_field_mul_assoc _ _ _                                                      -- `complex_numbers_form_a_field` の積の結合律
    _ = ((-1 : ℝ) : ℂ) * (star (gamma2 K θ) * gamma2 K θ) := by
        rw [complex_numbers_form_a_field_mul_comm (gamma2 K θ) (star (gamma2 K θ))]                       -- `complex_numbers_form_a_field` の積の可換律
    _ = ((-1 : ℝ) : ℂ) * ((absGamma2 K θ ^ 2 : ℝ) : ℂ) := by
        rw [absGamma2_sq K θ, Complex.normSq_eq_conj_mul_self]; rfl
          -- `complex_conjugate_times_self`。具体版の宣言が無いので、`absGamma2` の置き方から来る `absGamma2_sq`
          -- （`|γ_2(θ)|^2 = normSq(γ_2(θ))`）と mathlib の `Complex.normSq_eq_conj_mul_self` の 2 つで受ける
    _ = (((-1) * absGamma2 K θ ^ 2 : ℝ) : ℂ) :=
        real_inclusion_mul (-1) (absGamma2 K θ ^ 2)                          -- `real_inclusion_preserves_product`
    _ = ((-(absGamma2 K θ ^ 2) : ℝ) : ℂ) := by
        rw [neg_one_mul]                                                     -- ℝ で `(-1)a = -a`（`set_and_algebra_notation` の ℝ の体。`a → |γ_2(θ)|^2`）

/-- **人手証明 (4)**: `(|γ_2(θ)|)^2 = -γ_2(θ)γ_2(-θ)`（複素平方根を使わない形）。
右辺から始め、人手の (4) の最初の鎖 `-γ_2(θ)γ_2(-θ) = (-1_ℂ)(γ_2(θ)γ_2(-θ)) = (-1_ℂ)(-r)_ℂ = ((-1)(-r))_ℂ = (1·r)_ℂ = r_ℂ`
（`r := |γ_2(θ)|^2`）の 5 段に 1 段ずつ対応させ、最後に `r_ℂ = (|γ_2(θ)|_ℂ)^2` の 3 段（`square_of_real_number_is_product`・
`real_inclusion_preserves_product`・ℂ の冪 `w^2 = w·w`）で左辺へ着く。人手の (4) の残り（`r_ℂ` の複素平方根を `|γ_2(θ)|_ℂ` と求める段）は
平方根を形式化しないので無い（冒頭の「形式化の方針」）。`(-a)(-b) = ab`・`1·x = x` は `set_and_algebra_notation` の ℝ の体の性質。 -/
theorem sq_absGamma2 :
    ((absGamma2 K θ : ℝ) : ℂ) ^ 2 = -(gamma2 K θ * gamma2 K (-θ)) :=
  (calc -(gamma2 K θ * gamma2 K (-θ))
      = ((-1 : ℝ) : ℂ) * (gamma2 K θ * gamma2 K (-θ)) :=
        complex_neg_eq_ofReal_neg_one_mul _                                  -- `multiply_by_minus_one`
    _ = ((-1 : ℝ) : ℂ) * ((-(absGamma2 K θ ^ 2) : ℝ) : ℂ) := by
        rw [gamma2_mul_gamma2_neg_eq_neg_absSq K θ]                          -- (2)
    _ = (((-1) * (-(absGamma2 K θ ^ 2)) : ℝ) : ℂ) :=
        real_inclusion_mul _ _                                               -- `real_inclusion_preserves_product`
    _ = ((1 * absGamma2 K θ ^ 2 : ℝ) : ℂ) := by
        rw [neg_mul_neg]                                                     -- ℝ で `(-a)(-b) = ab`（`a → 1`, `b → r`）
    _ = ((absGamma2 K θ ^ 2 : ℝ) : ℂ) := by
        rw [one_mul]                                                         -- ℝ で `1·x = x`（`x → r`）
    _ = ((absGamma2 K θ * absGamma2 K θ : ℝ) : ℂ) := by
        rw [square_of_real_number_is_product]                                -- `square_of_real_number_is_product`（`r → |γ_2(θ)|`）
    _ = ((absGamma2 K θ : ℝ) : ℂ) * ((absGamma2 K θ : ℝ) : ℂ) :=
        (real_inclusion_mul _ _).symm                                        -- `real_inclusion_preserves_product` を右辺から左辺へ
    _ = ((absGamma2 K θ : ℝ) : ℂ) ^ 2 :=
        (sq _).symm).symm                                                    -- ℂ の冪 `w^2 = w·w` を右辺から左辺へ

/-- **人手証明 (5)**: `(i|γ_2(θ)|)^2 = γ_2(θ)γ_2(-θ)`（複素平方根を使わない形）。
本文の (5) は (2) で `γ_2(θ)γ_2(-θ)` を `(-r)_ℂ` に書き換え、その複素平方根を `i|γ_2(θ)|_ℂ` と求める鎖である。
平方根を形式化しないこの形は別の経路で、左辺を `i^2 (|γ_2(θ)|_ℂ)^2` に開き、`i^2 = (-1)_ℂ` と (4) で
`(-1)_ℂ(-(γ_2(θ)γ_2(-θ)))` にし、`multiply_by_minus_one` と ℂ で `-(-z) = z` で右辺へ着く。本文の鎖とは段が対応しない
（冒頭の「形式化の方針」）。`i^2 = -1` は本文に主張のブロックが無く（`def_imaginary_unit` の `i := (0,1)` と
`definition_of_cc` の積から従う）、mathlib の `Complex.I_sq` で受ける。 -/
theorem sq_I_absGamma2 :
    (Complex.I * ((absGamma2 K θ : ℝ) : ℂ)) ^ 2 = gamma2 K θ * gamma2 K (-θ) :=
  calc (Complex.I * ((absGamma2 K θ : ℝ) : ℂ)) ^ 2
      = Complex.I ^ 2 * ((absGamma2 K θ : ℝ) : ℂ) ^ 2 :=
        mul_pow _ _ 2                                                        -- ℂ の積の冪は冪の積（積の可換律）
    _ = ((-1 : ℝ) : ℂ) * ((absGamma2 K θ : ℝ) : ℂ) ^ 2 := by
        rw [Complex.I_sq, Complex.ofReal_neg, Complex.ofReal_one]
          -- `i^2 = -1`（mathlib の `Complex.I_sq`）と `(-1)_ℂ = -(1_ℂ)`（mathlib の `Complex.ofReal_neg`・`Complex.ofReal_one`。
          -- `1_ℂ = (1)_ℂ` は `inclusion_rr_to_cc` の具体版 `complex_one_eq_ofReal_one` と同じ事実）
    _ = ((-1 : ℝ) : ℂ) * (-(gamma2 K θ * gamma2 K (-θ))) := by
        rw [sq_absGamma2 K θ]                                                -- (4)
    _ = -(-(gamma2 K θ * gamma2 K (-θ))) :=
        (complex_neg_eq_ofReal_neg_one_mul _).symm                           -- `multiply_by_minus_one` を右辺から左辺へ
    _ = gamma2 K θ * gamma2 K (-θ) :=
        neg_neg _                                                            -- 本文の (5) には無い段。ℂ の体の性質 `-(-z) = z`（`complex_numbers_form_a_field`）を mathlib の `neg_neg` で受ける

/-- **人手証明 (4) の `|γ_2(θ)| > 0`**（人手はこれを (2) の狭義部分の前置きで示す）: `γ_2(θ) ≠ 0_ℂ` なら `|γ_2(θ)| > 0`。
人手の 3 段に 1 段ずつ対応させる。
1. `|γ_2(θ)| ∈ ℝ_{≥0}`（`def_abs_arg`）: `absGamma2_nonneg`。
2. `γ_2(θ) ≠ 0_ℂ` と `abs_basic_properties` (3)（`|z| = 0 ⟺ z = 0_ℂ`）より `|γ_2(θ)| ≠ 0`。Lean の `|·|` は `√(normSq ·)` なので、
   (3) の「`|z| = 0` なら `z = 0_ℂ`」は `Real.sqrt_eq_zero'`（`√t = 0 ⟺ t ≤ 0`）・`Complex.normSq_nonneg`・`Complex.normSq_eq_zero` で読む。
3. `≥ 0` かつ `≠ 0` なので `> 0`（ℝ の順序）。
必要十分版 `NecSuf.absOf_pos`（`NecSuf/NegConjPair.lean`）も同じ 3 段である。 -/
theorem absGamma2_pos_of_ne_zero (hga : gamma2 K θ ≠ 0) : 0 < absGamma2 K θ := by
  have h0 : 0 ≤ absGamma2 K θ := absGamma2_nonneg K θ        -- 段 1: `def_abs_arg`
  have hne : absGamma2 K θ ≠ 0 := by                          -- 段 2: `abs_basic_properties` (3)
    intro h
    apply hga
    have hle : Complex.normSq (gamma2 K θ) ≤ 0 := Real.sqrt_eq_zero'.1 h
    exact Complex.normSq_eq_zero.1 (le_antisymm hle (Complex.normSq_nonneg _))
  exact lt_of_le_of_ne h0 (Ne.symm hne)                       -- 段 3: ℝ の順序

/-- **人手証明 (4) の `|γ_2(θ~_μ)| > 0`**: `gamma_2_theta_tilde_nonzero` の `γ_2(θ~_μ) ≠ 0` に `absGamma2_pos_of_ne_zero` を当てる。 -/
theorem absGamma2_thetaTilde_pos (P : IsingParam) {M : ℕ} (hM : M ≠ 0) (μ : ℤ) :
    0 < absGamma2 P.const (thetaTilde M μ) :=
  absGamma2_pos_of_ne_zero P.const (thetaTilde M μ) (gamma2_thetaTilde_ne_zero P hM μ)

/-- **人手証明 (2) の狭義部分の第一の鎖**: `0 < |γ_2(θ~_μ)|^2`（人手の 3 行の鎖と 1 対 1 の `calc`）。 -/
theorem absGamma2_thetaTilde_sq_pos (P : IsingParam) {M : ℕ} (hM : M ≠ 0) (μ : ℤ) :
    0 < absGamma2 P.const (thetaTilde M μ) ^ 2 := by
  have h := absGamma2_thetaTilde_pos P hM μ
  calc (0 : ℝ)
      = 0 * absGamma2 P.const (thetaTilde M μ) :=
        (real_zero_times_is_zero (absGamma2 P.const (thetaTilde M μ))).symm
                          -- `real_zero_times_is_zero`（`x → |γ_2(θ)|`）を右辺から左辺へ
    _ < absGamma2 P.const (thetaTilde M μ) * absGamma2 P.const (thetaTilde M μ) :=
        mul_lt_mul_of_pos_right h h
                          -- `0 < |γ_2(θ)|` の両辺に正の実数 `|γ_2(θ)|` を掛ける
    _ = absGamma2 P.const (thetaTilde M μ) ^ 2 :=
        (square_of_real_number_is_product _).symm
                          -- `square_of_real_number_is_product`（`r → |γ_2(θ)|`）を右辺から左辺へ

/-- **人手証明 (2) の狭義部分の第二の鎖**: `-|γ_2(θ~_μ)|^2 < 0`（人手の 2 行の鎖と 1 対 1 の `calc`）。 -/
theorem neg_absGamma2_thetaTilde_sq_neg (P : IsingParam) {M : ℕ} (hM : M ≠ 0) (μ : ℤ) :
    -(absGamma2 P.const (thetaTilde M μ) ^ 2) < 0 :=
  calc -(absGamma2 P.const (thetaTilde M μ) ^ 2)
      < -0 := neg_lt_neg (absGamma2_thetaTilde_sq_pos P hM μ)
                          -- 直前の鎖の `0 < |γ_2(θ)|^2` の両辺の符号を反転すると向きが変わる
    _ = 0 := real_negation_of_zero_is_zero
                          -- `real_negation_of_zero_is_zero`

end Ising2D
