/-
# `κ := 2K_1 - 2K_2^*`、`A := sinh 2K_1 sinh 2K_2^*` と臨界条件

人手証明（正本は `structured-latex/content/critical_point_and_log_divergence.ts`）:
- `critical_002_definition_kappa`（ラベル `def_kappa`）
- `critical_002a_definition_critical_sinh_product_A`（ラベル `def_critical_sinh_product_A`）
- `critical_003_claim_gamma_kappa_identity`（ラベル `gamma_kappa_identity`）
- `critical_004_claim_critical_point_iff_kappa_zero`（ラベル `critical_point_iff_kappa_zero`）
- `critical_005_claim_isotropic_setting`（ラベル `isotropic_A_equals_one`）
- `critical_point_definition_isotropic_dual_coupling`（ラベル `def_isotropic_dual_coupling`。`Kstar`。`def_second_dual_coupling_constant` と同じ関数で、このファイルでは定義しない）
- `critical_point_definition_isotropic_kappa_of_K`（ラベル `def_isotropic_kappa_of_K`。`kappaK`）
- `critical_point_claim_isotropic_kappa_equals_kappa_of_K`（ラベル `isotropic_kappa_equals_kappa_of_K`。`kappaP_isoParam`）
- `critical_point_claim_isotropic_gamma_in_kappa`（ラベル `isotropic_gamma_in_kappa`。`gammaFn_isoParam`）

**具体版**（人手証明と同じ抽象度）。`γ` は 012 章で形式化済みの `Ising2D.gammaFn`
（`EigenvalueProblem/DiagonalizationAndExponentialForm/ClaimGamma1LowerBound.lean`）をそのまま使う。

## 原文との対応で明示した前提

`K^*` は `def_second_dual_coupling_constant` の `Ising2D.Kstar`（`-(1/2) log(tanh K)`）だけを使う。
人手の `isotropic_A_equals_one` の鎖の最後の行が `second_dual_coupling_relation` から引く
`sinh 2K_2 sinh 2K_2^* = 1` は、`duality_c2_star_eq_s2_star_c2` の第一式 `s2star_eq_inv_s2`
（`sinh 2K^* = 1/sinh 2K`）から得る（`sinh_two_mul_sinh_two_Kstar`）。人手の
`isotropic_kappa_equals_kappa_of_K` の準備 `K_2^* = K^*` は `isoParam_K2star` に当たる。
-/
import Ising2D.MathematicalTools.TrigonometricEstimatesFiniteSumsAndIntegrals.DefinitionSqrtOfNonnegativeReal
import Ising2D.EigenvalueProblem.DiagonalizationAndExponentialForm.ClaimGamma1LowerBound
import Ising2D.MathematicalTools.RealSquareRootExponentialAndHyperbolicFunctions.ClaimCoshAdditionAndHalfAngle
import Ising2D.MathematicalTools.RealSquareRootExponentialAndHyperbolicFunctions.ClaimCoshSinhBasicProperties

namespace Ising2D

open Real

/-- 原文 `def_kappa` の `κ := 2K_1 - 2K_2^*`。 -/
noncomputable def kappaP (P : IsingParam) : ℝ := 2 * P.K1 - 2 * P.K2star

/-- 原文 `def_critical_sinh_product_A` の `A := s_1 s_2^* = sinh 2K_1 sinh 2K_2^*`。 -/
noncomputable def AP (P : IsingParam) : ℝ :=
  Real.sinh (2 * P.K1) * Real.sinh (2 * P.K2star)

/-- `1 - cos θ = 2 sin²(θ/2)`（原文の倍角公式の使用箇所）。 -/
theorem one_sub_cos_eq (θ : ℝ) : 1 - Real.cos θ = 2 * Real.sin (θ / 2) ^ 2 := by
  have h := Real.cos_two_mul (θ / 2)
  rw [show 2 * (θ / 2) = θ by ring] at h
  have hs := Real.sin_sq_add_cos_sq (θ / 2)
  rw [h]; nlinarith [hs]

/-- **人手証明 `gamma_kappa_identity` の第 1 式**:
`γ_1(θ) = cosh κ + 2A sin²(θ/2)`。 -/
theorem gamma1R_eq_cosh_kappa_add (P : IsingParam) (θ : ℝ) :
    gamma1R P.const θ = Real.cosh (kappaP P) + 2 * AP P * Real.sin (θ / 2) ^ 2 := by
  have hcs : Real.cosh (kappaP P)
      = Real.cosh (2 * P.K1) * Real.cosh (2 * P.K2star)
        - Real.sinh (2 * P.K1) * Real.sinh (2 * P.K2star) := by
    rw [kappaP]; exact cosh_sub_formula _ _
  have hcos := one_sub_cos_eq θ
  simp only [gamma1R, IsingParam.const, AP]
  linear_combination (-1 : ℝ) * hcs
    + (Real.sinh (2 * P.K1) * Real.sinh (2 * P.K2star)) * hcos

/-- 原文の `S := sinh²(κ/2) + A sin²(θ/2)`。 -/
noncomputable def Sparam (P : IsingParam) (θ : ℝ) : ℝ :=
  Real.sinh (kappaP P / 2) ^ 2 + AP P * Real.sin (θ / 2) ^ 2

/-- **人手証明 `gamma_kappa_identity` の第 2 式**:
`sinh²(γ(θ)/2) = sinh²(κ/2) + A sin²(θ/2)`。 -/
theorem sinh_half_gammaFn_sq (P : IsingParam) (θ : ℝ) :
    Real.sinh (gammaFn P θ / 2) ^ 2 = Sparam P θ := by
  have h1 : Real.cosh (gammaFn P θ) = 1 + 2 * Real.sinh (gammaFn P θ / 2) ^ 2 :=
    cosh_eq_one_add_two_sinh_half_sq _
  have h2 : Real.cosh (kappaP P) = 1 + 2 * Real.sinh (kappaP P / 2) ^ 2 :=
    cosh_eq_one_add_two_sinh_half_sq _
  have h3 := cosh_gammaFn P θ
  have h4 := gamma1R_eq_cosh_kappa_add P θ
  simp only [Sparam]
  linear_combination (-1/2 : ℝ) * h1 + (1/2 : ℝ) * h2 + (1/2 : ℝ) * h3 + (1/2 : ℝ) * h4

/-- 人手 `gamma_kappa_identity` の Step 3 の準備 `S ≥ 0` の鎖: `S = sinh²(γ(θ)/2)`（Step 2）`= (sinh(γ(θ)/2))² ≥ 0`（実数の 2 乗は非負）。 -/
theorem Sparam_nonneg (P : IsingParam) (θ : ℝ) : 0 ≤ Sparam P θ :=
  calc (0 : ℝ) ≤ Real.sinh (gammaFn P θ / 2) ^ 2 := sq_nonneg _  -- 実数の 2 乗は非負
    _ = Sparam P θ := sinh_half_gammaFn_sq P θ                   -- Step 2

/-- **人手証明 `gamma_kappa_identity` の第 3 式**:
`γ(θ) = 2 arcsinh(√(sinh²(κ/2) + A sin²(θ/2)))`。 -/
theorem gammaFn_eq_two_arsinh (P : IsingParam) (θ : ℝ) :
    gammaFn P θ = 2 * Real.arsinh (Real.sqrt (Sparam P θ)) := by
  have hnn : 0 ≤ gammaFn P θ := gammaFn_nonneg P θ
  have hhalf : 0 ≤ gammaFn P θ / 2 := by linarith
  have hsnn : 0 ≤ Real.sinh (gammaFn P θ / 2) := Real.sinh_nonneg_iff.2 hhalf
  have hsq := sinh_half_gammaFn_sq P θ
  -- `sqrt_nonnegative_existence_uniqueness` の一意性: `√S`（`S ≥ 0` は `Sparam_nonneg`）も `sinh(γ(θ)/2) ≥ 0` も、
  -- 0 以上で 2 乗が `S` の実数である。一意性は具体版の宣言が無いので mathlib の `pow_left_inj₀` で読む。
  have hs := real_sqrt_nonneg_and_sq (Sparam P θ) (Sparam_nonneg P θ)
  have hval : Real.sinh (gammaFn P θ / 2) = Real.sqrt (Sparam P θ) :=
    (pow_left_inj₀ hsnn hs.1 two_ne_zero).mp (hsq.trans hs.2.symm)
  have := (sinh_eq_iff_eq_arsinh (gammaFn P θ / 2) (Real.sqrt (Sparam P θ))).1 hval
  linarith [this]

/-- `κ` についての偶関数性（原文の「`κ` を `-κ` に置き換えても値が変わらない」）。
`Sparam` が `sinh²(κ/2)` を通してしか `κ` に依存しないことの明示。
人手 `gamma_kappa_identity` の偶関数性の鎖の `−κ/2 = −(κ/2)`、`sinh_is_odd`（`x → κ/2`）、`(−a)² = a²` に当たる。 -/
theorem Sparam_even (κ A θ : ℝ) :
    Real.sinh (-κ / 2) ^ 2 + A * Real.sin (θ / 2) ^ 2
      = Real.sinh (κ / 2) ^ 2 + A * Real.sin (θ / 2) ^ 2 := by
  rw [show -κ / 2 = -(κ / 2) by ring, sinh_is_odd (κ / 2), neg_sq]

/-! ## 臨界条件 -/

/-- 人手 `second_dual_coupling_relation`（`isotropic_A_equals_one` の鎖の 3→4 行目が引く）の `sinh 2K sinh 2K^* = 1`（`K > 0`）。
`s2star_eq_inv_s2`（`sinh 2K^* = 1/sinh 2K`）の両辺に `sinh 2K ≠ 0` を掛けたもの。 -/
theorem sinh_two_mul_sinh_two_Kstar {K : ℝ} (hK : 0 < K) :
    Real.sinh (2 * K) * Real.sinh (2 * Kstar K) = 1 := by
  have hs : 0 < Real.sinh (2 * K) := real_sinh_pos_of_pos (by linarith)
  rw [s2star_eq_inv_s2 hK]
  field_simp

/-- **人手証明 `critical_point_iff_kappa_zero`**:
`sinh 2K_1 sinh 2K_2 = 1 ⟺ K_1 = K_2^* ⟺ κ = 0`。 -/
theorem critical_point_iff_kappa_zero {K1 K2 : ℝ} (hK1 : 0 < K1) (hK2 : 0 < K2) :
    (Real.sinh (2 * K1) * Real.sinh (2 * K2) = 1 ↔ K1 = Kstar K2) ∧
    (K1 = Kstar K2 ↔ 2 * K1 - 2 * Kstar K2 = 0) := by
  -- 人手: `indexed_hyperbolic_abbreviations_positive` の `i = 2` の `s_2 > 0`（`Kstar K1` が人手の `K_1^*`（`def_first_dual_coupling_constant`）に当たる）
  have hs2 : 0 < Real.sinh (2 * K2) :=
    (indexedHyperbolicAbbreviations_pos hK1 hK2 (Kstar_pos hK1) (Kstar_pos hK2)).2.2.2.2.2.1
  constructor
  · constructor
    · intro h
      -- `s_2 > 0` で両辺を割る
      have h1 : Real.sinh (2 * K1) = 1 / Real.sinh (2 * K2) := by
        field_simp at h ⊢; linarith [h]
      -- `sinh 2K_2^* = 1/s_2`
      rw [← s2star_eq_inv_s2 hK2] at h1
      -- `sinh` の単射性（`cosh_addition_and_half_angle` (3)）
      have := sinh_injective_real h1
      linarith
    · intro h
      rw [h]
      have := sinh_two_mul_sinh_two_Kstar hK2
      linarith [this]
  · constructor
    · intro h; rw [h]; ring
    · intro h; linarith

/-! ## 等方な場合 -/

/-- 等方な場合 `K_1 = K_2 = K`（`K_2^* = K^*`）の `IsingParam`。 -/
noncomputable def isoParam (K : ℝ) (hK : 0 < K) : IsingParam where
  K1 := K
  K2 := K
  K1_pos := hK
  K2_pos := hK

/-- 等方な場合の `K_2^*` は `K^*`（人手 `isotropic_kappa_equals_kappa_of_K` の準備の `K_2^* = K^*`）。 -/
theorem isoParam_K2star (K : ℝ) (hK : 0 < K) : (isoParam K hK).K2star = Kstar K :=
  rfl

/-- **人手証明 `isotropic_A_equals_one`**: 等方な場合 `A = 1`。 -/
theorem AP_isoParam (K : ℝ) (hK : 0 < K) : AP (isoParam K hK) = 1 := by
  rw [AP, isoParam_K2star]
  exact sinh_two_mul_sinh_two_Kstar hK

/-- 人手の定義 `def_isotropic_kappa_of_K` の `κ(K) = 2K - 2K^*`。 -/
noncomputable def kappaK (K : ℝ) : ℝ := 2 * K - 2 * Kstar K

/-- **人手証明 `isotropic_kappa_equals_kappa_of_K`**: 等方な場合 `κ = κ(K)`。 -/
theorem kappaP_isoParam (K : ℝ) (hK : 0 < K) : kappaP (isoParam K hK) = kappaK K := by
  rw [kappaP, isoParam_K2star, kappaK]
  rfl

/-- **人手証明 `isotropic_gamma_in_kappa`**:
等方な場合 `γ(θ) = 2 arcsinh(√(sinh²(κ/2) + sin²(θ/2)))`。 -/
theorem gammaFn_isoParam (K : ℝ) (hK : 0 < K) (θ : ℝ) :
    gammaFn (isoParam K hK) θ
      = 2 * Real.arsinh (Real.sqrt (Real.sinh (kappaK K / 2) ^ 2 + Real.sin (θ / 2) ^ 2)) := by
  rw [gammaFn_eq_two_arsinh]
  simp only [Sparam, AP_isoParam, kappaP_isoParam, one_mul]

end Ising2D
