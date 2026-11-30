/-
# 半整数運動量のフェルミオン `ψ̌_μ`, `ψ̌_μ^†` の定義と、`γ_1, γ_2` の周期性

対応する人手証明（正本は `structured-latex/content/eigenvalue_problem_diagonalization_and_exponential_form.ts`）:

* `evenfermi_001_definition_check_fermi`（ラベル `def_check_fermi`）
* `evenfermi_002_claim_periodicity`（ラベル `periodicity_of_check_fermi`）

## 形式化の方針

* 人手の定義は行ベクトル記法 `(ψ̌_μ^†, ψ̌_μ) := (Ž_μ, Y̌_μ) P̌_μ` である。本ファイルは、
  人手が「すなわち」として与えている**明示式**

      ψ̌_μ^† := (-r/(2√M b)) Ž_μ + (1/(2√M)) Y̌_μ
      ψ̌_μ   := (+r/(2√M b)) Ž_μ + (1/(2√M)) Y̌_μ
      （a := γ_2(θ̃_μ), b := γ_2(-θ̃_μ), r := |a|）

  を定義として採用する。この式は 013 章（`Ž, Y̌`）と 008 章（`γ_1, γ_2`）だけで書けるので、
  `P̌_μ`（`checkPmat`、`ClaimEigenATildeDiag.lean`）を import せずに定義できる。
  行ベクトル記法との一致は `ClaimCommutationVPlusCheckPsi.lean` の `checkPsi_row_eq_rowMul_checkPmat` で確かめる。
* `r := |γ_2(θ̃_μ)|` は `Real.sqrt (Complex.normSq (γ_2(θ̃_μ)))` で表す。
  **008 章の `ψ` と違い、平方根の分枝を選ぶ仮定（`hbr`）が要らない**のはこのためである
  （人手 `anticommutator_of_check_psi` の Step 1 の指摘そのもの）。
  `r` は非負実数として一意に定まり、`(r : ℂ)^2 = -(γ_2(θ̃_μ)γ_2(-θ̃_μ))` が無条件に成り立つ
  （`checkR_sq`）。
* 人手の「定義が意味をもつ」段落は、係数の分母 `u := 2_ℂ s`・`d := u b` が `ℂ^×` に属することを
  `diagonalization_check_P_D` Step 1 から引く（Lean では `checkU_ne_zero`・`checkD_ne_zero`、`ClaimEigenATildeDiag.lean`。
  Lean の割り算は分母 `0` でも値を返すので、定義そのものに仮定は要らない）。`r > 0`（人手は `relation_of_gamma_2_theta_tilde` (4)。Lean は `absGamma2_pos_of_ne_zero`）を
  使う定理は、`γ_2(θ̃_μ) ≠ 0`（`gamma_2_theta_tilde_nonzero`）を仮定
  `hga : gamma2 K (thetaTilde M μ) ≠ 0` として受け取る（`checkR_pos`・`checkR_ne_zero`）。
  `gamma_2_theta_tilde_nonzero` の無条件版 `gamma2_thetaTilde_ne_zero` で `hga` を落とした版は `ClaimCheckFermiResultsUnconditional.lean` に置く。
  （`γ_2(-θ̃_μ) ≠ 0` は `gamma2_neg_eq_zero_iff` から従うので別に仮定しない。）
-/
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.DefinitionRealQuotient
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.DefinitionComplexConjugate
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.DefinitionComplexNumbers
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.DefinitionRealAndImaginaryParts
import Ising2D.EigenvalueProblem.ReductionToATheta.DefinitionThetaGamma
import Ising2D.EigenvalueProblem.DiagonalizationAndExponentialForm.ClaimGamma1LowerBound
import Ising2D.EigenvalueProblem.DiagonalizationAndExponentialForm.ClaimConjugateIndex
import Ising2D.EigenvalueProblem.DiagonalizationAndExponentialForm.ClaimRecoverZYFromCheckZY
import Ising2D.MathematicalTools.TrigonometricEstimatesFiniteSumsAndIntegrals.ClaimSquareOfRealNumberIsProduct
import Ising2D.MathematicalTools.TrigonometricEstimatesFiniteSumsAndIntegrals.DefinitionInclusionOfNaturalNumbersIntoComplexNumbers
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.DefinitionRealMatrixOfRealEntryMatrix
import Ising2D.EigenvalueProblem.DiagonalizationAndExponentialForm.ClaimRelationGamma2Tilde
import Ising2D.MathematicalTools.TrigonometricEstimatesFiniteSumsAndIntegrals.ClaimInclusionOfIntegersIntoRealNumbers
import Ising2D.MathematicalTools.TrigonometricEstimatesFiniteSumsAndIntegrals.ClaimSqrtOfPositiveRealIsPositive
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimDoubleNegationAndReversedDifferenceInCC
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimNegationInProductAndNegationPlusSelfInCC
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealTimesNegationIsNegationOfProduct
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealNegationOfSumIsSumOfNegations
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealMinusOneTimesIsNegation
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealDoubleNegation
import Ising2D.MathematicalTools.TrigonometricEstimatesFiniteSumsAndIntegrals.DefinitionSqrtOfNonnegativeReal

namespace Ising2D

variable {M : ℕ}

/-! ## `γ_1` の `2π` 周期性（人手 `periodicity_of_check_fermi` (1)）

`γ_2` 側（`gamma2_add_two_pi_mul_int`）は `DefinitionThetaGamma.lean` にある。 -/

/-- 人手 `periodicity_of_check_fermi` (1) の `γ_1` 側: `γ_1(θ + 2π k_ℝ) = γ_1(θ)`（人手の 3 行）。
人手の `γ_1` は ℝ の値なので、ℝ の `gamma1R` の上で書く。 -/
theorem gamma1R_add_two_pi_mul_int (K : IsingConst) (θ : ℝ) (k : ℤ) :
    gamma1R K (θ + 2 * Real.pi * (k : ℝ)) = gamma1R K θ :=
  calc gamma1R K (θ + 2 * Real.pi * (k : ℝ))
      = K.c1 * K.c2star - K.s1 * K.s2star * Real.cos (θ + 2 * Real.pi * (k : ℝ)) := by
        rw [gamma1R]                              -- 1 行目: `def_gamma1_gamma2_of_theta` を `θ + 2π k_ℝ` に適用
    _ = K.c1 * K.c2star - K.s1 * K.s2star * Real.cos θ := by
        rw [real_cos_add_two_pi_mul_int θ k]      -- 2 行目: `cos` の `2π` 周期性を `n = k` で
    _ = gamma1R K θ := by
        rw [gamma1R]                              -- 3 行目: `def_gamma1_gamma2_of_theta`

/-- 人手 `periodicity_of_check_fermi` (2) の第一の鎖: `θ̃_{μ+kM} = θ̃_μ + 2π k_ℝ`（人手の 17 行）。

人手の `(M_col)_ℝ` は `M_col ∈ ℤ` の `ι_{ℤ→ℝ}` による像である。`thetaTilde` の定義の分母は名前を付けた写像の像
`((inclusionNNtoZZ M : ℤ) : ℝ)` だが、この鎖は主張の添字 `μ + k * M` に合わせて `((M : ℤ) : ℝ)` で書く
（分母と、分子の `(kM_col)_ℝ` から 3 行目で分ける因子の両方）。定義を開く 1 行目と 13 行目で、分母の像を
`inclusionNNtoZZ_eq_natCast` により Lean の `Nat.cast` へ移す（Lean だけの段）。
人手の `2π` は 1 つの実数で、Lean の `2 * Real.pi` に当たる。9 行目の分配律が作る形は `2π(k_ℝ(M_col)_ℝ)` である。
人手 `def_real_difference`（`y − z := y + (−z)`）は mathlib の `sub_eq_add_neg`、
人手 `def_real_quotient`（`y/z := y z^{-1}`）は具体版 `real_div_eq_mul_inv`、その乗法の逆元（`z z^{-1} = 1_ℝ`）は
`real_mul_inv_cancel` で受ける（どちらも分母 `(M_col)_ℝ ≠ 0_ℝ` を渡す）。 -/
theorem thetaTilde_add_int_mul (M : ℕ) (hM : M ≠ 0) (μ k : ℤ) :
    thetaTilde M (μ + k * M) = thetaTilde M μ + 2 * Real.pi * (k : ℝ) := by
  have hM' : ((M : ℤ) : ℝ) ≠ 0 := Int.cast_ne_zero.2 (Int.natCast_ne_zero.2 hM)
  calc thetaTilde M (μ + k * M)
      = 2 * Real.pi * (((μ + k * M : ℤ) : ℝ) - 1 / 2) / ((M : ℤ) : ℝ) := by
        rw [thetaTilde, inclusionNNtoZZ_eq_natCast]   -- Lean だけの段: 分母の像 `ι_{ℕ→ℤ}(M)` を、この鎖の Lean の `Nat.cast` へ移す
                                                  -- 1 行目: `θ̃` の定義を `μ+kM_col` で（`antiperiodic_exp_sum`）
    _ = 2 * Real.pi * (((μ : ℝ) + ((k * M : ℤ) : ℝ)) - 1 / 2) / ((M : ℤ) : ℝ) := by
        rw [inclusion_zz_to_rr_preserves_sum μ (k * M)]
                                                  -- 2 行目: `inclusion_zz_to_rr_preserves_sum`（`a → μ`, `b → kM_col`）
    _ = 2 * Real.pi * (((μ : ℝ) + (k : ℝ) * ((M : ℤ) : ℝ)) - 1 / 2) / ((M : ℤ) : ℝ) := by
        rw [inclusion_zz_to_rr_preserves_product k M]
                                                  -- 3 行目: `inclusion_zz_to_rr_preserves_product`（`a → k`, `b → M_col`）
    _ = 2 * Real.pi * (((k : ℝ) * ((M : ℤ) : ℝ) + (μ : ℝ)) - 1 / 2) / ((M : ℤ) : ℝ) := by
        rw [add_comm (μ : ℝ) ((k : ℝ) * ((M : ℤ) : ℝ))]
                                                  -- 4 行目: ℝ の加法の交換律 `p + q = q + p`（`p → μ_ℝ`, `q → k_ℝ(M_col)_ℝ`。`set_and_algebra_notation`）
    _ = 2 * Real.pi * (((k : ℝ) * ((M : ℤ) : ℝ) + (μ : ℝ)) + (-(1 / 2))) / ((M : ℤ) : ℝ) := by
        rw [sub_eq_add_neg ((k : ℝ) * ((M : ℤ) : ℝ) + (μ : ℝ)) (1 / 2)]
                                                  -- 5 行目: `def_real_difference`（`y → k_ℝ(M_col)_ℝ + μ_ℝ`, `z → 1/2`）
    _ = 2 * Real.pi * ((k : ℝ) * ((M : ℤ) : ℝ) + ((μ : ℝ) + (-(1 / 2)))) / ((M : ℤ) : ℝ) := by
        rw [add_assoc ((k : ℝ) * ((M : ℤ) : ℝ)) (μ : ℝ) (-(1 / 2))]
                                                  -- 6 行目: ℝ の加法の結合律 `(p + q) + s = p + (q + s)`（`p → k_ℝ(M_col)_ℝ`, `q → μ_ℝ`, `s → -1/2`。`set_and_algebra_notation`）
    _ = 2 * Real.pi * ((k : ℝ) * ((M : ℤ) : ℝ) + ((μ : ℝ) - 1 / 2)) / ((M : ℤ) : ℝ) := by
        rw [← sub_eq_add_neg (μ : ℝ) (1 / 2)]     -- 7 行目: `def_real_difference`（`y → μ_ℝ`, `z → 1/2`）を右辺から左辺へ
    _ = 2 * Real.pi * (((μ : ℝ) - 1 / 2) + (k : ℝ) * ((M : ℤ) : ℝ)) / ((M : ℤ) : ℝ) := by
        rw [add_comm ((k : ℝ) * ((M : ℤ) : ℝ)) ((μ : ℝ) - 1 / 2)]
                                                  -- 8 行目: ℝ の加法の交換律 `p + q = q + p`（`p → k_ℝ(M_col)_ℝ`, `q → μ_ℝ - 1/2`。`set_and_algebra_notation`）
    _ = (2 * Real.pi * ((μ : ℝ) - 1 / 2) + 2 * Real.pi * ((k : ℝ) * ((M : ℤ) : ℝ))) / ((M : ℤ) : ℝ) := by
        rw [mul_add]                              -- 9 行目: ℝ の分配律
    _ = (2 * Real.pi * ((μ : ℝ) - 1 / 2) + 2 * Real.pi * ((k : ℝ) * ((M : ℤ) : ℝ))) * ((M : ℤ) : ℝ)⁻¹ := by
        rw [real_div_eq_mul_inv (2 * Real.pi * ((μ : ℝ) - 1 / 2) + 2 * Real.pi * ((k : ℝ) * ((M : ℤ) : ℝ))) _ hM']
                                                  -- 10 行目: `def_real_quotient`
    _ = 2 * Real.pi * ((μ : ℝ) - 1 / 2) * ((M : ℤ) : ℝ)⁻¹
          + 2 * Real.pi * ((k : ℝ) * ((M : ℤ) : ℝ)) * ((M : ℤ) : ℝ)⁻¹ := by
        rw [add_mul]                              -- 11 行目: ℝ の右からの分配律
    _ = 2 * Real.pi * ((μ : ℝ) - 1 / 2) / ((M : ℤ) : ℝ)
          + 2 * Real.pi * ((k : ℝ) * ((M : ℤ) : ℝ)) * ((M : ℤ) : ℝ)⁻¹ := by
        rw [← real_div_eq_mul_inv (2 * Real.pi * ((μ : ℝ) - 1 / 2)) _ hM']
                                                  -- 12 行目: `def_real_quotient` を右辺から左辺へ
    _ = thetaTilde M μ + 2 * Real.pi * ((k : ℝ) * ((M : ℤ) : ℝ)) * ((M : ℤ) : ℝ)⁻¹ := by
        rw [thetaTilde, inclusionNNtoZZ_eq_natCast]   -- 分母の像を `Nat.cast` へ移す段は Lean だけ
                                                  -- 13 行目: `θ̃_μ` の定義（`antiperiodic_exp_sum`）
    _ = thetaTilde M μ + 2 * Real.pi * (k : ℝ) * ((M : ℤ) : ℝ) * ((M : ℤ) : ℝ)⁻¹ := by
        rw [← mul_assoc (2 * Real.pi) (k : ℝ)]   -- 14 行目: ℝ の乗法の結合律を右辺から左辺へ
    _ = thetaTilde M μ + 2 * Real.pi * (k : ℝ) * (((M : ℤ) : ℝ) * ((M : ℤ) : ℝ)⁻¹) := by
        rw [mul_assoc (2 * Real.pi * (k : ℝ))]   -- 15 行目: ℝ の乗法の結合律
    _ = thetaTilde M μ + 2 * Real.pi * (k : ℝ) * 1 := by
        rw [real_mul_inv_cancel _ hM']                -- 16 行目: `def_real_quotient` の乗法の逆元（`(M_col)_ℝ ≠ 0_ℝ`）
    _ = thetaTilde M μ + 2 * Real.pi * (k : ℝ) := by
        rw [mul_one]                              -- 17 行目: ℝ の乗法の単位元

/-- 人手 `periodicity_of_check_fermi` (2): `γ_1(θ̃_{μ+kM}) = γ_1(θ̃_μ)`（人手の 2 行。ℝ の値なので `gamma1R` の上で書く）。 -/
theorem gamma1R_thetaTilde_add_int_mul (K : IsingConst) (hM : M ≠ 0) (μ k : ℤ) :
    gamma1R K (thetaTilde M (μ + k * M)) = gamma1R K (thetaTilde M μ) :=
  calc gamma1R K (thetaTilde M (μ + k * M))
      = gamma1R K (thetaTilde M μ + 2 * Real.pi * (k : ℝ)) := by
        rw [thetaTilde_add_int_mul M hM]          -- 1 行目: 上の第一の鎖
    _ = gamma1R K (thetaTilde M μ) := gamma1R_add_two_pi_mul_int K (thetaTilde M μ) k
                                                  -- 2 行目: (1) を `θ = θ̃_μ` で

/-- 人手 `periodicity_of_check_fermi` (2): `γ_2(θ̃_{μ+kM}) = γ_2(θ̃_μ)`。 -/
theorem gamma2_thetaTilde_add_int_mul (K : IsingConst) (hM : M ≠ 0) (μ k : ℤ) :
    gamma2 K (thetaTilde M (μ + k * M)) = gamma2 K (thetaTilde M μ) := by
  rw [thetaTilde_add_int_mul M hM, gamma2_add_two_pi_mul_int]

/-- 人手 `periodicity_of_check_fermi` の準備の第二: `k ∈ ℤ` について `(-k)_ℝ = -k_ℝ`（人手の 7 行）。 -/
theorem periodicity_prep_int_cast_neg (k : ℤ) : ((-k : ℤ) : ℝ) = -(k : ℝ) :=
  calc ((-k : ℤ) : ℝ)
      = ((-k : ℤ) : ℝ) + 0 := (add_zero _).symm   -- 1 行目: `0_ℝ` は ℝ の和の単位元
    _ = ((-k : ℤ) : ℝ) + ((k : ℝ) + (-(k : ℝ))) := by
        rw [add_neg_cancel]                       -- 2 行目: ℝ の加法逆元 `k_ℝ + (-k_ℝ) = 0_ℝ`
    _ = (((-k : ℤ) : ℝ) + (k : ℝ)) + (-(k : ℝ)) := (add_assoc _ _ _).symm
                                                  -- 3 行目: ℝ の加法の結合律
    _ = (((-k + k : ℤ)) : ℝ) + (-(k : ℝ)) := by
        rw [inclusion_zz_to_rr_preserves_sum (-k) k]
                                                  -- 4 行目: `inclusion_zz_to_rr_preserves_sum`（`a → -k`, `b → k`）を右辺から左辺へ
    _ = ((0 : ℤ) : ℝ) + (-(k : ℝ)) := by
        rw [neg_add_cancel]                       -- 5 行目: ℤ で `(-k) + k = 0`
    _ = (0 : ℝ) + (-(k : ℝ)) := by
        rw [inclusion_zz_to_rr_zero_intCast]      -- 6 行目: `inclusion_zz_to_rr` の `ι(0_ℤ) := 0_ℝ`
    _ = -(k : ℝ) := zero_add _                    -- 7 行目: `0_ℝ` は ℝ の和の単位元

/-- 人手 `periodicity_of_check_fermi` (2) の第二の鎖: `-θ̃_{μ+kM} = (-θ̃_μ) + 2π(-k)_ℝ`（人手の 4 行）。 -/
theorem neg_thetaTilde_add_int_mul (M : ℕ) (hM : M ≠ 0) (μ k : ℤ) :
    -thetaTilde M (μ + k * M) = -thetaTilde M μ + 2 * Real.pi * ((-k : ℤ) : ℝ) :=
  calc -thetaTilde M (μ + k * M)
      = -(thetaTilde M μ + 2 * Real.pi * (k : ℝ)) := by
        rw [thetaTilde_add_int_mul M hM]          -- 1 行目: 上の鎖（`thetaTilde_add_int_mul`）
    _ = (-thetaTilde M μ) + (-(2 * Real.pi * (k : ℝ))) :=
        real_negation_of_sum_is_sum_of_negations _ _
                                                  -- 2 行目: `real_negation_of_sum_is_sum_of_negations`（`x → θ̃_μ`, `y → 2πk_ℝ`）
    _ = (-thetaTilde M μ) + 2 * Real.pi * (-(k : ℝ)) := by
        rw [real_times_negation_is_negation_of_product]
                                                  -- 3 行目: `real_times_negation_is_negation_of_product`（`x → 2π`, `t → k_ℝ`）を右辺から左辺へ
    _ = -thetaTilde M μ + 2 * Real.pi * ((-k : ℤ) : ℝ) := by
        rw [periodicity_prep_int_cast_neg]        -- 4 行目: 準備の第二

/-- 人手 `periodicity_of_check_fermi` (2): `γ_2(-θ̃_{μ+kM}) = γ_2(-θ̃_μ)`（人手の 2 行）。 -/
theorem gamma2_neg_thetaTilde_add_int_mul (K : IsingConst) (hM : M ≠ 0) (μ k : ℤ) :
    gamma2 K (-thetaTilde M (μ + k * M)) = gamma2 K (-thetaTilde M μ) :=
  calc gamma2 K (-thetaTilde M (μ + k * M))
      = gamma2 K (-thetaTilde M μ + 2 * Real.pi * ((-k : ℤ) : ℝ)) := by
        rw [neg_thetaTilde_add_int_mul M hM]      -- 1 行目: 上の第二の鎖
    _ = gamma2 K (-thetaTilde M μ) := gamma2_add_two_pi_mul_int K (-thetaTilde M μ) (-k)
                                                  -- 2 行目: (1) を `θ = -θ̃_μ`, `-k ∈ ℤ` で

/-! ## 共役添字 `M+1-μ`（人手 `periodicity_of_check_fermi` (3)） -/

/-- 人手 `periodicity_of_check_fermi` (3) の `θ̃_ν` の鎖（`ν := M+1-μ`）: `θ̃_ν = (-θ̃_μ) + 2π(1)_ℝ`（人手の 5 行）。 -/
theorem thetaTilde_conj_eq_neg_add_two_pi (hM : M ≠ 0) (μ : ℤ) :
    thetaTilde M ((M : ℤ) + 1 - μ) = -thetaTilde M μ + 2 * Real.pi * ((1 : ℤ) : ℝ) :=
  calc thetaTilde M ((M : ℤ) + 1 - μ)
      = 2 * Real.pi - thetaTilde M μ := thetaTilde_conj hM μ
                                                  -- 1 行目: `conjugate_index_of_check_Z_Y` (1)
    _ = 2 * Real.pi + (-thetaTilde M μ) := sub_eq_add_neg (2 * Real.pi) (thetaTilde M μ)
                                                  -- 2 行目: `def_real_difference`（`y → 2π`, `z → θ̃_μ`）
    _ = (-thetaTilde M μ) + 2 * Real.pi := add_comm (2 * Real.pi) (-thetaTilde M μ)
                                                  -- 3 行目: ℝ の加法の交換律 `p + q = q + p`（`p → 2π`, `q → -θ̃_μ`。`set_and_algebra_notation`）
    _ = (-thetaTilde M μ) + 2 * Real.pi * 1 := by
        rw [mul_one]                              -- 4 行目: ℝ の乗法の単位元 `p·1 = p`（`p → 2π`。`set_and_algebra_notation`）を右辺から左辺へ
    _ = -thetaTilde M μ + 2 * Real.pi * ((1 : ℤ) : ℝ) := by
        rw [inclusion_zz_to_rr_of_one_intCast]    -- 5 行目: `inclusion_zz_to_rr_of_one` を右辺から左辺へ

/-- 人手 `periodicity_of_check_fermi` (3) の `-θ̃_ν` の鎖: `-θ̃_ν = θ̃_μ + 2π(-1)_ℝ`（人手の 9 行）。 -/
theorem neg_thetaTilde_conj_eq_add_two_pi_neg_one (hM : M ≠ 0) (μ : ℤ) :
    -thetaTilde M ((M : ℤ) + 1 - μ) = thetaTilde M μ + 2 * Real.pi * ((-1 : ℤ) : ℝ) :=
  calc -thetaTilde M ((M : ℤ) + 1 - μ)
      = -(2 * Real.pi - thetaTilde M μ) := by
        rw [thetaTilde_conj hM μ]                 -- 1 行目: `conjugate_index_of_check_Z_Y` (1)
    _ = -(2 * Real.pi + (-thetaTilde M μ)) := by
        rw [sub_eq_add_neg (2 * Real.pi) (thetaTilde M μ)]
                                                  -- 2 行目: `def_real_difference`（`y → 2π`, `z → θ̃_μ`）
    _ = (-(2 * Real.pi)) + (-(-thetaTilde M μ)) :=
        real_negation_of_sum_is_sum_of_negations _ _
                                                  -- 3 行目: `real_negation_of_sum_is_sum_of_negations`（`x → 2π`, `y → -θ̃_μ`）
    _ = (-(2 * Real.pi)) + thetaTilde M μ := by
        rw [real_double_negation (thetaTilde M μ)]
                                                  -- 4 行目: `real_double_negation`（`a → θ̃_μ`）
    _ = thetaTilde M μ + (-(2 * Real.pi)) := add_comm _ _
                                                  -- 5 行目: ℝ の加法の交換律（`set_and_algebra_notation`）
    _ = thetaTilde M μ + (-1) * (2 * Real.pi) := by
        rw [real_minus_one_times_is_negation (2 * Real.pi)]
                                                  -- 6 行目: `real_minus_one_times_is_negation`（`a → 2π`）を右辺から左辺へ
    _ = thetaTilde M μ + 2 * Real.pi * (-1) := by
        rw [mul_comm (-1 : ℝ) (2 * Real.pi)]      -- 7 行目: ℝ の乗法の可換律（`set_and_algebra_notation`）
    _ = thetaTilde M μ + 2 * Real.pi * (-((1 : ℤ) : ℝ)) := by
        rw [inclusion_zz_to_rr_of_one_intCast]    -- 8 行目: `inclusion_zz_to_rr_of_one` を右辺から左辺へ
    _ = thetaTilde M μ + 2 * Real.pi * ((-1 : ℤ) : ℝ) := by
        rw [periodicity_prep_int_cast_neg 1]      -- 9 行目: 準備の第二を `k = 1` で

/-- 人手 `periodicity_of_check_fermi` (3): `γ_2(θ̃_{M+1-μ}) = γ_2(-θ̃_μ)`（人手の 2 行）。 -/
theorem gamma2_thetaTilde_conj (K : IsingConst) (hM : M ≠ 0) (μ : ℤ) :
    gamma2 K (thetaTilde M ((M : ℤ) + 1 - μ)) = gamma2 K (-thetaTilde M μ) :=
  calc gamma2 K (thetaTilde M ((M : ℤ) + 1 - μ))
      = gamma2 K (-thetaTilde M μ + 2 * Real.pi * ((1 : ℤ) : ℝ)) := by
        rw [thetaTilde_conj_eq_neg_add_two_pi hM] -- 1 行目: 上の `θ̃_ν` の鎖
    _ = gamma2 K (-thetaTilde M μ) := gamma2_add_two_pi_mul_int K (-thetaTilde M μ) 1
                                                  -- 2 行目: (1) を `θ = -θ̃_μ`, `k = 1` で

/-- 人手 `periodicity_of_check_fermi` (3): `γ_2(-θ̃_{M+1-μ}) = γ_2(θ̃_μ)`（人手の 2 行）。 -/
theorem gamma2_neg_thetaTilde_conj (K : IsingConst) (hM : M ≠ 0) (μ : ℤ) :
    gamma2 K (-thetaTilde M ((M : ℤ) + 1 - μ)) = gamma2 K (thetaTilde M μ) :=
  calc gamma2 K (-thetaTilde M ((M : ℤ) + 1 - μ))
      = gamma2 K (thetaTilde M μ + 2 * Real.pi * ((-1 : ℤ) : ℝ)) := by
        rw [neg_thetaTilde_conj_eq_add_two_pi_neg_one hM]
                                                  -- 1 行目: 上の `-θ̃_ν` の鎖
    _ = gamma2 K (thetaTilde M μ) := gamma2_add_two_pi_mul_int K (thetaTilde M μ) (-1)
                                                  -- 2 行目: (1) を `θ = θ̃_μ`, `k = -1` で

/-- 人手 `periodicity_of_check_fermi` の準備の第三: `x ∈ ℝ` について ℝ の等式 `cos(-x) = cos x`。
人手は `cos_of_negated_real`（`θ → x`。具体版 `real_inclusion_cos_neg`）で `(cos(-x))_ℂ = (cos x)_ℂ` を得て、
`inclusion_rr_to_cc_is_injective`（`a → cos(-x)`, `b → cos x`）を当てる。 -/
theorem periodicity_prep_cos_neg (x : ℝ) : Real.cos (-x) = Real.cos x :=
  inclusion_rr_to_cc_is_injective (real_inclusion_cos_neg x)

/-- 人手 `periodicity_of_check_fermi` (3): `γ_1(θ̃_{M+1-μ}) = γ_1(θ̃_μ)`（人手の 5 行）。
人手の `γ_1` は ℝ の値なので、ℝ の `gamma1R` の上で書く。 -/
theorem gamma1R_thetaTilde_conj (K : IsingConst) (hM : M ≠ 0) (μ : ℤ) :
    gamma1R K (thetaTilde M ((M : ℤ) + 1 - μ)) = gamma1R K (thetaTilde M μ) :=
  calc gamma1R K (thetaTilde M ((M : ℤ) + 1 - μ))
      = gamma1R K (-thetaTilde M μ + 2 * Real.pi * ((1 : ℤ) : ℝ)) := by
        rw [thetaTilde_conj_eq_neg_add_two_pi hM] -- 1 行目: 上の `θ̃_ν` の鎖
    _ = gamma1R K (-thetaTilde M μ) := gamma1R_add_two_pi_mul_int K (-thetaTilde M μ) 1
                                                  -- 2 行目: (1) を `θ = -θ̃_μ`, `k = 1` で
    _ = K.c1 * K.c2star - K.s1 * K.s2star * Real.cos (-thetaTilde M μ) := by
        rw [gamma1R]                              -- 3 行目: `def_gamma1_gamma2_of_theta` を `-θ̃_μ` に適用
    _ = K.c1 * K.c2star - K.s1 * K.s2star * Real.cos (thetaTilde M μ) := by
        rw [periodicity_prep_cos_neg]             -- 4 行目: 準備の第三の `cos(-x) = cos x` を `x = θ̃_μ` で
    _ = gamma1R K (thetaTilde M μ) := by
        rw [gamma1R]                              -- 5 行目: `def_gamma1_gamma2_of_theta`

/-! ## `r := |γ_2(θ̃_μ)|` -/

/-- 人手 `def_check_fermi` の `r := |γ_2(θ̃_μ)| ∈ ℝ_{≥0}`。

**008 章の `ψ` と違い、これは平方根の分枝を選ばない量である。** -/
noncomputable def checkR (K : IsingConst) (M : ℕ) (μ : ℤ) : ℝ :=
  Real.sqrt (Complex.normSq (gamma2 K (thetaTilde M μ)))

theorem checkR_nonneg (K : IsingConst) (M : ℕ) (μ : ℤ) : 0 ≤ checkR K M μ :=
  Real.sqrt_nonneg _

/-- **分枝の議論が要らないことの核**: `(r : ℂ)^2 = -(γ_2(θ̃_μ) γ_2(-θ̃_μ))` が**無条件**に成り立つ。

008 章では `t^2 = γ_2(θ_μ)γ_2(-θ_μ)` を満たす `t` を仮定として受け取るため
`t = ±r i` の自由度が残り、`μ` と `ν` で同じ分枝を選ぶ仮定 `hbr` が必要だった。 -/
theorem checkR_sq (K : IsingConst) (M : ℕ) (μ : ℤ) :
    ((checkR K M μ : ℝ) : ℂ) ^ 2
      = -(gamma2 K (thetaTilde M μ) * gamma2 K (-thetaTilde M μ)) := by
  rw [gamma2_mul_gamma2_neg_eq_neg_normSq, neg_neg, checkR, ← Complex.ofReal_pow,
    Real.sq_sqrt (Complex.normSq_nonneg _)]

/-- 人手 `def_check_fermi` の `r > 0`（人手は `relation_of_gamma_2_theta_tilde` (4) の `|γ_2(θ̃_μ)| > 0`）。
`r` は `|γ_2(θ̃_μ)|` と定義から一致する（`checkR` と `absGamma2` は同じ `√(normSq ·)`）ので、
(4) の `|γ_2(θ)| > 0` の具体版 `absGamma2_pos_of_ne_zero`（`ClaimRelationGamma2Tilde.lean`）をそのまま引く。 -/
theorem checkR_pos (K : IsingConst) (M : ℕ) {μ : ℤ}
    (hga : gamma2 K (thetaTilde M μ) ≠ 0) : 0 < checkR K M μ :=
  absGamma2_pos_of_ne_zero K (thetaTilde M μ) hga

theorem checkR_ne_zero (K : IsingConst) (M : ℕ) {μ : ℤ}
    (hga : gamma2 K (thetaTilde M μ) ≠ 0) : ((checkR K M μ : ℝ) : ℂ) ≠ 0 := by
  simpa using (checkR_pos K M hga).ne'

/-- 人手 `abs_basic_properties` (1) の `|(x, y)| = √(x^2 + y^2)` を、`checkR` の表し方 `√(normSq ·)` で読んだもの。
二乗は `def_power_of_real_number` の冪（mathlib の `^ 2`）である。mathlib の `Complex.normSq ⟨x, y⟩` は積 `x x + y y` なので、
`square_of_real_number_is_product` で冪へ戻す。 -/
theorem sqrt_normSq_mk_eq_sqrt_sq_add_sq (x y : ℝ) :
    Real.sqrt (Complex.normSq ⟨x, y⟩) = Real.sqrt (x ^ 2 + y ^ 2) := by
  rw [Complex.normSq_mk, ← square_of_real_number_is_product x, ← square_of_real_number_is_product y]

/-- 人手 `anticommutator_of_check_psi` の準備 5 の `r_ν` の鎖: `r_{M+1-μ} = r_μ`。

人手の 13 行の鎖と 1 対 1 の `calc` である（`a_μ = (x, y)`、`x := a_μ.re`、`y := a_μ.im`）。
`|·|` は `√(normSq ·)` で表す（`checkR` の定義）ので、`abs_basic_properties` (1) の 2 行は
`sqrt_normSq_mk_eq_sqrt_sq_add_sq` で読む。 -/
theorem checkR_conj (K : IsingConst) (hM : M ≠ 0) (μ : ℤ) :
    checkR K M ((M : ℤ) + 1 - μ) = checkR K M μ := by
  set a : ℂ := gamma2 K (thetaTilde M μ) with ha
  set x : ℝ := a.re with hx
  set y : ℝ := a.im with hy
  calc checkR K M ((M : ℤ) + 1 - μ)
      = Real.sqrt (Complex.normSq (gamma2 K (thetaTilde M ((M : ℤ) + 1 - μ)))) := rfl
                                                    -- `r_ν` の定義（`r_ν = |a_ν|`）
    _ = Real.sqrt (Complex.normSq (gamma2 K (-thetaTilde M μ))) := by
          rw [gamma2_thetaTilde_conj K hM]          -- 上の `a_ν = b_μ`（`periodicity_of_check_fermi` (3)）
    _ = Real.sqrt (Complex.normSq (-star a)) := by
          rw [gamma2_neg_eq_neg_conj]               -- `relation_of_gamma_2_theta_tilde` (1)
    _ = Real.sqrt (Complex.normSq ((-1 : ℂ) * star a)) := by
          rw [neg_one_mul]                          -- `multiply_by_minus_one`
    _ = Real.sqrt (Complex.normSq ((-1 : ℂ) * ⟨x, -y⟩)) := by
          rw [show star a = ⟨x, -y⟩ from complex_star_mk x y]
                                                    -- `def_complex_conjugate`
    _ = Real.sqrt (Complex.normSq ((⟨-1, 0⟩ : ℂ) * ⟨x, -y⟩)) := by
          rw [show (-1 : ℂ) = ⟨-1, 0⟩ from Complex.ext (by simp) (by simp)]
                                                    -- `-1_ℂ = (-1_ℝ)_ℂ = (-1_ℝ, 0_ℝ)`（`inclusion_rr_to_cc`）
    _ = Real.sqrt (Complex.normSq ⟨-x, y⟩) := by
          rw [show (⟨-1, 0⟩ : ℂ) * ⟨x, -y⟩ = ⟨-x, y⟩ from
            Complex.ext (by simp [Complex.mul_re]) (by simp [Complex.mul_im])]
                                                    -- `definition_of_cc` の積:
                                                    -- `((-1)x - 0(-y), (-1)(-y) + 0x) = (-x, y)`
    _ = Real.sqrt ((-x) ^ 2 + y ^ 2) := sqrt_normSq_mk_eq_sqrt_sq_add_sq (-x) y
                                                    -- `abs_basic_properties` (1)
    _ = Real.sqrt ((-x) * (-x) + y ^ 2) := by
          rw [square_of_real_number_is_product (-x)] -- `square_of_real_number_is_product`（`r → -x`）
    _ = Real.sqrt (x * x + y ^ 2) := by
          rw [neg_mul_neg]                          -- ℝ の四則演算 `(-a)(-b) = ab`（`a → x`, `b → x`）
    _ = Real.sqrt (x ^ 2 + y ^ 2) := by
          rw [← square_of_real_number_is_product x] -- `square_of_real_number_is_product`（`r → x`）
    _ = Real.sqrt (Complex.normSq a) := by
          rw [← sqrt_normSq_mk_eq_sqrt_sq_add_sq x y, hx, hy, Complex.eta]
                                                    -- `abs_basic_properties` (1)（`a_μ = (x, y)`）
    _ = checkR K M μ := rfl                         -- `r_μ` の定義

/-! ## `√M`（人手 `def_check_fermi` の係数の分母） -/

/-- 人手 `def_check_fermi` の `√M`（`M ∈ ℕ` の実数の平方根）を ℂ の元として。 -/
noncomputable def sqrtM (M : ℕ) : ℂ := (Real.sqrt M : ℂ)

/-- 人手 `diagonalization_check_P_D` Step 1 の `s = (√M_col, 0) ≠ (0, 0)`（`inclusion_rr_to_cc`。第 1 成分が `0` でない）。
`def_check_fermi` の係数の分母 `u`・`d` が `ℂ^×` に属すること（`checkU_ne_zero`・`checkD_ne_zero`）はこれを引く。

人手の 2 段に 1 段ずつ対応させる。
1. `M_col ≥ 2 ≥ 1` なので `ι(M_col) ≥ 1 > 0`（`inclusion_zz_to_rr_of_positive_is_at_least_one`（`n → M_col`）と ℝ の順序。
   Lean は `M_col ≥ 2` を使う側から `M ≠ 0` で受け取り、`1 ≤ M` を出す）、`sqrt_of_positive_real_is_positive`（`x → ι(M_col)`）より `√M_col > 0`。
2. `s = 0_ℂ` を仮定すると第 1 成分が `√M_col = 0` になり 1 と矛盾する（`definition_of_cc` の等号は成分ごと、
   `inclusion_rr_to_cc` の第 1 成分は `√M_col`）。Lean は第 1 成分を `def_real_imag_parts` の `Re` で取り、
   `Re((x, y)) = x` を `complex_re_mk` で引く。 -/
theorem sqrtM_ne_zero {M : ℕ} (hM : M ≠ 0) : sqrtM M ≠ 0 := by
  have hM1 : 1 ≤ M := Nat.one_le_iff_ne_zero.2 hM
                                      -- 段 1: `M_col ≥ 1`（ℕ の順序）
  have hMpos : (0 : ℝ) < M := lt_of_lt_of_le one_pos (inclusion_zz_to_rr_of_positive_is_at_least_one M hM1)
                                      -- 段 1: `ι(M_col) ≥ 1 > 0`（`inclusion_zz_to_rr_of_positive_is_at_least_one`（`n → M_col`）と ℝ の順序）
  have hpos : 0 < Real.sqrt M := sqrt_of_positive_real_is_positive M hMpos
                                      -- 段 1: `√M_col > 0`（`sqrt_of_positive_real_is_positive`（`x → ι(M_col)`））
  intro h
  have hre : (sqrtM M).re = (0 : ℂ).re := congrArg Complex.re h
                                      -- 仮定 `s = 0_ℂ` の両辺の第 1 成分 `Re`（`def_real_imag_parts`）
  have h0 : Real.sqrt M = 0 :=
    calc Real.sqrt M
        = (⟨Real.sqrt M, 0⟩ : ℂ).re := (complex_re_mk _ _).symm
                                      -- `def_real_imag_parts`: `(√M_col, 0)` の第 1 成分 `Re((√M_col, 0)) = √M_col` を右辺から左辺へ
      _ = ((Real.sqrt M : ℝ) : ℂ).re := by rw [complex_ofReal_eq_mk]
                                      -- `inclusion_rr_to_cc`: `(√M_col)_ℂ = (√M_col, 0)`
      _ = (sqrtM M).re := rfl         -- `s` の定義
      _ = (0 : ℂ).re := hre           -- 仮定の第 1 成分
      _ = ((0 : ℝ) : ℂ).re := by rw [complex_zero_eq_ofReal_zero]
                                      -- `inclusion_rr_to_cc` の略記 `0_ℂ := (0_ℝ)_ℂ`
      _ = (⟨0, 0⟩ : ℂ).re := by rw [complex_ofReal_eq_mk]
                                      -- `inclusion_rr_to_cc`: `(0_ℝ)_ℂ = (0, 0)`
      _ = 0 := complex_re_mk 0 0      -- `def_real_imag_parts`: `Re((0, 0)) = 0`
  exact hpos.ne' h0                   -- 段 2: 第 1 成分 `√M_col` は `0` でない

/-- `σ^2 = (M_col)_ℂ`（人手 `anticommutator_of_check_psi` の `s := √((M_col)_ℝ)`、`σ := s_ℂ`。`(M_col)_ℂ` は
`antiperiodic_exp_sum` の ℤ の元の略記 `a_ℂ := (ι_{ℤ→ℝ}(a))_ℂ` である）。Lean は `M_col` を `ι_{ℕ→ℤ}(M)`（`M ∈ ℕ`）と書くので、
`inclusion_nn_to_cc` の定義によりこれは `ι_{ℕ→ℂ}(M)` であり、一致の補題で `Nat.cast` の形へ移す。 -/
@[simp]
theorem sqrtM_sq (M : ℕ) : sqrtM M ^ 2 = (M : ℂ) :=
  calc sqrtM M ^ 2 = ((Real.sqrt M ^ 2 : ℝ) : ℂ) := (Complex.ofReal_pow _ _).symm
                                      -- `s` の定義と、`(·)_ℂ` が冪を保つこと
    _ = ((M : ℝ) : ℂ) := by rw [(real_sqrt_nonneg_and_sq _ (Nat.cast_nonneg M)).2]
                                      -- `definition_of_sqrt_r_positive` の `y^2 = x`（`x → M_col`。根号の中 `ι_{ℤ→ℝ}(M_col) ≥ 0`）
    _ = inclusionNNtoCC M := by
          rw [inclusionNNtoCC, inclusionNNtoZZ_eq_natCast, inclusionZZtoRR_eq_intCast, Int.cast_natCast]
                                      -- `inclusion_nn_to_cc`: `(ι_{ℤ→ℝ}(ι_{ℕ→ℤ}(M)))_ℂ = ι_{ℕ→ℂ}(M)`（Lean の `(M : ℝ)` は `ι_{ℤ→ℝ}(ι_{ℕ→ℤ}(M))`）
    _ = (M : ℂ) := inclusionNNtoCC_eq_natCast M
                                      -- `ι_{ℕ→ℂ}` と Lean の `Nat.cast`（ℕ → ℂ）の一致

/-! ## `ψ̌_μ^†`, `ψ̌_μ` の定義（人手 `def_check_fermi`） -/

/-- 人手 `def_check_fermi` の `Ž_μ` の係数 `p_μ := -r_μ/(2√M γ_2(-θ̃_μ))`。 -/
noncomputable def checkP (K : IsingConst) (M : ℕ) (μ : ℤ) : ℂ :=
  -((checkR K M μ : ℝ) : ℂ) / (2 * sqrtM M * gamma2 K (-thetaTilde M μ))

/-- 人手 `def_check_fermi` の `ψ̌_μ` の `Ž_μ` の係数 `+r_μ/(2√M γ_2(-θ̃_μ))`。
人手の「定義が意味をもつ」段落のとおり、分子 `+r` は `r_ℂ`、分母は `d := u b`（`u := 2_ℂ s`、`s := (√M_col)_ℂ`）で、
商は `def_complex_quotient` の `z/w = z w^{-1}`（Lean の `/`）である。 -/
noncomputable def checkPPlus (K : IsingConst) (M : ℕ) (μ : ℤ) : ℂ :=
  ((checkR K M μ : ℝ) : ℂ) / (2 * sqrtM M * gamma2 K (-thetaTilde M μ))

/-- 人手 `def_check_fermi` の `Y̌_μ` の係数 `q := 1/(2√M)`（`μ` に依らない）。 -/
noncomputable def checkQ (M : ℕ) : ℂ := 1 / (2 * sqrtM M)

/-- **人手 `def_check_fermi`**: `ψ̌_μ^† := (-r/(2√M b)) Ž_μ + (1/(2√M)) Y̌_μ`。 -/
noncomputable def checkPsiDag (K : IsingConst) (M : ℕ) (μ : ℤ) : TensorPow M :=
  checkP K M μ • checkZ M μ + checkQ M • checkY M μ

/-- **人手 `def_check_fermi`**: `ψ̌_μ := (+r/(2√M b)) Ž_μ + (1/(2√M)) Y̌_μ`。
`Ž_μ` の係数は人手の定義式どおり `checkPPlus`（`r_ℂ/d`）で、`ψ̌_μ^†` の係数 `checkP` の符号を反転したものとしては定義しない。 -/
noncomputable def checkPsi (K : IsingConst) (M : ℕ) (μ : ℤ) : TensorPow M :=
  checkPPlus K M μ • checkZ M μ + checkQ M • checkY M μ

/-- 人手の「すなわち」の明示式との一致（`ψ̌^†` 側）。 -/
theorem checkPsiDag_eq (K : IsingConst) (M : ℕ) (μ : ℤ) :
    checkPsiDag K M μ
      = (-((checkR K M μ : ℝ) : ℂ) / (2 * sqrtM M * gamma2 K (-thetaTilde M μ)))
          • checkZ M μ + (1 / (2 * sqrtM M)) • checkY M μ := rfl

/-- 人手の「すなわち」の明示式との一致（`ψ̌` 側）。定義が人手の式そのものなので `rfl` である。 -/
theorem checkPsi_eq (K : IsingConst) (M : ℕ) (μ : ℤ) :
    checkPsi K M μ
      = (((checkR K M μ : ℝ) : ℂ) / (2 * sqrtM M * gamma2 K (-thetaTilde M μ)))
          • checkZ M μ + (1 / (2 * sqrtM M)) • checkY M μ := rfl

/-- `ψ̌_μ` の `Ž_μ` の係数は `ψ̌_μ^†` の係数の符号反転である: `r_ℂ/d = -((-(r_ℂ))/d)`。

人手 `check_number_operator_is_hermitian` (3) の準備 (e)（`r_ℂ/d_ν = -α_ν`、人手の 5 行。人手は `ν` で述べる）に当たる。
1 行目は Lean の定義の展開（`def_check_fermi` の `ψ̌_ν` の係数の読み）、2〜5 行目が人手の 1〜4 行目、6 行目が人手の 5 行目（前置きの `α_ν` の読み。Lean では `checkP` の定義の展開）である。
Lean の下流（`ψ̌` を `(-p_μ) Ž_μ + q Y̌_μ` の形で使う定理）もこの補題を通して受け取る（`d := 2_ℂ s b`）。 -/
theorem checkPPlus_eq_neg_checkP (K : IsingConst) (M : ℕ) (μ : ℤ) :
    checkPPlus K M μ = -checkP K M μ :=
  calc checkPPlus K M μ
      = ((checkR K M μ : ℝ) : ℂ) / (2 * sqrtM M * gamma2 K (-thetaTilde M μ)) := rfl
                                      -- 1 行目: `checkPPlus` の定義（`def_check_fermi` の `ψ̌_μ` の係数）
    _ = ((checkR K M μ : ℝ) : ℂ) * (2 * sqrtM M * gamma2 K (-thetaTilde M μ))⁻¹ :=
        div_eq_mul_inv _ _            -- 2 行目: `def_complex_quotient`（`z → r_ℂ`, `w → d`）
    _ = (-(-((checkR K M μ : ℝ) : ℂ))) * (2 * sqrtM M * gamma2 K (-thetaTilde M μ))⁻¹ := by
        rw [complex_double_negation]  -- 3 行目: `double_negation_in_cc`（`z → r_ℂ`）を右辺から左辺へ
    _ = -((-((checkR K M μ : ℝ) : ℂ)) * (2 * sqrtM M * gamma2 K (-thetaTilde M μ))⁻¹) :=
        neg_mul_eq_neg_mul_complex _ _
                                      -- 4 行目: `negation_times_complex_is_negation_of_product_in_cc`（`z → -(r_ℂ)`, `w → d^{-1}`）
    _ = -((-((checkR K M μ : ℝ) : ℂ)) / (2 * sqrtM M * gamma2 K (-thetaTilde M μ))) := by
        rw [← div_eq_mul_inv]         -- 5 行目: `def_complex_quotient`（`z → -(r_ℂ)`, `w → d`）を右辺から左辺へ
    _ = -checkP K M μ := rfl          -- 6 行目: `checkP` の定義（`def_check_fermi` の `ψ̌_μ^†` の係数）

/-- `ψ̌_μ = (-p_μ) Ž_μ + q Y̌_μ`（`checkPPlus_eq_neg_checkP` を `Ž_μ` の係数へ当てただけ）。 -/
theorem checkPsi_eq_neg_checkP (K : IsingConst) (M : ℕ) (μ : ℤ) :
    checkPsi K M μ = (-checkP K M μ) • checkZ M μ + checkQ M • checkY M μ := by
  rw [checkPsi, checkPPlus_eq_neg_checkP]

end Ising2D
