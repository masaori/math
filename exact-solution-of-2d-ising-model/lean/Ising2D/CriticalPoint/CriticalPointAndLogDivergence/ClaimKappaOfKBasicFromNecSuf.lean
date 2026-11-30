/-
# `κ(K)` の増分の評価（具体版を必要十分版から導く）

具体版 `ClaimKappaOfKBasic.lean` の `abs_kappaK_bounds`・`abs_kappaDerivSq_sub_le` の主張を、必要十分版
`Ising2D/NecSuf/MeanValueTwoSided.lean` の `abs_sub_bounds_of_deriv_bounds`（`D = [K_c − 1/10, K_c + 1/10]`,
`f = κ`, `c_lo = 3.52`, `c_hi = 4.74`）と `abs_sub_le_of_abs_deriv_le`（`f = κ'²`, `C = 88.2`）への特殊化から得る
（人手のラベルは `kappa_of_K_basic` (5)）。
数値の下準備 `cosh_02_bounds` の主張を、必要十分版 `Ising2D/NecSuf/HyperbolicBounds.lean` の
`one_add_sq_div_two_le_cosh` と `cosh_le_inv_one_sub_sq_div_two` の `t = 0.2` への特殊化から得る（`cosh_02_bounds_of_necSuf`）。
必要十分版の仮定を `D = Dnbhd` で満たす補題（`Dnbhd_convex`・`continuousOn_kappaK`・`deriv_kappaK_on` など）もこのファイルに置く。
具体版はそれらを使わない。
-/
import Ising2D.CriticalPoint.CriticalPointAndLogDivergence.ClaimKappaOfKBasic
import Ising2D.NecSuf.MeanValueTwoSided
import Ising2D.NecSuf.HyperbolicBounds

namespace Ising2D

open Real

/-! ## 必要十分版の仮定を具体の対象で満たす補題

`NecSuf.abs_sub_bounds_of_deriv_bounds`・`NecSuf.abs_sub_le_of_abs_deriv_le` が取る仮定（`D` の凸性、`f` の `D` 上の連続性と
内部での微分可能性、内部での `deriv f` の評価、`K_c ∈ D`、`κ'(K_c)² = 16`）を `D = Dnbhd`、`f = κ`・`κ'²` で満たす。
具体版の `abs_kappaK_bounds`・`abs_kappaDerivSq_sub_le` は人手の (R3)(R4) の鎖で示し、これらを使わない。 -/

theorem Dnbhd_convex : Convex ℝ Dnbhd := convex_Icc _ _

theorem interior_Dnbhd : interior Dnbhd = Set.Ioo (Kc - 1/10) (Kc + 1/10) := by
  simp only [Dnbhd, interior_Icc]

theorem mem_Dnbhd_of_mem_interior {K : ℝ} (hK : K ∈ interior Dnbhd) : K ∈ Dnbhd := by
  rw [interior_Dnbhd] at hK
  exact ⟨hK.1.le, hK.2.le⟩

theorem Kc_mem_Dnbhd : Kc ∈ Dnbhd := Set.mem_Icc.2 ⟨by linarith, by linarith⟩

theorem deriv_kappaK_on {K : ℝ} (hK : K ∈ Dnbhd) : deriv kappaK K = kappaDeriv K :=
  -- def_derivative_of_real_function の κ'(K) の定め方
  real_deriv_eq_of_hasDerivAt (hasDerivAt_kappaK (pos_of_mem_Dnbhd hK))

theorem continuousOn_kappaK : ContinuousOn kappaK Dnbhd := by
  intro K hK
  exact ((hasDerivAt_kappaK (pos_of_mem_Dnbhd hK)).continuousAt).continuousWithinAt

theorem differentiableOn_kappaK : DifferentiableOn ℝ kappaK (interior Dnbhd) := by
  intro K hK
  exact ((hasDerivAt_kappaK
    (pos_of_mem_Dnbhd (mem_Dnbhd_of_mem_interior hK))).differentiableAt).differentiableWithinAt

theorem kappaDerivSq_Kc : kappaDerivSq Kc = 16 := by
  simp only [kappaDerivSq, kappaDeriv, sinh_two_Kc]
  norm_num

theorem continuousOn_kappaDerivSq : ContinuousOn kappaDerivSq Dnbhd := by
  intro K hK
  exact ((hasDerivAt_kappaDerivSq (pos_of_mem_Dnbhd hK)).continuousAt).continuousWithinAt

theorem differentiableOn_kappaDerivSq : DifferentiableOn ℝ kappaDerivSq (interior Dnbhd) := by
  intro K hK
  exact ((hasDerivAt_kappaDerivSq
    (pos_of_mem_Dnbhd (mem_Dnbhd_of_mem_interior hK))).differentiableAt).differentiableWithinAt

/-- `cosh_02_bounds` を、`NecSuf.one_add_sq_div_two_le_cosh` と `NecSuf.cosh_le_inv_one_sub_sq_div_two` の
`t = 0.2` への特殊化から得る（`1 + 0.02 ≤ cosh 0.2 ≤ (1 − 0.02)⁻¹ = 1/0.98`）。 -/
theorem cosh_02_bounds_of_necSuf : (1.02 : ℝ) ≤ Real.cosh 0.2 ∧ Real.cosh 0.2 ≤ 1.0204082 := by
  constructor
  · have := NecSuf.one_add_sq_div_two_le_cosh (0.2 : ℝ)
    norm_num at this ⊢
    linarith
  · have := NecSuf.cosh_le_inv_one_sub_sq_div_two (t := (0.2 : ℝ)) (by norm_num)
    norm_num at this ⊢
    linarith

/-- `abs_kappaK_bounds` を、`NecSuf.abs_sub_bounds_of_deriv_bounds` の `D = Dnbhd`, `f = κ`,
`c_lo = 3.52`, `c_hi = 4.74` への特殊化から得る。 -/
theorem abs_kappaK_bounds_of_necSuf {K : ℝ} (hK : K ∈ Dnbhd) :
    (3.52 : ℝ) * |K - Kc| ≤ |kappaK K| ∧ |kappaK K| ≤ 4.74 * |K - Kc| ∧ |kappaK K| ≤ 0.474 := by
  have hb := NecSuf.abs_sub_bounds_of_deriv_bounds (D := Dnbhd) Dnbhd_convex
    (f := kappaK) (clo := 3.52) (chi := 4.74) continuousOn_kappaK differentiableOn_kappaK
    (fun x hx => by
      rw [deriv_kappaK_on (mem_Dnbhd_of_mem_interior hx)]
      exact (kappaDeriv_bounds (mem_Dnbhd_of_mem_interior hx)).1)
    (fun x hx => by
      rw [deriv_kappaK_on (mem_Dnbhd_of_mem_interior hx)]
      exact (kappaDeriv_bounds (mem_Dnbhd_of_mem_interior hx)).2)
    (by norm_num) Kc_mem_Dnbhd hK
  rw [kappaK_Kc, sub_zero] at hb
  have habs : |K - Kc| ≤ 0.1 := by
    have h1 : Kc - 1/10 ≤ K := hK.1
    have h2 : K ≤ Kc + 1/10 := hK.2
    rw [abs_le]
    constructor <;> [linarith; linarith]
  exact ⟨hb.1, hb.2, by nlinarith [hb.2, habs, abs_nonneg (K - Kc)]⟩

/-- `abs_kappaDerivSq_sub_le` を、`NecSuf.abs_sub_le_of_abs_deriv_le` の `D = Dnbhd`, `f = κ'²`,
`C = 88.2` への特殊化と `abs_kappaK_bounds_of_necSuf` の下界から得る。 -/
theorem abs_kappaDerivSq_sub_le_of_necSuf {K : ℝ} (hK : K ∈ Dnbhd) :
    |kappaDeriv K ^ 2 - 16| ≤ 25.1 * |kappaK K| := by
  have hb := NecSuf.abs_sub_le_of_abs_deriv_le (D := Dnbhd) Dnbhd_convex
    (f := kappaDerivSq) (C := 88.2) continuousOn_kappaDerivSq differentiableOn_kappaDerivSq
    (fun x hx => by
      rw [(hasDerivAt_kappaDerivSq (pos_of_mem_Dnbhd (mem_Dnbhd_of_mem_interior hx))).deriv]
      exact abs_deriv_kappaDerivSq_le (mem_Dnbhd_of_mem_interior hx))
    Kc_mem_Dnbhd hK
  rw [kappaDerivSq_Kc] at hb
  have hlow := (abs_kappaK_bounds_of_necSuf hK).1
  have : |K - Kc| ≤ |kappaK K| / 3.52 := by
    rw [le_div_iff₀ (by norm_num)]; linarith
  have hfin : (88.2 : ℝ) * |K - Kc| ≤ 25.1 * |kappaK K| := by
    have h2 : (88.2 : ℝ) * |K - Kc| ≤ 88.2 * (|kappaK K| / 3.52) := by
      exact mul_le_mul_of_nonneg_left this (by norm_num)
    have h3 : (88.2 : ℝ) * (|kappaK K| / 3.52) ≤ 25.1 * |kappaK K| := by
      have heq : (88.2 : ℝ) * (|kappaK K| / 3.52) = (88.2 / 3.52) * |kappaK K| := by ring
      rw [heq]
      exact mul_le_mul_of_nonneg_right (by norm_num) (abs_nonneg _)
    linarith
  simp only [kappaDerivSq] at hb
  linarith

end Ising2D
