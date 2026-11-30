/-
# `∂γ/∂κ = sinh κ / sinh γ`、`|∂γ/∂κ| ≤ 1`、および 2 階導関数

人手証明（正本は `structured-latex/content/critical_point_and_log_divergence.ts`）:
- `critical_007_claim_gamma_derivatives_in_kappa`（ラベル `gamma_derivatives_in_kappa`）

**具体版**（人手証明と同じ抽象度）。必要十分版は不要（後述）。

## 形式化の方針

原文は等方な場合（`isotropic_A_equals_one` の `A = 1` を使う `isotropic_gamma_in_kappa`）の 2 変数関数

  `S(θ,κ) := sinh²(κ/2) + sin²(θ/2)`,  `γ(θ,κ) := 2 arcsinh(√S)`

を考える。Lean でも同じものを `Ising2D.Sfun` / `Ising2D.gammaK` として定義する。
導関数 `Ising2D.dgammaK`・`Ising2D.d2gammaK` は原文 (2) の `sinh γ`・`cosh γ` で書いた形で定義する。
後の章の `integral_d2gammaK_eq` は、(1) の `sinh γ = 2√(S(1+S))`・`cosh γ = 1+2S` で `S` の式へ書き換える
（本文の後の章の Step 3 は `sinh γ = 2rt` で書き換え `cosh γ` を残すので、そこは本文と一対一でない）。

## 必要十分版を立てなかった理由

本主張の内容は「`κ ↦ 2 arcsinh(√(sinh²(κ/2)+c))` の 1 階・2 階導関数を計算する」ことであり、
効いているのは合成関数の微分と `arcsinh' = 1/√(1+y²)` だけである。
`sin²(θ/2)` は `κ` について定数としてしか効いておらず、実際 `θ` は
**「`κ` に依存しない非負定数 `c` を足す」以上の役割を持たない**。
この観察自体を必要十分版として切り出しても mathlib の `HasDerivAt` の合成規則を
書き写すだけになるので、対数発散の本体（`Ising2D/NecSuf/LogDivergentIntegral.lean`）と
Leibniz 則（`Ising2D/NecSuf/DiffUnderIntegral.lean`）を必要十分版として分離し、
ここは具体版のみとした。
-/
import Ising2D.MathematicalTools.RealSquareRootExponentialAndHyperbolicFunctions.ClaimCoshAdditionAndHalfAngle
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Ising2D.MathematicalTools.TrigonometricEstimatesFiniteSumsAndIntegrals.DefinitionSqrtOfNonnegativeReal

namespace Ising2D

open Real

/-- 原文の `S(θ,κ) := sinh²(κ/2) + sin²(θ/2)`（等方な場合 `A = 1`）。 -/
noncomputable def Sfun (θ κ : ℝ) : ℝ := Real.sinh (κ / 2) ^ 2 + Real.sin (θ / 2) ^ 2

/-- `Q := S(1+S)`（`sinh γ = 2√Q` となる量）。 -/
noncomputable def Qfun (θ κ : ℝ) : ℝ := Sfun θ κ * (1 + Sfun θ κ)

/-- 原文の `γ(θ,κ) := 2 arcsinh(√S)`。 -/
noncomputable def gammaK (θ κ : ℝ) : ℝ := 2 * Real.arsinh (Real.sqrt (Sfun θ κ))

/-- `∂γ/∂κ`（原文 (2) の第 1 式 `sinh κ / sinh γ`）。 -/
noncomputable def dgammaK (θ κ : ℝ) : ℝ := Real.sinh κ / Real.sinh (gammaK θ κ)

/-- `∂²γ/∂κ²`（原文 (2) の第 2 式 `cosh κ/sinh γ - sinh²κ cosh γ/sinh³γ`）。 -/
noncomputable def d2gammaK (θ κ : ℝ) : ℝ :=
  Real.cosh κ / Real.sinh (gammaK θ κ)
    - Real.sinh κ ^ 2 * Real.cosh (gammaK θ κ) / Real.sinh (gammaK θ κ) ^ 3

theorem Sfun_nonneg (θ κ : ℝ) : 0 ≤ Sfun θ κ := by
  simp only [Sfun]; positivity

theorem Sfun_pos_of_ne_zero {κ : ℝ} (θ : ℝ) (hκ : κ ≠ 0) : 0 < Sfun θ κ := by
  have h : Real.sinh (κ / 2) ≠ 0 := Real.sinh_ne_zero.2 (by simpa using hκ)
  have : 0 < Real.sinh (κ / 2) ^ 2 := by positivity
  simp only [Sfun]
  nlinarith [sq_nonneg (Real.sin (θ / 2))]

theorem Qfun_pos_of_ne_zero {κ : ℝ} (θ : ℝ) (hκ : κ ≠ 0) : 0 < Qfun θ κ := by
  have h := Sfun_pos_of_ne_zero θ hκ
  simp only [Qfun]; nlinarith

theorem sqrt_Qfun_pos {κ : ℝ} (θ : ℝ) (hκ : κ ≠ 0) : 0 < Real.sqrt (Qfun θ κ) :=
  Real.sqrt_pos.2 (Qfun_pos_of_ne_zero θ hκ)

/-! ## 原文 (1): `sinh(γ/2) = √S` などの明示式 -/

/-- 人手証明 (1): `sinh(γ/2) = √S`。 -/
theorem sinh_half_gammaK (θ κ : ℝ) :
    Real.sinh (gammaK θ κ / 2) = Real.sqrt (Sfun θ κ) := by
  simp only [gammaK]
  rw [show 2 * Real.arsinh (Real.sqrt (Sfun θ κ)) / 2
      = Real.arsinh (Real.sqrt (Sfun θ κ)) by ring, Real.sinh_arsinh]

/-- 人手証明 (1): `cosh(γ/2) = √(1+S)`。 -/
theorem cosh_half_gammaK (θ κ : ℝ) :
    Real.cosh (gammaK θ κ / 2) = Real.sqrt (1 + Sfun θ κ) := by
  simp only [gammaK]
  rw [show 2 * Real.arsinh (Real.sqrt (Sfun θ κ)) / 2
      = Real.arsinh (Real.sqrt (Sfun θ κ)) by ring, Real.cosh_arsinh]
  congr 1
  rw [(real_sqrt_nonneg_and_sq _ (Sfun_nonneg θ κ)).2]

/-- 人手証明 (1): `sinh γ = 2√(S(1+S))`。 -/
theorem sinh_gammaK (θ κ : ℝ) : Real.sinh (gammaK θ κ) = 2 * Real.sqrt (Qfun θ κ) := by
  have h2rt : Real.sinh (gammaK θ κ) = 2 * Real.sqrt (Sfun θ κ) * Real.sqrt (1 + Sfun θ κ) := by
    -- 人手証明 (1) の証明の `sinh γ = 2rt`（`r := √S`、`t := √(1+S)`）
    rw [sinh_eq_two_sinh_half_mul_cosh_half (gammaK θ κ), sinh_half_gammaK, cosh_half_gammaK]
  rw [h2rt, Qfun, Real.sqrt_mul (Sfun_nonneg θ κ)]
  ring

/-- 人手証明 (1): `cosh γ = 1 + 2S`。 -/
theorem cosh_gammaK (θ κ : ℝ) : Real.cosh (gammaK θ κ) = 1 + 2 * Sfun θ κ := by
  rw [cosh_eq_one_add_two_sinh_half_sq, sinh_half_gammaK, (real_sqrt_nonneg_and_sq _ (Sfun_nonneg θ κ)).2]

/-! ## 原文 (2): 導関数

`κ ≠ 0` での `sinh γ > 0` は、宣言を立てずに使う箇所ごとに本文 (2) の鎖
`S > 0 ⇒ r > 0`、`t > 0`、`sinh γ = 2rt > 0` で示す。 -/

/-- `κ ↦ S(θ,κ)` の導関数は `sinh κ / 2`。 -/
theorem hasDerivAt_Sfun (θ κ : ℝ) :
    HasDerivAt (fun x => Sfun θ x) (Real.sinh κ / 2) κ := by
  have hhalf : HasDerivAt (fun x : ℝ => x / 2) (1 / 2) κ := by
    simpa using (hasDerivAt_id κ).div_const 2
  have hs : HasDerivAt (fun x : ℝ => Real.sinh (x / 2)) (Real.cosh (κ / 2) * (1 / 2)) κ :=
    hhalf.sinh
  have hsq : HasDerivAt (fun x : ℝ => Real.sinh (x / 2) ^ 2)
      (2 * Real.sinh (κ / 2) ^ 1 * (Real.cosh (κ / 2) * (1 / 2))) κ := hs.pow 2
  have hval : 2 * Real.sinh (κ / 2) ^ 1 * (Real.cosh (κ / 2) * (1 / 2))
      = Real.sinh κ / 2 := by
    rw [sinh_eq_two_sinh_half_mul_cosh_half κ]; ring
  rw [hval] at hsq
  simpa [Sfun] using hsq.add_const (Real.sin (θ / 2) ^ 2)

/-- **人手証明 `gamma_derivatives_in_kappa` (2) の第 1 式**:
`κ ≠ 0` のとき `∂γ/∂κ = sinh κ / sinh γ`（鎖の最後で `sinh γ = 2rt` を使う）。 -/
theorem hasDerivAt_gammaK {κ : ℝ} (θ : ℝ) (hκ : κ ≠ 0) :
    HasDerivAt (fun x => gammaK θ x) (dgammaK θ κ) κ := by
  have hS0 : 0 < Sfun θ κ := Sfun_pos_of_ne_zero θ hκ
  have hsS : 0 < Real.sqrt (Sfun θ κ) := Real.sqrt_pos.2 hS0
  have hroot : HasDerivAt (fun x => Real.sqrt (Sfun θ x))
      (Real.sinh κ / 2 / (2 * Real.sqrt (Sfun θ κ))) κ :=
    (hasDerivAt_Sfun θ κ).sqrt (ne_of_gt hS0)
  have harc := hroot.arsinh
  have h := harc.const_mul (2 : ℝ)
  have hsq : Real.sqrt (Sfun θ κ) ^ 2 = Sfun θ κ := (real_sqrt_nonneg_and_sq _ (Sfun_nonneg θ κ)).2
  have hs1 : Real.sqrt (1 + Real.sqrt (Sfun θ κ) ^ 2) = Real.sqrt (1 + Sfun θ κ) := by
    rw [hsq]
  have h1S : 0 < Real.sqrt (1 + Sfun θ κ) := Real.sqrt_pos.2 (by linarith)
  have h2rt : Real.sinh (gammaK θ κ) = 2 * Real.sqrt (Sfun θ κ) * Real.sqrt (1 + Sfun θ κ) := by
    -- 人手証明 (1) の証明の `sinh γ = 2rt`（`r := √S`、`t := √(1+S)`）
    rw [sinh_eq_two_sinh_half_mul_cosh_half (gammaK θ κ), sinh_half_gammaK, cosh_half_gammaK]
  have hval : 2 * ((Real.sqrt (1 + Real.sqrt (Sfun θ κ) ^ 2))⁻¹
      • (Real.sinh κ / 2 / (2 * Real.sqrt (Sfun θ κ)))) = dgammaK θ κ := by
    simp only [smul_eq_mul, hs1, dgammaK, h2rt]
    field_simp
  rw [hval] at h
  simpa [gammaK] using h

/-- **人手証明 `gamma_derivatives_in_kappa` (2) の第 2 式**（2 階導関数。
`sinh κ / sinh γ` に商の微分の公式を当て、`sinh γ` の微分に合成の微分の公式を当てる）。 -/
theorem hasDerivAt_dgammaK {κ : ℝ} (θ : ℝ) (hκ : κ ≠ 0) :
    HasDerivAt (fun x => dgammaK θ x) (d2gammaK θ κ) κ := by
  have hpos := (show 0 < Real.sinh (gammaK θ κ) by rw [sinh_eq_two_sinh_half_mul_cosh_half, sinh_half_gammaK, cosh_half_gammaK]; exact mul_pos (mul_pos two_pos (Real.sqrt_pos.2 (Sfun_pos_of_ne_zero θ hκ))) (Real.sqrt_pos.2 (by linarith [Sfun_nonneg θ κ])))
  have hden : HasDerivAt (fun x => Real.sinh (gammaK θ x))
      (Real.cosh (gammaK θ κ) * dgammaK θ κ) κ := (hasDerivAt_gammaK θ hκ).sinh
  have h := (Real.hasDerivAt_sinh κ).div hden (ne_of_gt hpos)
  have hval : (Real.cosh κ * Real.sinh (gammaK θ κ)
      - Real.sinh κ * (Real.cosh (gammaK θ κ) * dgammaK θ κ))
      / Real.sinh (gammaK θ κ) ^ 2 = d2gammaK θ κ := by
    simp only [d2gammaK, dgammaK]
    field_simp
  rw [hval] at h
  exact h

/-! ## 原文 (3): `|∂γ/∂κ| ≤ 1` -/

/-- **人手証明 `gamma_derivatives_in_kappa` (3)**: `|∂γ/∂κ| ≤ 1`（`κ ≠ 0`）。 -/
theorem abs_dgammaK_le_one {κ : ℝ} (θ : ℝ) (hκ : κ ≠ 0) : |dgammaK θ κ| ≤ 1 := by
  have hpos := (show 0 < Real.sinh (gammaK θ κ) by rw [sinh_eq_two_sinh_half_mul_cosh_half, sinh_half_gammaK, cosh_half_gammaK]; exact mul_pos (mul_pos two_pos (Real.sqrt_pos.2 (Sfun_pos_of_ne_zero θ hκ))) (Real.sqrt_pos.2 (by linarith [Sfun_nonneg θ κ])))
  -- 人手証明 (3) の `sinh²γ - sinh²κ = 4 sin²(θ/2)(1 + S + sinh²(κ/2)) ≥ 0`
  have hle : Real.sinh κ ^ 2 ≤ Real.sinh (gammaK θ κ) ^ 2 := by
    have hsq : Real.sqrt (Sfun θ κ) ^ 2 = Sfun θ κ := (real_sqrt_nonneg_and_sq _ (Sfun_nonneg θ κ)).2
    have hγ : Real.sinh (gammaK θ κ) ^ 2
        = 4 * Real.sinh (gammaK θ κ / 2) ^ 2 * Real.cosh (gammaK θ κ / 2) ^ 2 := by
      rw [sinh_eq_two_sinh_half_mul_cosh_half (gammaK θ κ)]; ring
    have hκ2 : Real.sinh κ ^ 2 = 4 * Real.sinh (κ / 2) ^ 2 * Real.cosh (κ / 2) ^ 2 := by
      rw [sinh_eq_two_sinh_half_mul_cosh_half κ]; ring
    have hcγ := cosh_sq_eq_one_add_sinh_sq (gammaK θ κ / 2)
    have hcκ := cosh_sq_eq_one_add_sinh_sq (κ / 2)
    have hdiff : Real.sinh (gammaK θ κ) ^ 2 - Real.sinh κ ^ 2
        = 4 * Real.sin (θ / 2) ^ 2 * (1 + Sfun θ κ + Real.sinh (κ / 2) ^ 2) := by
      rw [hγ, hκ2, hcγ, hcκ, sinh_half_gammaK, hsq]
      simp only [Sfun]; ring
    have hnn : 0 ≤ 4 * Real.sin (θ / 2) ^ 2 * (1 + Sfun θ κ + Real.sinh (κ / 2) ^ 2) := by
      have := Sfun_nonneg θ κ; positivity
    linarith
  have habs : |Real.sinh κ| ≤ Real.sinh (gammaK θ κ) := by
    by_contra hc
    push_neg at hc
    have h0 : 0 < |Real.sinh κ| := lt_trans hpos hc
    -- 人手証明 (3) の背理法の鎖 `sinh²κ = |sinh κ|·|sinh κ| > |sinh κ|·sinh γ > sinh γ·sinh γ`
    have hgt : Real.sinh (gammaK θ κ) ^ 2 < Real.sinh κ ^ 2 :=
      calc Real.sinh (gammaK θ κ) ^ 2
          = Real.sinh (gammaK θ κ) * Real.sinh (gammaK θ κ) := by ring
        _ < |Real.sinh κ| * Real.sinh (gammaK θ κ) := mul_lt_mul_of_pos_right hc hpos
        _ < |Real.sinh κ| * |Real.sinh κ| := mul_lt_mul_of_pos_left hc h0
        _ = |Real.sinh κ| ^ 2 := by ring
        _ = Real.sinh κ ^ 2 := sq_abs (Real.sinh κ)
    exact absurd hle (not_le.2 hgt)
  rw [dgammaK, abs_div, abs_of_pos hpos, div_le_one hpos]
  exact habs

/-! ## 原文 (4): 連続性 -/

theorem continuous_Sfun : Continuous fun p : ℝ × ℝ => Sfun p.1 p.2 := by
  unfold Sfun; fun_prop

theorem continuous_gammaK : Continuous fun p : ℝ × ℝ => gammaK p.1 p.2 := by
  unfold gammaK
  exact continuous_const.mul (Real.continuous_arsinh.comp continuous_Sfun.sqrt)

/-- **人手証明 `gamma_derivatives_in_kappa` (4)**（`∂γ/∂κ` の連続性。分母 `sinh γ > 0` の連続関数の商）。 -/
theorem continuousOn_dgammaK :
    ContinuousOn (fun p : ℝ × ℝ => dgammaK p.1 p.2)
      ((Set.univ : Set ℝ) ×ˢ {κ : ℝ | κ ≠ 0}) := by
  unfold dgammaK
  apply ContinuousOn.div
  · exact (Real.continuous_sinh.comp continuous_snd).continuousOn
  · exact (Real.continuous_sinh.comp continuous_gammaK).continuousOn
  · rintro ⟨θ, κ⟩ hp
    exact ne_of_gt ((show 0 < Real.sinh (gammaK θ κ) by rw [sinh_eq_two_sinh_half_mul_cosh_half, sinh_half_gammaK, cosh_half_gammaK]; exact mul_pos (mul_pos two_pos (Real.sqrt_pos.2 (Sfun_pos_of_ne_zero θ hp.2))) (Real.sqrt_pos.2 (by linarith [Sfun_nonneg θ κ]))))

/-- **人手証明 `gamma_derivatives_in_kappa` (4)**（`∂²γ/∂κ²` の連続性。分母 `sinh γ > 0` の連続関数の四則）。 -/
theorem continuousOn_d2gammaK :
    ContinuousOn (fun p : ℝ × ℝ => d2gammaK p.1 p.2)
      ((Set.univ : Set ℝ) ×ˢ {κ : ℝ | κ ≠ 0}) := by
  unfold d2gammaK
  apply ContinuousOn.sub
  · apply ContinuousOn.div
    · exact (Real.continuous_cosh.comp continuous_snd).continuousOn
    · exact (Real.continuous_sinh.comp continuous_gammaK).continuousOn
    · rintro ⟨θ, κ⟩ hp
      exact ne_of_gt ((show 0 < Real.sinh (gammaK θ κ) by rw [sinh_eq_two_sinh_half_mul_cosh_half, sinh_half_gammaK, cosh_half_gammaK]; exact mul_pos (mul_pos two_pos (Real.sqrt_pos.2 (Sfun_pos_of_ne_zero θ hp.2))) (Real.sqrt_pos.2 (by linarith [Sfun_nonneg θ κ]))))
  · apply ContinuousOn.div
    · exact (((Real.continuous_sinh.comp continuous_snd).pow 2).mul
        (Real.continuous_cosh.comp continuous_gammaK)).continuousOn
    · exact ((Real.continuous_sinh.comp continuous_gammaK).pow 3).continuousOn
    · rintro ⟨θ, κ⟩ hp
      have := (show 0 < Real.sinh (gammaK θ κ) by rw [sinh_eq_two_sinh_half_mul_cosh_half, sinh_half_gammaK, cosh_half_gammaK]; exact mul_pos (mul_pos two_pos (Real.sqrt_pos.2 (Sfun_pos_of_ne_zero θ hp.2))) (Real.sqrt_pos.2 (by linarith [Sfun_nonneg θ κ])))
      simp only
      positivity

/-! ## `θ` を動かしたときの連続性（積分のために使う） -/

theorem continuous_Sfun_fixed (κ : ℝ) : Continuous fun θ : ℝ => Sfun θ κ := by
  unfold Sfun; fun_prop

theorem continuous_Qfun_fixed (κ : ℝ) : Continuous fun θ : ℝ => Qfun θ κ := by
  unfold Qfun
  exact (continuous_Sfun_fixed κ).mul (continuous_const.add (continuous_Sfun_fixed κ))

theorem continuous_sqrtQfun_fixed (κ : ℝ) :
    Continuous fun θ : ℝ => Real.sqrt (Qfun θ κ) := (continuous_Qfun_fixed κ).sqrt

theorem continuous_gammaK_fixed (κ : ℝ) : Continuous fun θ : ℝ => gammaK θ κ := by
  unfold gammaK
  exact continuous_const.mul (Real.continuous_arsinh.comp (continuous_Sfun_fixed κ).sqrt)

/-- `continuousOn_dgammaK`（本文 (4)）を `θ ↦ (θ, κ)` と合成したもの。 -/
theorem continuous_dgammaK_fixed {κ : ℝ} (hκ : κ ≠ 0) :
    Continuous fun θ : ℝ => dgammaK θ κ :=
  continuousOn_dgammaK.comp_continuous (continuous_id.prodMk continuous_const)
    (fun _ => ⟨trivial, hκ⟩)

/-- `continuousOn_d2gammaK`（本文 (4)）を `θ ↦ (θ, κ)` と合成したもの。 -/
theorem continuous_d2gammaK_fixed {κ : ℝ} (hκ : κ ≠ 0) :
    Continuous fun θ : ℝ => d2gammaK θ κ :=
  continuousOn_d2gammaK.comp_continuous (continuous_id.prodMk continuous_const)
    (fun _ => ⟨trivial, hκ⟩)

end Ising2D
