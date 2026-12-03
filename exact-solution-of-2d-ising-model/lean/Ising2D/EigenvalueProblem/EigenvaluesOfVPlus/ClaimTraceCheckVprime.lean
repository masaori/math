/-
# `tr(V̌') = tr((V̌')^{-1}) = (Π_μ 2cosh(γ(θ̃_μ)/2))_ℂ`、`Π_μ 2cosh(γ(θ̃_μ)/2) > 0`（**具体版**）

対応する人手証明（`structured-latex/content/eigenvalue_problem_eigenvalues_of_V_plus.ts`）:
`trace_of_check_Vprime`（`evenEigen_007_claim_...`）。

**必要十分版は置かない。** 使っている一般論はトレースの線型性（既に
`Ising2D/NecSuf/NumberOperator.lean` の「加法的かつ巡回的な汎関数 `τ`」として
抽象化してある）と、実数の指数法則・体の計算規則・`cosh` の偶関数性（必要十分版は `cosh_is_even` の側に置いた）だけで、
取り払える構造が残っていない。

## 原文 Step 1 との対応

人手の `M_col` が Lean の `r + 1`、人手の和 `Σ_{ε∈{0,1}^𝓜̌}` のうち行列の和（`def_sum_over_binary_words`）が `NecSuf.binWordSum r`
（`TensorPow M` の和の具体版がまだ無いため）、複素数の和（`def_sum_over_binary_words_of_complex_numbers`）が具体版 `binaryWordComplexSum r`、
実数の和（`def_sum_over_binary_words_of_real_numbers`）が具体版 `binaryWordRealSum r`、
人手の `Q̌_ε` が `F.Qproj (finsetOfBinWord ε)` である。Step 1 の 8 行の鎖は `trace_Vprime_step1` の `calc` と 1 対 1 である。
4 行目の `trace_of_sum_over_binary_words` は、`TensorPow M` の系 `trace_binWordSum_tensorPow`（必要十分版 `NecSuf.binWordSum_map` の
特殊化。3 行目の `mul_binWordSum_tensorPow` と同じ作り）で受け、その直後に複素数の和を `NecSuf.binWordSum` から `binaryWordComplexSum` へ
付け替える運ぶ段（人手の行は無い）を置く。人手の帰納法と 1 対 1 の `calc` は添字 `Fin n` の `trace_binaryWordMatrixSum` にある。
Step 2 の 1 行目（`real_inclusion_preserves_sum_over_binary_words`）は具体版 `binaryWordComplexSum_ofReal`、
指数法則の 3 行（`ǧ` の定義・`def_sum_over_check_index_set`・`real_exp_of_finite_sum`）と展開の 2 行は `sum_exp_gval_step2_expansion`
（各項に `exp_gval_step2_product`、展開は `expansion_of_finite_product_of_two_term_sums_of_real`）、続く 6 行は `prod_step2_cosh`
（`def_half_sign_of_binary_value` の `h(1) := ½`・`h(0) := −(½)`（`halfSign_one`・`halfSign_zero`）と、ℝ の計算規則を 1 行に 1 つと、
`def_cosh_sinh` の `cosh` を右辺から左辺へ）である。人手の `h(ε(μ))` は `halfSign (ε j)`（`ε j` は人手の `ε(finIndexToZZ M j)`）である。
`trace_Vprime`（積の添字が `𝓜̌`）は、`M = r + 1` では Step 5 の鎖 `trace_Vprime_step5` に積の添字を `𝓜̌` へ戻す運ぶ段を足したもので、
人手に対応する行は無い。このファイルで `trace_Vprime` を使うのは人手の範囲外の `M = 0` の枝（`trace_Vprime_inv`・`trace_Vprime_pos`）だけで、
人手の範囲外の `M = 0` は mathlib の `Matrix.trace_sum`・`Matrix.trace_smul` と `sum_exp_gval` で閉じる。

## 原文 Step 3 との対応

Step 3 のトレースの 9 行の鎖は `trace_Vprime_inv_step3` の `calc` と 1 対 1 である（5 行目だけが `eigenvalues_of_inverse_of_check_Vprime`
（`Vprime_inv_mul_Qproj`）を引き、ほかは Step 1 の鎖と Step 2 の 1 行目と同じ根拠）。人手の `(V̌')^{-1}` は `↑(F.VprimeUnits g)⁻¹` で、
`trace_Vprime_inv` の左辺の `F.Vprime (fun i => -(g i))` へは `VprimeUnits_inv` で付け替える。
Step 3 の冒頭の `exp(−ǧ(ε))` の 5 行の鎖は `exp_neg_gval_step3_product` の `calc` と 1 対 1 である（ℝ の `−(ab) = (−a)b` は `real_negation_times_is_negation_of_product` を右辺から左辺へ。
`finite_sum_of_negated_real_numbers` は具体版 `finite_sum_of_negated_real_numbers_succ`）。トレースの鎖の 10・11 行目は `sum_exp_neg_gval_step3_expansion`
（Step 2 の `sum_exp_gval_step2_expansion` と同じ並び）、続く 6 行は Step 2 の `prod_step2_cosh` を `γ → −γ`（`g → fun i => -(g i)`）で使う段で、
人手もこの 6 行を Step 2 の 6 行に `γ(θ̃_μ) → −γ(θ̃_μ)` を代入した形で書いている。その先の 5 行（ℝ の `(−a)/2 = −(a/2)`、`cosh_is_even`
（具体版 `Ising2D.cosh_is_even`）、Step 2 の鎖を右辺から左辺へ、`real_inclusion_preserves_sum_over_binary_words`（`binaryWordComplexSum_ofReal`）を右辺から左辺へ、
Step 1 の鎖 `trace_Vprime_step1` を右辺から左辺へ）は、`trace_Vprime_inv` の `M = r + 1` の最後の 5 段と 1 対 1 である。

## 原文 Step 4 との対応

各 `μ` の 3 行の鎖 `2cosh(γ(θ̃_μ)/2) ≥ 2·1 = 2 > 0` は `two_cosh_half_step4` の `calc` と 1 対 1 である（`cosh_at_least_one` は
具体版 `Ising2D.cosh_at_least_one`）。最後の不等号 `Π_μ 2cosh(γ(θ̃_μ)/2) > 0`（`finite_product_of_positive_reals_is_positive`。具体版
`Ising2D.finite_product_of_positive_reals_is_positive`）は `prod_two_cosh_half_pos_step4` の 1 段と 1 対 1 である。

## 原文 Step 5 との対応

`tr(V̌') = Σ_ε(exp ǧ(ε))_ℂ = (Σ_ε exp ǧ(ε))_ℂ = (Π_μ 2cosh(γ(θ̃_μ)/2))_ℂ` の 3 行は `trace_Vprime_step5` の `calc` と 1 対 1 である。
主張の `∃ r ∈ ℝ_{>0}, tr(V̌') = (r)_ℂ` の形の `trace_Vprime_pos` は、人手の範囲 `M = r + 1` で `r` に人手の積（添字 `{1, …, M_col}`）を取り、
`prod_two_cosh_half_pos_step4` と `trace_Vprime_step5` を組むだけで、`trace_Vprime`（積の添字が `𝓜̌`）を通らない。

## 章 009 との違い

章 009 の `trace_of_Vprime` は `tr(V') = 2^{M-m} ∏_μ 2cosh(γ_μ/2)` だった。
半整数運動量では `m = M` なので**前因子 `2^{M-m}` が消える**
（`tr(Q̌_ε) = 1` になったことの直接の帰結）。
-/
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimComplexNumbersFormAField
import Ising2D.EigenvalueProblem.DiagonalizationAndExponentialForm.ClaimEigenvaluesCheckVprime
import Ising2D.PartitionFunction.ProjectionAndJordanWigner.DefinitionH1H2V1V2
import Ising2D.EigenvalueProblem.EigenvaluesOfVPlus.ClaimCheckJointEigenspace
import Ising2D.MathematicalTools.TraceConjugateTransposeAndPositiveDefiniteness.ClaimTraceOfSumOverBinaryWordsFromNecSuf
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimIdentityAndScalarMultipleInTensorPowProduct
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimRealInclusionPreservesSumOverBinaryWords
import Ising2D.MathematicalTools.MatrixExponentialAndCommutators.ClaimRealExpOfFiniteSum
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimExpansionOfFiniteProductOfTwoTermSumsOfRealNumbers
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowScalarMultipleByOne
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.ClaimRealInclusionPreservesProduct
import Ising2D.MathematicalTools.TrigonometricEstimatesFiniteSumsAndIntegrals.ClaimFiniteSumsOfRealNumbers
import Ising2D.MathematicalTools.TrigonometricEstimatesFiniteSumsAndIntegrals.ClaimFiniteProductOfPositiveRealsIsPositive
import Ising2D.MathematicalTools.RealSquareRootExponentialAndHyperbolicFunctions.ClaimCoshIsEven
import Ising2D.MathematicalTools.RealSquareRootExponentialAndHyperbolicFunctions.ClaimCoshAtLeastOne
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealNegationTimesIsNegationOfProduct
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealTimesNegationIsNegationOfProduct
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealOneMinusHalfIsHalf
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealTimesHalfIsQuotientByTwo
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealTwiceQuotientByTwoIsOriginal
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowMatMultAssociative
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowScalarMultipleIsAssociative

namespace Ising2D

open Matrix

namespace CheckFermiSetup

variable {M : ℕ} (F : CheckFermiSetup M)

/-- `V̌'` を単元として取り出したもの（原文 `def_check_Vprime` (2) の可逆性）。 -/
noncomputable def VprimeUnits (g : CheckIdx M → ℝ) : (TensorPow M)ˣ := matExpUnits (F.Xop g)

@[simp]
theorem VprimeUnits_val (g : CheckIdx M → ℝ) :
    ((F.VprimeUnits g : (TensorPow M)ˣ) : TensorPow M) = F.Vprime g := rfl

/-- **原文 `trace_of_check_Vprime` の `(V̌')^{-1} = exp(-X̌)`**。 -/
theorem VprimeUnits_inv (g : CheckIdx M → ℝ) :
    (((F.VprimeUnits g)⁻¹ : (TensorPow M)ˣ) : TensorPow M)
      = F.Vprime (fun i => -(g i)) := by
  rw [VprimeUnits, matExpUnits_inv, Vprime, F.Xop_neg g]

theorem Vprime_mul_Vprime_neg (g : CheckIdx M → ℝ) :
    F.Vprime g * F.Vprime (fun i => -(g i)) = 1 := by
  rw [← F.VprimeUnits_val g, ← F.VprimeUnits_inv g]
  exact_mod_cast (F.VprimeUnits g).mul_inv

theorem Vprime_neg_mul_Vprime (g : CheckIdx M → ℝ) :
    F.Vprime (fun i => -(g i)) * F.Vprime g = 1 := by
  rw [← F.VprimeUnits_val g, ← F.VprimeUnits_inv g]
  exact_mod_cast (F.VprimeUnits g).inv_mul

/-- **原文 `eigenvalues_of_inverse_of_check_Vprime`** の 11 行の鎖:
`(V̌')^{-1}Q̌_ε = (V̌')^{-1}(1_ℂQ̌_ε) = (V̌')^{-1}((exp 0)_ℂQ̌_ε) = (V̌')^{-1}((exp(−ǧ+ǧ))_ℂQ̌_ε)
= (V̌')^{-1}((exp(−ǧ)exp(ǧ))_ℂQ̌_ε) = (V̌')^{-1}(((exp(−ǧ))_ℂ(exp ǧ)_ℂ)Q̌_ε) = (V̌')^{-1}((exp(−ǧ))_ℂ((exp ǧ)_ℂQ̌_ε))
= (exp(−ǧ))_ℂ((V̌')^{-1}((exp ǧ)_ℂQ̌_ε)) = (exp(−ǧ))_ℂ((V̌')^{-1}(V̌'Q̌_ε)) = (exp(−ǧ))_ℂ(((V̌')^{-1}V̌')Q̌_ε)
= (exp(−ǧ))_ℂ(IQ̌_ε) = (exp(−ǧ))_ℂQ̌_ε`。
人手の `(V̌')^{-1}`（`def_check_Vprime` (2) の `V̌' ∈ R^×` の逆元）が Lean の `↑(F.VprimeUnits g)⁻¹`、人手の `Q̌_ε` が `F.Qproj T`
（`ε` と `T` は `finsetOfBinWord` で対応する）、人手の `ǧ(ε)` が `F.gval g T` である。
人手が引く `scalar_exp_product`・`scalar_exp_zero` は、`real_exp_positive` の具体版と同じく mathlib の `Real.exp_add`・`Real.exp_zero` で表す
（`def_scalar_exp` の Lean の具体版は無い）。`scalar_multiple_is_associative` は `Mat(2^M, ℂ)` の場合の具体版 `scalar_multiple_is_associative_tensorPow` を 1 回使う。
`mat_mult_associative` は `Mat(2^M, ℂ)` の場合の具体版 `mat_mult_associative_tensorPow` を 1 回使う。 -/
theorem Vprime_inv_mul_Qproj (g : CheckIdx M → ℝ) (T : Finset (CheckIdx M)) :
    (((F.VprimeUnits g)⁻¹ : (TensorPow M)ˣ) : TensorPow M) * F.Qproj T
      = ((Real.exp (-(F.gval g T)) : ℝ) : ℂ) • F.Qproj T :=
  calc (((F.VprimeUnits g)⁻¹ : (TensorPow M)ˣ) : TensorPow M) * F.Qproj T
      = (((F.VprimeUnits g)⁻¹ : (TensorPow M)ˣ) : TensorPow M) * ((1 : ℂ) • F.Qproj T) := by
        rw [one_smul_tensorPow]                         -- `scalar_multiple_by_one`（`A → Q̌_ε`）を右辺から左辺へ
    _ = (((F.VprimeUnits g)⁻¹ : (TensorPow M)ˣ) : TensorPow M)
          * (((Real.exp 0 : ℝ) : ℂ) • F.Qproj T) := by
        rw [Real.exp_zero, Complex.ofReal_one]          -- `scalar_exp_zero`（`K → ℝ`）を右辺から左辺へ
                                                        -- （`1_ℂ = (1)_ℂ` は `inclusion_rr_to_cc` の略記。Lean では `Complex.ofReal_one`）
    _ = (((F.VprimeUnits g)⁻¹ : (TensorPow M)ˣ) : TensorPow M)
          * (((Real.exp (-(F.gval g T) + F.gval g T) : ℝ) : ℂ) • F.Qproj T) := by
        rw [neg_add_cancel]                             -- ℝ で `−a + a = 0`（`a → ǧ(ε)`）を右辺から左辺へ
    _ = (((F.VprimeUnits g)⁻¹ : (TensorPow M)ˣ) : TensorPow M)
          * (((Real.exp (-(F.gval g T)) * Real.exp (F.gval g T) : ℝ) : ℂ) • F.Qproj T) := by
        rw [Real.exp_add]                               -- `scalar_exp_product`（`K → ℝ`、`x → −ǧ(ε)`、`y → ǧ(ε)`）を右辺から左辺へ
    _ = (((F.VprimeUnits g)⁻¹ : (TensorPow M)ˣ) : TensorPow M)
          * ((((Real.exp (-(F.gval g T)) : ℝ) : ℂ) * ((Real.exp (F.gval g T) : ℝ) : ℂ)) • F.Qproj T) := by
        rw [real_inclusion_mul]                         -- `real_inclusion_preserves_product`
                                                        -- （`a → exp(−ǧ(ε))`、`b → exp(ǧ(ε))`）を右辺から左辺へ
    _ = (((F.VprimeUnits g)⁻¹ : (TensorPow M)ˣ) : TensorPow M)
          * (((Real.exp (-(F.gval g T)) : ℝ) : ℂ) • (((Real.exp (F.gval g T) : ℝ) : ℂ) • F.Qproj T)) := by
        rw [scalar_multiple_is_associative_tensorPow] -- `scalar_multiple_is_associative`
                                                        -- （`a → (exp(−ǧ(ε)))_ℂ`、`b → (exp(ǧ(ε)))_ℂ`、`A → Q̌_ε`）を右辺から左辺へ
    _ = ((Real.exp (-(F.gval g T)) : ℝ) : ℂ)
          • ((((F.VprimeUnits g)⁻¹ : (TensorPow M)ˣ) : TensorPow M)
              * (((Real.exp (F.gval g T) : ℝ) : ℂ) • F.Qproj T)) :=
        mul_smul_matrix_tensorPow _ _ _                 -- `scalar_multiple_factors_out_of_right_factor`
                                                        -- （`a → (exp(−ǧ(ε)))_ℂ`、`A → (V̌')^{-1}`、`B → (exp(ǧ(ε)))_ℂQ̌_ε`）
    _ = ((Real.exp (-(F.gval g T)) : ℝ) : ℂ)
          • ((((F.VprimeUnits g)⁻¹ : (TensorPow M)ˣ) : TensorPow M) * (F.Vprime g * F.Qproj T)) := by
        rw [F.Vprime_mul_Qproj g T]                     -- `eigenvalues_of_check_Vprime` の `V̌'Q̌_ε = (exp(ǧ(ε)))_ℂQ̌_ε` を右辺から左辺へ
    _ = ((Real.exp (-(F.gval g T)) : ℝ) : ℂ)
          • (((((F.VprimeUnits g)⁻¹ : (TensorPow M)ˣ) : TensorPow M) * F.Vprime g) * F.Qproj T) := by
        rw [mat_mult_associative_tensorPow]                           -- `mat_mult_associative`
                                                        -- （`A → (V̌')^{-1}`、`B → V̌'`、`C → Q̌_ε`）を右辺から左辺へ
    _ = ((Real.exp (-(F.gval g T)) : ℝ) : ℂ) • ((1 : TensorPow M) * F.Qproj T) := by
        rw [← F.VprimeUnits_val g, (F.VprimeUnits g).inv_mul]
                                                        -- `def_invertible_elements_of_R`（`g → V̌'`）の `g^{-1}g = I`
    _ = ((Real.exp (-(F.gval g T)) : ℝ) : ℂ) • F.Qproj T := by
        rw [identity_matrix_mul_tensorPow]              -- `identity_matrix_is_left_unit_of_mat_mult`（`A → Q̌_ε`）

/-- **原文 `trace_of_check_Vprime` Step 2 の指数法則の 3 行の鎖**:
`exp(ǧ(ε)) = exp(Σ_{μ∈𝓜̌} γ(θ̃_μ)h(ε(μ))) = exp(Σ_{μ=1}^{M_col} γ(θ̃_μ)h(ε(μ))) = Π_{μ=1}^{M_col} exp(γ(θ̃_μ)h(ε(μ)))`
（人手の `M_col` が Lean の `r + 1`、人手の `μ` が Lean の `checkIdxOfFin j`（`μ = finIndexToZZ M j`）、人手の `ε(μ)` が Lean の語の値 `ε j`、
`h` が `halfSign`）。3 行目（`def_sum_over_check_index_set`）は、Lean では `μ = finIndexToZZ M j` の全単射で和の添字を付け替える段である。 -/
theorem exp_gval_step2_product {r : ℕ} (F : CheckFermiSetup (r + 1)) (g : CheckIdx (r + 1) → ℝ)
    (ε : Fin (r + 1) → Fin 2) :
    Real.exp (F.gval g (finsetOfBinWord ε))
      = ∏ j : Fin (r + 1), Real.exp (g (checkIdxOfFin j) * halfSign (ε j)) := by
  have hterm : ∀ j : Fin (r + 1),
      g (checkIdxOfFin j) * halfSign (ε j)
        = g (checkIdxOfFin j) * halfSign (binOfMem (finsetOfBinWord ε) (checkIdxOfFin j)) := by
    intro j
    rw [binOfMem_finsetOfBinWord]
  calc Real.exp (F.gval g (finsetOfBinWord ε))
      = Real.exp (∑ i : CheckIdx (r + 1),
          g i * halfSign (binOfMem (finsetOfBinWord ε) i)) := by
        rw [gval]                                       -- `eigenvalues_of_check_Vprime` の `ǧ` の定義
    _ = Real.exp (∑ j : Fin (r + 1), g (checkIdxOfFin j) * halfSign (ε j)) :=
        congrArg Real.exp
          (Fintype.sum_bijective checkIdxOfFin ⟨checkIdxOfFin_injective, checkIdxOfFin_surjective⟩ _ _ hterm).symm
                                                        -- `def_sum_over_check_index_set`（`Σ_{μ∈𝓜̌}` を `Σ_{μ=1}^{M_col}` へ。
                                                        -- Lean は `μ = finIndexToZZ M j` の全単射で添字を付け替える）
    _ = ∏ j : Fin (r + 1), Real.exp (g (checkIdxOfFin j) * halfSign (ε j)) :=
        real_exp_of_finite_sum r _                      -- `real_exp_of_finite_sum`（`m → M_col`、`j → μ`、`x_j → γ(θ̃_μ)h(ε(μ))`）

/-- 各因子の展開: `exp(ǧ(ε)) = ∏_μ (μ ∈ T ? e^{γ_μ/2} : e^{-γ_μ/2})`。
`M = r + 1` の証明は、`exp_gval_step2_product` で積へ移し、積の添字を `𝓜̌` へ戻して各因子を書き換えて閉じる。`M = 0` は mathlib の `Real.exp_sum` で閉じる。
この定理は人手の行を持たない（`sum_exp_gval` だけが使い、人手の Step 2 は `trace_Vprime` が `sum_exp_gval_step2_expansion`・`prod_step2_cosh` で 1 対 1 に通る）。 -/
theorem exp_gval_eq_prod (g : CheckIdx M → ℝ) (T : Finset (CheckIdx M)) :
    Real.exp (F.gval g T)
      = ∏ i : CheckIdx M, (if i ∈ T then Real.exp (g i / 2) else Real.exp (-(g i / 2))) := by
  match M, F, g, T with
  | 0, F, g, T =>
    rw [gval, Real.exp_sum]
    refine Finset.prod_congr rfl fun i _ => ?_
    by_cases hT : i ∈ T
    · rw [binOfMem_of_mem hT, halfSign_one, if_pos hT]; ring_nf
    · rw [binOfMem_of_not_mem hT, halfSign_zero, if_neg hT]; ring_nf
  | r + 1, F, g, T =>
    obtain ⟨ε, rfl⟩ := finsetOfBinWord_bijective.2 T
    rw [F.exp_gval_step2_product g ε]
    refine Fintype.prod_bijective checkIdxOfFin ⟨checkIdxOfFin_injective, checkIdxOfFin_surjective⟩ _ _ ?_
    intro j
    simp only [checkIdxOfFin_mem_finsetOfBinWord]
    generalize ε j = e
    fin_cases e
    · simp [halfSign_zero]; ring_nf
    · simp [halfSign_one]; ring_nf

/-- **原文 `trace_of_check_Vprime` Step 2 の展開の 2 行**:
`Σ_ε exp(ǧ(ε)) = Σ_ε Π_μ exp(γ(θ̃_μ)h(ε(μ))) = Π_μ (exp(γ(θ̃_μ)h(1)) + exp(γ(θ̃_μ)h(0)))`
（人手の `M_col` が Lean の `r + 1`、人手の `μ` が Lean の `checkIdxOfFin j`、人手の和 `Σ_{ε∈{0,1}^𝓜̌}`
（`def_sum_over_binary_words_of_real_numbers`）が具体版 `binaryWordRealSum r`、
人手の `e ∈ {0,1}` を ℝ の元として使う箇所が Lean の `((e : ℕ) : ℝ)`）。 -/
theorem sum_exp_gval_step2_expansion {r : ℕ} (F : CheckFermiSetup (r + 1)) (g : CheckIdx (r + 1) → ℝ) :
    binaryWordRealSum r (fun ε => Real.exp (F.gval g (finsetOfBinWord ε)))
      = ∏ j : Fin (r + 1),
          (Real.exp (g (checkIdxOfFin j) * halfSign 1)
            + Real.exp (g (checkIdxOfFin j) * halfSign 0)) :=
  calc binaryWordRealSum r (fun ε => Real.exp (F.gval g (finsetOfBinWord ε)))
      = binaryWordRealSum r
          (fun ε => ∏ j : Fin (r + 1), Real.exp (g (checkIdxOfFin j) * halfSign (ε j))) := by
        congr 1; funext ε; exact F.exp_gval_step2_product g ε
                                                        -- 直前の鎖（`exp_gval_step2_product`）を各項へ同時に
    _ = ∏ j : Fin (r + 1),
          (Real.exp (g (checkIdxOfFin j) * halfSign 1)
            + Real.exp (g (checkIdxOfFin j) * halfSign 0)) :=
        (expansion_of_finite_product_of_two_term_sums_of_real r
          (fun j e => Real.exp (g (checkIdxOfFin j) * halfSign e))).symm
                                                        -- `expansion_of_finite_product_of_two_term_sums_of_real_numbers`
                                                        -- （`r → M_col`、`j → μ`、`a_j^{(e)} → exp(γ(θ̃_μ)h(e))`）を右辺から左辺へ

/-- **原文 `trace_of_check_Vprime` Step 2 の展開の行に続く 6 行**:
`Π_μ(exp(γh(1)) + exp(γh(0))) = Π_μ(exp(γ·1/2) + exp(γh(0))) = Π_μ(exp(γ·1/2) + exp(γ(−1/2)))
= Π_μ(exp(γ·1/2) + exp(−(γ·1/2))) = Π_μ(exp(γ/2) + exp(−(γ/2))) = Π_μ 2·((exp(γ/2) + exp(−(γ/2)))/2) = Π_μ 2cosh(γ/2)`
（人手の `M_col` が Lean の `r + 1`、人手の `γ(θ̃_μ)` が Lean の `g (checkIdxOfFin j)`、`h` が `halfSign`。
各行は人手どおり各因子へ同時に書き換える。6 段は人手の 6 行と 1 対 1 である）。 -/
theorem prod_step2_cosh {r : ℕ} (g : CheckIdx (r + 1) → ℝ) :
    ∏ j : Fin (r + 1),
        (Real.exp (g (checkIdxOfFin j) * halfSign 1)
          + Real.exp (g (checkIdxOfFin j) * halfSign 0))
      = ∏ j : Fin (r + 1), 2 * Real.cosh (g (checkIdxOfFin j) / 2) :=
  calc ∏ j : Fin (r + 1),
        (Real.exp (g (checkIdxOfFin j) * halfSign 1)
          + Real.exp (g (checkIdxOfFin j) * halfSign 0))
      = ∏ j : Fin (r + 1),
          (Real.exp (g (checkIdxOfFin j) * (1 / 2))
            + Real.exp (g (checkIdxOfFin j) * halfSign 0)) := by
        rw [halfSign_one]                               -- `def_half_sign_of_binary_value` の `h(1) := ½` を各因子へ同時に
    _ = ∏ j : Fin (r + 1),
          (Real.exp (g (checkIdxOfFin j) * (1 / 2))
            + Real.exp (g (checkIdxOfFin j) * (-(1 / 2)))) := by
        rw [halfSign_zero]                              -- `def_half_sign_of_binary_value` の `h(0) := −(½)` を各因子へ同時に
    _ = ∏ j : Fin (r + 1),
          (Real.exp (g (checkIdxOfFin j) * (1 / 2))
            + Real.exp (-(g (checkIdxOfFin j) * (1 / 2)))) := by
        refine Finset.prod_congr rfl fun j _ => ?_
        rw [real_times_negation_is_negation_of_product (g (checkIdxOfFin j)) (1 / 2)]
                                                        -- `real_times_negation_is_negation_of_product`（`x → γ(θ̃_μ)`、`t → 1/2`）を各因子へ同時に
    _ = ∏ j : Fin (r + 1),
          (Real.exp (g (checkIdxOfFin j) / 2) + Real.exp (-(g (checkIdxOfFin j) / 2))) := by
        refine Finset.prod_congr rfl fun j _ => ?_
        rw [real_times_half_is_quotient_by_two (g (checkIdxOfFin j))]
                                                        -- `real_times_half_is_quotient_by_two`（`a → γ(θ̃_μ)`）を各因子の 2 箇所へ同時に
    _ = ∏ j : Fin (r + 1),
          2 * ((Real.exp (g (checkIdxOfFin j) / 2) + Real.exp (-(g (checkIdxOfFin j) / 2))) / 2) := by
        refine Finset.prod_congr rfl fun j _ => ?_
        rw [real_twice_quotient_by_two_is_original
          (Real.exp (g (checkIdxOfFin j) / 2) + Real.exp (-(g (checkIdxOfFin j) / 2)))]
                                                        -- `real_twice_quotient_by_two_is_original`
                                                        -- （`b → exp(γ(θ̃_μ)/2) + exp(−γ(θ̃_μ)/2)`）を右辺から左辺へ、各因子へ同時に
    _ = ∏ j : Fin (r + 1), 2 * Real.cosh (g (checkIdxOfFin j) / 2) := by
        refine Finset.prod_congr rfl fun j _ => ?_
        rw [← Real.cosh_eq]                             -- `def_cosh_sinh` の `cosh`（`x → γ(θ̃_μ)/2`）を各因子へ同時に、右辺から左辺へ
                                                        -- （`def_cosh_sinh` は Lean で定義し直していない。mathlib の `Real.cosh` の
                                                        -- 等式 `Real.cosh_eq` が、人手の定義の式そのものとしてその役を担う）

/-- `∑_ε e^{ǧ(ε)} = ∏_μ 2 cosh(γ(θ~_μ)/2)`（mathlib の `Finset.prod_add`・`Real.cosh_eq` で閉じる）。
人手の行とは 1 対 1 でなく、このファイルでは人手の範囲外の `M = 0` の `trace_Vprime` だけが使う
（人手の範囲 `M = r + 1` の Step 2 は `sum_exp_gval_step2_expansion`・`prod_step2_cosh`）。 -/
theorem sum_exp_gval (g : CheckIdx M → ℝ) :
    ∑ T : Finset (CheckIdx M), Real.exp (F.gval g T)
      = ∏ i : CheckIdx M, (2 * Real.cosh (g i / 2)) := by
  classical
  have hprod : ∏ i : CheckIdx M, (Real.exp (g i / 2) + Real.exp (-(g i / 2)))
      = ∑ T ∈ (Finset.univ : Finset (CheckIdx M)).powerset,
          (∏ i ∈ T, Real.exp (g i / 2)) * ∏ i ∈ Finset.univ \ T, Real.exp (-(g i / 2)) :=
    Finset.prod_add _ _ _
  have hsplit : ∀ T : Finset (CheckIdx M),
      (∏ i : CheckIdx M, (if i ∈ T then Real.exp (g i / 2) else Real.exp (-(g i / 2))))
        = (∏ i ∈ T, Real.exp (g i / 2)) * ∏ i ∈ Finset.univ \ T, Real.exp (-(g i / 2)) := by
    intro T
    rw [Finset.prod_ite]
    congr 1
    · congr 1
      ext i
      simp
    · congr 1
      ext i
      simp [Finset.mem_sdiff]
  calc ∑ T : Finset (CheckIdx M), Real.exp (F.gval g T)
      = ∑ T : Finset (CheckIdx M),
          (∏ i ∈ T, Real.exp (g i / 2)) * ∏ i ∈ Finset.univ \ T, Real.exp (-(g i / 2)) := by
        refine Finset.sum_congr rfl fun T _ => ?_
        rw [F.exp_gval_eq_prod g T, hsplit T]
    _ = ∏ i : CheckIdx M, (Real.exp (g i / 2) + Real.exp (-(g i / 2))) := by
        rw [hprod, Finset.powerset_univ]
    _ = ∏ i : CheckIdx M, (2 * Real.cosh (g i / 2)) := by
        refine Finset.prod_congr rfl fun i _ => ?_
        rw [Real.cosh_eq]
        ring

/-- **原文 `trace_of_check_Vprime` Step 1** の 8 行の鎖:
`tr(V̌') = tr(V̌'I) = tr(V̌'Σ_εQ̌_ε) = tr(Σ_εV̌'Q̌_ε) = Σ_εtr(V̌'Q̌_ε) = Σ_εtr(e^{ǧ(ε)}Q̌_ε) = Σ_εe^{ǧ(ε)}tr(Q̌_ε)
= Σ_εe^{ǧ(ε)}1_ℂ = Σ_εe^{ǧ(ε)}`（人手の `M_col` が Lean の `r + 1`）。4 行目の直後に、複素数の和を `NecSuf.binWordSum` から
具体版 `binaryWordComplexSum` へ付け替える運ぶ段（人手の行は無い）を置く。 -/
theorem trace_Vprime_step1 {r : ℕ} (F : CheckFermiSetup (r + 1)) (g : CheckIdx (r + 1) → ℝ) :
    (F.Vprime g).trace
      = binaryWordComplexSum r (fun ε => ((Real.exp (F.gval g (finsetOfBinWord ε)) : ℝ) : ℂ)) :=
  calc (F.Vprime g).trace
      = (F.Vprime g * 1).trace := by rw [mul_identity_matrix_tensorPow]
                                                        -- `identity_matrix_is_right_unit_of_mat_mult`（`A → V̌'`）を右辺から左辺へ
    _ = (F.Vprime g * NecSuf.binWordSum r (fun ε => F.Qproj (finsetOfBinWord ε))).trace := by
        rw [sum_Qproj_step2 F]                          -- `check_joint_eigenspace_decomposition` (2) を右辺から左辺へ
    _ = (NecSuf.binWordSum r (fun ε => F.Vprime g * F.Qproj (finsetOfBinWord ε))).trace := by
        rw [mul_binWordSum_tensorPow]                   -- `sum_over_binary_words_distributes_in_right_factor`
                                                        -- （`C → V̌'`、`X_ε → Q̌_ε`）
    _ = NecSuf.binWordSum r (fun ε => (F.Vprime g * F.Qproj (finsetOfBinWord ε)).trace) :=
        trace_binWordSum_tensorPow r _                  -- `trace_of_sum_over_binary_words`（`B_ε → V̌'Q̌_ε`）
    _ = binaryWordComplexSum r (fun ε => (F.Vprime g * F.Qproj (finsetOfBinWord ε)).trace) :=
        (binaryWordComplexSum_eq_binWordSum r _).symm   -- 人手の複素数の和の Lean の二つの表し方を付け替える（運ぶ段。人手の行は無い）
    _ = binaryWordComplexSum r
          (fun ε => ((((Real.exp (F.gval g (finsetOfBinWord ε)) : ℝ) : ℂ)) • F.Qproj (finsetOfBinWord ε)).trace) := by
        congr 1; funext ε; rw [F.Vprime_mul_Qproj]      -- `eigenvalues_of_check_Vprime` を各項へ同時に
    _ = binaryWordComplexSum r
          (fun ε => (((Real.exp (F.gval g (finsetOfBinWord ε)) : ℝ) : ℂ)) * (F.Qproj (finsetOfBinWord ε)).trace) := by
        congr 1; funext ε; exact trace_smul_tensorPow _ _
                                                        -- `trace_of_scalar_multiple`（`α → (e^{ǧ(ε)})_ℂ`、`A → Q̌_ε`）を各項へ同時に
    _ = binaryWordComplexSum r (fun ε => (((Real.exp (F.gval g (finsetOfBinWord ε)) : ℝ) : ℂ)) * 1) := by
        congr 1; funext ε; rw [F.trace_Qproj]           -- `check_joint_eigenspace_decomposition` (4) の `tr(Q̌_ε) = 1` を各項へ同時に
    _ = binaryWordComplexSum r (fun ε => ((Real.exp (F.gval g (finsetOfBinWord ε)) : ℝ) : ℂ)) := by
        congr 1; funext ε; exact complex_numbers_form_a_field_mul_one _             -- `1_ℂ` は積の単位元（`complex_numbers_form_a_field`）を各項へ同時に

/-- 人手の範囲外の `M = 0` の `tr(V̌') = Σ_T e^{ǧ(T)}`（mathlib の `Matrix.trace_sum`・`Matrix.trace_smul` で閉じる）。 -/
theorem trace_Vprime_eq_finset_sum_of_mathlib (g : CheckIdx M → ℝ) :
    (F.Vprime g).trace = ((∑ T : Finset (CheckIdx M), Real.exp (F.gval g T) : ℝ) : ℂ) := by
  classical
  calc (F.Vprime g).trace
      = (∑ T : Finset (CheckIdx M), F.Vprime g * F.Qproj T).trace := by
        rw [← Finset.mul_sum, F.sum_Qproj, mul_one]
    _ = ∑ T : Finset (CheckIdx M), (F.Vprime g * F.Qproj T).trace := Matrix.trace_sum _ _
    _ = ∑ T : Finset (CheckIdx M), ((Real.exp (F.gval g T) : ℝ) : ℂ) := by
        refine Finset.sum_congr rfl fun T _ => ?_
        rw [F.Vprime_mul_Qproj g T, Matrix.trace_smul, F.trace_Qproj T, smul_eq_mul, mul_one]
    _ = ((∑ T : Finset (CheckIdx M), Real.exp (F.gval g T) : ℝ) : ℂ) := by push_cast; ring

/-- `tr(V̌') = (∏_{μ∈𝓜̌} 2 cosh(γ(θ~_μ)/2))_ℂ`（積の添字が `𝓜̌`。**前因子 `2^{M-m}` は無い**）。
人手の主張は積の添字を `{1, …, M_col}` に取る Step 5 の鎖（`trace_Vprime_step5`）で、この定理に対応する人手の行は無い。
`M = r + 1` では Step 1 の鎖 `trace_Vprime_step1`、`binaryWordComplexSum_ofReal`、`sum_exp_gval_step2_expansion`、`prod_step2_cosh` を順に通し、
最後の段で積の添字を `𝓜̌` へ戻す（運ぶ段）。このファイルで使うのは人手の範囲外の `M = 0` の枝（`trace_Vprime_eq_finset_sum_of_mathlib` と
`sum_exp_gval` で閉じる）だけである。 -/
theorem trace_Vprime (g : CheckIdx M → ℝ) :
    (F.Vprime g).trace = ((∏ i : CheckIdx M, (2 * Real.cosh (g i / 2)) : ℝ) : ℂ) := by
  match M, F, g with
  | 0, F, g => rw [F.trace_Vprime_eq_finset_sum_of_mathlib g, F.sum_exp_gval g]
  | r + 1, F, g =>
    calc (F.Vprime g).trace
        = binaryWordComplexSum r (fun ε => ((Real.exp (F.gval g (finsetOfBinWord ε)) : ℝ) : ℂ)) :=
          trace_Vprime_step1 F g                        -- Step 1 の鎖
      _ = ((binaryWordRealSum r (fun ε => Real.exp (F.gval g (finsetOfBinWord ε))) : ℝ) : ℂ) :=
          binaryWordComplexSum_ofReal r _               -- Step 2 の 1 行目: `real_inclusion_preserves_sum_over_binary_words`
                                                        -- （`x_ε → exp(ǧ(ε))`）
      _ = ((∏ j : Fin (r + 1),
              (Real.exp (g (checkIdxOfFin j) * halfSign 1)
                + Real.exp (g (checkIdxOfFin j) * halfSign 0)) : ℝ) : ℂ) := by
          rw [sum_exp_gval_step2_expansion F g]         -- Step 2 の指数法則の 3 行と展開の 2 行
      _ = ((∏ j : Fin (r + 1), 2 * Real.cosh (g (checkIdxOfFin j) / 2) : ℝ) : ℂ) := by
          rw [prod_step2_cosh g]                        -- Step 2 の展開の行に続く 6 行
      _ = ((∏ i : CheckIdx (r + 1), (2 * Real.cosh (g i / 2)) : ℝ) : ℂ) :=
          congrArg (fun x : ℝ => (x : ℂ))
            (Fintype.prod_bijective checkIdxOfFin ⟨checkIdxOfFin_injective, checkIdxOfFin_surjective⟩ _ _
              fun _ => rfl)                             -- 積の添字を `μ = finIndexToZZ M j` の全単射で `𝓜̌` へ戻す（運ぶ段。人手の行は無い）

/-- **原文 `trace_of_check_Vprime` Step 3 のトレースの 9 行の鎖**:
`tr((V̌')^{-1}) = tr((V̌')^{-1}I) = tr((V̌')^{-1}Σ_εQ̌_ε) = tr(Σ_ε(V̌')^{-1}Q̌_ε) = Σ_εtr((V̌')^{-1}Q̌_ε)
= Σ_εtr((exp(−ǧ(ε)))_ℂQ̌_ε) = Σ_ε(exp(−ǧ(ε)))_ℂtr(Q̌_ε) = Σ_ε(exp(−ǧ(ε)))_ℂ1_ℂ = Σ_ε(exp(−ǧ(ε)))_ℂ
= (Σ_εexp(−ǧ(ε)))_ℂ`（人手の `M_col` が Lean の `r + 1`、人手の `(V̌')^{-1}` が `↑(F.VprimeUnits g)⁻¹`）。
1〜8 行は Step 1 の鎖 `trace_Vprime_step1` と同じ根拠で、5 行目だけが `eigenvalues_of_check_Vprime` の代わりに
`eigenvalues_of_inverse_of_check_Vprime`（`Vprime_inv_mul_Qproj`）を引く。9 行目は Step 2 の 1 行目と同じ
`real_inclusion_preserves_sum_over_binary_words`（`binaryWordComplexSum_ofReal`）である。4 行目の直後に、Step 1 と同じく
複素数の和を `binaryWordComplexSum` へ付け替える運ぶ段（人手の行は無い）を置く。 -/
theorem trace_Vprime_inv_step3 {r : ℕ} (F : CheckFermiSetup (r + 1)) (g : CheckIdx (r + 1) → ℝ) :
    ((((F.VprimeUnits g)⁻¹ : (TensorPow (r + 1))ˣ) : TensorPow (r + 1))).trace
      = ((binaryWordRealSum r (fun ε => Real.exp (-(F.gval g (finsetOfBinWord ε)))) : ℝ) : ℂ) :=
  calc ((((F.VprimeUnits g)⁻¹ : (TensorPow (r + 1))ˣ) : TensorPow (r + 1))).trace
      = ((((F.VprimeUnits g)⁻¹ : (TensorPow (r + 1))ˣ) : TensorPow (r + 1)) * 1).trace := by
        rw [mul_identity_matrix_tensorPow]              -- `identity_matrix_is_right_unit_of_mat_mult`（`A → (V̌')^{-1}`）を右辺から左辺へ
    _ = ((((F.VprimeUnits g)⁻¹ : (TensorPow (r + 1))ˣ) : TensorPow (r + 1))
          * NecSuf.binWordSum r (fun ε => F.Qproj (finsetOfBinWord ε))).trace := by
        rw [sum_Qproj_step2 F]                          -- `check_joint_eigenspace_decomposition` (2) を右辺から左辺へ
    _ = (NecSuf.binWordSum r (fun ε =>
          (((F.VprimeUnits g)⁻¹ : (TensorPow (r + 1))ˣ) : TensorPow (r + 1)) * F.Qproj (finsetOfBinWord ε))).trace := by
        rw [mul_binWordSum_tensorPow]                   -- `sum_over_binary_words_distributes_in_right_factor`
                                                        -- （`C → (V̌')^{-1}`、`X_ε → Q̌_ε`）
    _ = NecSuf.binWordSum r (fun ε =>
          ((((F.VprimeUnits g)⁻¹ : (TensorPow (r + 1))ˣ) : TensorPow (r + 1)) * F.Qproj (finsetOfBinWord ε)).trace) :=
        trace_binWordSum_tensorPow r _                  -- `trace_of_sum_over_binary_words`（`B_ε → (V̌')^{-1}Q̌_ε`）
    _ = binaryWordComplexSum r (fun ε =>
          ((((F.VprimeUnits g)⁻¹ : (TensorPow (r + 1))ˣ) : TensorPow (r + 1)) * F.Qproj (finsetOfBinWord ε)).trace) :=
        (binaryWordComplexSum_eq_binWordSum r _).symm   -- 人手の複素数の和の Lean の二つの表し方を付け替える（運ぶ段。人手の行は無い）
    _ = binaryWordComplexSum r (fun ε =>
          ((((Real.exp (-(F.gval g (finsetOfBinWord ε))) : ℝ) : ℂ)) • F.Qproj (finsetOfBinWord ε)).trace) := by
        congr 1; funext ε; rw [F.Vprime_inv_mul_Qproj]  -- `eigenvalues_of_inverse_of_check_Vprime` を各項へ同時に
    _ = binaryWordComplexSum r (fun ε =>
          (((Real.exp (-(F.gval g (finsetOfBinWord ε))) : ℝ) : ℂ)) * (F.Qproj (finsetOfBinWord ε)).trace) := by
        congr 1; funext ε; exact trace_smul_tensorPow _ _
                                                        -- `trace_of_scalar_multiple`（`α → (exp(−ǧ(ε)))_ℂ`、`A → Q̌_ε`）を各項へ同時に
    _ = binaryWordComplexSum r (fun ε => (((Real.exp (-(F.gval g (finsetOfBinWord ε))) : ℝ) : ℂ)) * 1) := by
        congr 1; funext ε; rw [F.trace_Qproj]           -- `check_joint_eigenspace_decomposition` (4) の `tr(Q̌_ε) = 1` を各項へ同時に
    _ = binaryWordComplexSum r (fun ε => ((Real.exp (-(F.gval g (finsetOfBinWord ε))) : ℝ) : ℂ)) := by
        congr 1; funext ε; exact complex_numbers_form_a_field_mul_one _             -- `1_ℂ` は積の単位元（`complex_numbers_form_a_field`）を各項へ同時に
    _ = ((binaryWordRealSum r (fun ε => Real.exp (-(F.gval g (finsetOfBinWord ε)))) : ℝ) : ℂ) :=
        binaryWordComplexSum_ofReal r _                 -- `real_inclusion_preserves_sum_over_binary_words`（`x_ε → exp(−ǧ(ε))`）

/-- **原文 `trace_of_check_Vprime` Step 3 の冒頭の 5 行の鎖**:
`exp(−ǧ(ε)) = exp(−Σ_{μ∈𝓜̌} γ(θ̃_μ)h(ε(μ))) = exp(−Σ_μ γ(θ̃_μ)h(ε(μ))) = exp(Σ_μ −(γ(θ̃_μ)h(ε(μ)))) = exp(Σ_μ (−γ(θ̃_μ))h(ε(μ)))
= Π_μ exp((−γ(θ̃_μ))h(ε(μ)))`（人手の `M_col`・`μ`・`ε(μ)` の読み替えは `exp_gval_step2_product` と同じ）。 -/
theorem exp_neg_gval_step3_product {r : ℕ} (F : CheckFermiSetup (r + 1)) (g : CheckIdx (r + 1) → ℝ)
    (ε : Fin (r + 1) → Fin 2) :
    Real.exp (-(F.gval g (finsetOfBinWord ε)))
      = ∏ j : Fin (r + 1), Real.exp ((-(g (checkIdxOfFin j))) * halfSign (ε j)) := by
  have hterm : ∀ j : Fin (r + 1),
      g (checkIdxOfFin j) * halfSign (ε j)
        = g (checkIdxOfFin j) * halfSign (binOfMem (finsetOfBinWord ε) (checkIdxOfFin j)) := by
    intro j
    rw [binOfMem_finsetOfBinWord]
  calc Real.exp (-(F.gval g (finsetOfBinWord ε)))
      = Real.exp (-(∑ i : CheckIdx (r + 1),
          g i * halfSign (binOfMem (finsetOfBinWord ε) i))) := by
        rw [gval]                                       -- `eigenvalues_of_check_Vprime` の `ǧ` の定義
    _ = Real.exp (-(∑ j : Fin (r + 1), g (checkIdxOfFin j) * halfSign (ε j))) :=
        congrArg (fun s : ℝ => Real.exp (-s))
          (Fintype.sum_bijective checkIdxOfFin ⟨checkIdxOfFin_injective, checkIdxOfFin_surjective⟩ _ _ hterm).symm
                                                        -- `def_sum_over_check_index_set`（`Σ_{μ∈𝓜̌}` を `Σ_{μ=1}^{M_col}` へ。
                                                        -- Lean は `μ = finIndexToZZ M j` の全単射で添字を付け替える）
    _ = Real.exp (∑ j : Fin (r + 1), -(g (checkIdxOfFin j) * halfSign (ε j))) := by
        rw [finite_sum_of_negated_real_numbers_succ r]  -- `finite_sum_of_negated_real_numbers`（`m → M_col`、`j → μ`、
                                                        -- `x_j → γ(θ̃_μ)h(ε(μ))`）を右辺から左辺へ
    _ = Real.exp (∑ j : Fin (r + 1), (-(g (checkIdxOfFin j))) * halfSign (ε j)) := by
        refine congrArg Real.exp (Finset.sum_congr rfl fun j _ => ?_)
        exact (real_negation_times_is_negation_of_product _ _).symm
                                                        -- `real_negation_times_is_negation_of_product`（`x → γ(θ̃_μ)`、`t → h(ε(μ))`）を右辺から左辺へ各項へ同時に
    _ = ∏ j : Fin (r + 1), Real.exp ((-(g (checkIdxOfFin j))) * halfSign (ε j)) :=
        real_exp_of_finite_sum r _                      -- `real_exp_of_finite_sum`（`m → M_col`、`j → μ`、`x_j → (−γ(θ̃_μ))h(ε(μ))`）

/-- **原文 `trace_of_check_Vprime` Step 3 のトレースの鎖の 10・11 行目**（`(·)_ℂ` の中身）:
`Σ_ε exp(−ǧ(ε)) = Σ_ε Π_μ exp((−γ(θ̃_μ))h(ε(μ))) = Π_μ (exp((−γ(θ̃_μ))h(1)) + exp((−γ(θ̃_μ))h(0)))`
（`sum_exp_gval_step2_expansion` と同じ並び。1 行目は `exp_neg_gval_step3_product` を各項へ）。 -/
theorem sum_exp_neg_gval_step3_expansion {r : ℕ} (F : CheckFermiSetup (r + 1)) (g : CheckIdx (r + 1) → ℝ) :
    binaryWordRealSum r (fun ε => Real.exp (-(F.gval g (finsetOfBinWord ε))))
      = ∏ j : Fin (r + 1),
          (Real.exp ((-(g (checkIdxOfFin j))) * halfSign 1)
            + Real.exp ((-(g (checkIdxOfFin j))) * halfSign 0)) :=
  calc binaryWordRealSum r (fun ε => Real.exp (-(F.gval g (finsetOfBinWord ε))))
      = binaryWordRealSum r
          (fun ε => ∏ j : Fin (r + 1), Real.exp ((-(g (checkIdxOfFin j))) * halfSign (ε j))) := by
        congr 1; funext ε; exact F.exp_neg_gval_step3_product g ε
                                                        -- 冒頭の `exp(−ǧ(ε))` の鎖（`exp_neg_gval_step3_product`）を各項へ同時に
    _ = ∏ j : Fin (r + 1),
          (Real.exp ((-(g (checkIdxOfFin j))) * halfSign 1)
            + Real.exp ((-(g (checkIdxOfFin j))) * halfSign 0)) :=
        (expansion_of_finite_product_of_two_term_sums_of_real r
          (fun j e => Real.exp ((-(g (checkIdxOfFin j))) * halfSign e))).symm
                                                        -- `expansion_of_finite_product_of_two_term_sums_of_real_numbers`
                                                        -- （`r → M_col`、`j → μ`、`a_j^{(e)} → exp((−γ(θ̃_μ))h(e))`）を右辺から左辺へ

/-- **原文 `trace_of_check_Vprime` Step 3**: `tr((V̌')^{-1}) = tr(V̌')`。
左辺の `F.Vprime (fun i => -(g i))` は人手の `(V̌')^{-1}` の Lean の表し方で、`VprimeUnits_inv` で `↑(F.VprimeUnits g)⁻¹` と付け替える。
人手の範囲 `M = r + 1` では、付け替えたあとトレースの鎖の 1〜9 行目 `trace_Vprime_inv_step3`、10・11 行目
`sum_exp_neg_gval_step3_expansion`、続く 6 行 `prod_step2_cosh`（`g → fun i => -(g i)`）を順に通り、残りの 5 行（ℝ の `(−a)/2 = −(a/2)`、
`cosh_is_even`、Step 2 の鎖を右辺から左辺へ、`real_inclusion_preserves_sum_over_binary_words` を右辺から左辺へ、Step 1 の鎖を右辺から左辺へ）と
1 対 1 の 5 段で `tr(V̌')` に戻る。人手の範囲外の `M = 0` は `trace_Vprime` と `Real.cosh_neg` で閉じる。 -/
theorem trace_Vprime_inv (g : CheckIdx M → ℝ) :
    (F.Vprime (fun i => -(g i))).trace = (F.Vprime g).trace := by
  match M, F, g with
  | 0, F, g =>
    rw [F.trace_Vprime, F.trace_Vprime]
    exact congrArg (fun x : ℝ => (x : ℂ)) (Finset.prod_congr rfl fun i _ => by
      rw [show -(g i) / 2 = -(g i / 2) by ring, Real.cosh_neg])
  | r + 1, F, g =>
    calc (F.Vprime (fun i => -(g i))).trace
        = ((((F.VprimeUnits g)⁻¹ : (TensorPow (r + 1))ˣ) : TensorPow (r + 1))).trace := by
          rw [F.VprimeUnits_inv g]                      -- 人手の `(V̌')^{-1}` の Lean の二つの表し方を付け替える（運ぶ段。人手の行は無い）
      _ = ((binaryWordRealSum r (fun ε => Real.exp (-(F.gval g (finsetOfBinWord ε)))) : ℝ) : ℂ) :=
          trace_Vprime_inv_step3 F g                    -- Step 3 のトレースの鎖
      _ = ((∏ j : Fin (r + 1),
              (Real.exp ((-(g (checkIdxOfFin j))) * halfSign 1)
                + Real.exp ((-(g (checkIdxOfFin j))) * halfSign 0)) : ℝ) : ℂ) := by
          rw [sum_exp_neg_gval_step3_expansion F g]     -- トレースの鎖の 10・11 行目
      _ = ((∏ j : Fin (r + 1), 2 * Real.cosh ((-(g (checkIdxOfFin j))) / 2) : ℝ) : ℂ) :=
          congrArg (fun x : ℝ => (x : ℂ)) (prod_step2_cosh (fun i => -(g i)))
                                                        -- 続く 6 行（Step 2 の 6 行を `γ(θ̃_μ) → −γ(θ̃_μ)` で）
      _ = ((∏ j : Fin (r + 1), 2 * Real.cosh (-(g (checkIdxOfFin j) / 2)) : ℝ) : ℂ) :=
          congrArg (fun x : ℝ => (x : ℂ)) (Finset.prod_congr rfl fun j _ => by
            rw [neg_div (2 : ℝ) (g (checkIdxOfFin j))])  -- ℝ で `(−a)/2 = −(a/2)`（`a → γ(θ̃_μ)`）を各因子へ同時に
      _ = ((∏ j : Fin (r + 1), 2 * Real.cosh (g (checkIdxOfFin j) / 2) : ℝ) : ℂ) :=
          congrArg (fun x : ℝ => (x : ℂ)) (Finset.prod_congr rfl fun j _ => by
            rw [cosh_is_even (g (checkIdxOfFin j) / 2)]) -- `cosh_is_even`（`x → γ(θ̃_μ)/2`）を各因子へ同時に
      _ = ((binaryWordRealSum r (fun ε => Real.exp (F.gval g (finsetOfBinWord ε))) : ℝ) : ℂ) := by
          rw [sum_exp_gval_step2_expansion F g, prod_step2_cosh g]
                                                        -- Step 2 の `Σ_ε exp(ǧ(ε)) = Π_μ 2cosh(γ(θ̃_μ)/2)` の鎖
                                                        -- （展開までの `sum_exp_gval_step2_expansion` と続く 6 行の `prod_step2_cosh`）を右辺から左辺へ
      _ = binaryWordComplexSum r (fun ε => ((Real.exp (F.gval g (finsetOfBinWord ε)) : ℝ) : ℂ)) :=
          (binaryWordComplexSum_ofReal r _).symm        -- `real_inclusion_preserves_sum_over_binary_words`（`x_ε → exp(ǧ(ε))`）を右辺から左辺へ
      _ = (F.Vprime g).trace :=
          (trace_Vprime_step1 F g).symm                 -- Step 1 の `tr(V̌') = Σ_ε (exp(ǧ(ε)))_ℂ` の鎖を右辺から左辺へ

/-- **原文 `trace_of_check_Vprime` Step 4 の各 `μ` の 3 行の鎖**:
`2cosh(γ(θ̃_μ)/2) ≥ 2·1 = 2 > 0`（人手の `γ(θ̃_μ)` が Lean の `x`）。3 段は人手の 3 行と 1 対 1 である。
人手は鎖の前に `gamma_theta_tilde_mu_positive` で `γ(θ̃_μ) ∈ ℝ_{>0}` を述べるが、鎖はその正値性を使わない（`x` は任意の実数でよい）。 -/
theorem two_cosh_half_step4 (x : ℝ) : 2 * Real.cosh (x / 2) > 0 :=
  calc 2 * Real.cosh (x / 2)
      ≥ 2 * 1 := mul_le_mul_of_nonneg_left (cosh_at_least_one (x / 2)) two_pos.le
                                                        -- `cosh_at_least_one`（`x → γ(θ̃_μ)/2`）の両辺に `2 > 0` を掛ける
    _ = 2 := mul_one 2                                  -- `2·1 = 2`
    _ > 0 := two_pos                                    -- `2 > 0`

/-- **原文 `trace_of_check_Vprime` Step 5** の 3 行の鎖:
`tr(V̌') = Σ_ε (exp(ǧ(ε)))_ℂ = (Σ_ε exp(ǧ(ε)))_ℂ = (Π_{μ=1}^{M_col} 2cosh(γ(θ̃_μ)/2))_ℂ`
（人手の `M_col` が Lean の `r + 1`、人手の `Π_{μ=1}^{M_col}` が `∏ j : Fin (r + 1)`、人手の `γ(θ̃_μ)` が `g (checkIdxOfFin j)`）。
3 段は人手の 3 行と 1 対 1 である。3 段目の「Step 2 の鎖」は、Step 2 の展開までの `sum_exp_gval_step2_expansion` と続く 6 行の
`prod_step2_cosh` を続けて当てる（Step 3 の 20 行目と同じ当て方で、向きが逆）。 -/
theorem trace_Vprime_step5 {r : ℕ} (F : CheckFermiSetup (r + 1)) (g : CheckIdx (r + 1) → ℝ) :
    (F.Vprime g).trace = ((∏ j : Fin (r + 1), 2 * Real.cosh (g (checkIdxOfFin j) / 2) : ℝ) : ℂ) :=
  calc (F.Vprime g).trace
      = binaryWordComplexSum r (fun ε => ((Real.exp (F.gval g (finsetOfBinWord ε)) : ℝ) : ℂ)) :=
        trace_Vprime_step1 F g                          -- Step 1 の `tr(V̌') = Σ_ε (exp(ǧ(ε)))_ℂ` の鎖
    _ = ((binaryWordRealSum r (fun ε => Real.exp (F.gval g (finsetOfBinWord ε))) : ℝ) : ℂ) :=
        binaryWordComplexSum_ofReal r _                 -- `real_inclusion_preserves_sum_over_binary_words`（`r → M_col`、`x_ε → exp(ǧ(ε))`）
    _ = ((∏ j : Fin (r + 1), 2 * Real.cosh (g (checkIdxOfFin j) / 2) : ℝ) : ℂ) := by
        rw [sum_exp_gval_step2_expansion F g, prod_step2_cosh g]
                                                        -- Step 2 の `Σ_ε exp(ǧ(ε)) = Π_μ 2cosh(γ(θ̃_μ)/2)` の鎖

/-- **原文 `trace_of_check_Vprime` Step 4 の最後の不等号**:
`Π_{μ=1}^{M_col} 2cosh(γ(θ̃_μ)/2) > 0`（ℝ）。`finite_product_of_positive_reals_is_positive`
（`m → M_col`、`j → μ`、`r_μ → 2cosh(γ(θ̃_μ)/2)`。具体版 `Ising2D.finite_product_of_positive_reals_is_positive`）の仮定に、
各 `μ` の鎖と 1 対 1 の `two_cosh_half_step4` を当てる 1 段で、人手の 1 行と 1 対 1 である。 -/
theorem prod_two_cosh_half_pos_step4 {r : ℕ} (g : CheckIdx (r + 1) → ℝ) :
    ∏ j : Fin (r + 1), 2 * Real.cosh (g (checkIdxOfFin j) / 2) > 0 :=
  finite_product_of_positive_reals_is_positive r _ fun j => two_cosh_half_step4 (g (checkIdxOfFin j))
                                                        -- `finite_product_of_positive_reals_is_positive`（`m → M_col`、`j → μ`、
                                                        -- `r_μ → 2cosh(γ(θ̃_μ)/2)`）に、各 `μ` の鎖 `r_μ > 0` を当てる

/-- **原文 `trace_of_check_Vprime` の主張のうち `tr(V̌') = (Π_μ 2cosh(γ(θ̃_μ)/2))_ℂ`、`Π_μ 2cosh(γ(θ̃_μ)/2) ∈ ℝ_{>0}`**
を `∃ r ∈ ℝ_{>0}, tr(V̌') = (r)_ℂ` の形で述べたもの。人手の範囲 `M = r + 1` では、`r` に人手の積 `Π_{μ=1}^{M_col}`
（`∏ j : Fin (r + 1)`）を取り、正値性は Step 4 の最後の不等号 `prod_two_cosh_half_pos_step4`、等号は Step 5 の鎖
`trace_Vprime_step5` で、どちらも人手の行と 1 対 1 である。人手の範囲外の `M = 0`（空の積）は `trace_Vprime` と mathlib の `Finset.prod_pos` で閉じる。 -/
theorem trace_Vprime_pos (g : CheckIdx M → ℝ) :
    ∃ r : ℝ, 0 < r ∧ (F.Vprime g).trace = (r : ℂ) := by
  match M, F, g with
  | 0, F, g =>
    exact ⟨∏ i : CheckIdx 0, (2 * Real.cosh (g i / 2)),
      Finset.prod_pos fun i _ => two_cosh_half_step4 (g i), F.trace_Vprime g⟩
  | r + 1, F, g =>
    exact ⟨∏ j : Fin (r + 1), 2 * Real.cosh (g (checkIdxOfFin j) / 2),
      prod_two_cosh_half_pos_step4 g,                   -- Step 4 の最後の不等号
      trace_Vprime_step5 F g⟩                           -- Step 5 の鎖

end CheckFermiSetup

end Ising2D
