/-
# `lim_{K→K_c} f''(K)/log(1/|K-K_c|) = 8/π`（比熱の対数発散の係数。**具体版**）

対応する人手証明: `structured-latex/notes/claims_unused_by_chapter_goals_not_adopted.ts` の
`note_critical_012_theorem_specific_heat_log_divergence_ratio_tends_to_eight_over_pi_unused_by_chapter_goals`
（2026-12-01 に、本文 `specific_heat_log_divergence` の「とくに両側の評価と、係数 8/π の対数発散」の側と証明の Step 8 を
参照用ノートへ退避した。この Lean は形式化の記録として残す）。

本文の到達点の証明は、どれもこの主張を引かない（臨界点の主張は `specific_heat_log_divergence` の 49 の評価だけを使う）。
- `Ising2D.fSecond_ge`: 45 の評価の片側を取った下からの評価（ノートの両側の評価そのものではない）。
- `Ising2D.tendsto_log_inv_dist_atTop`・`Ising2D.specific_heat_ratio_tendsto`: ノートの Step 8。
必要十分版は置かない（本文の評価の片側を取ることと、49 の評価を正の分母で割ってはさむことだけである）。
-/
import Ising2D.CriticalPoint.CriticalPointAndLogDivergence.TheoremSpecificHeatLogDivergence

namespace Ising2D

open Real Filter
open scoped Topology

/-- **45 の評価の下側**（`specific_heat_log_divergence` から）:
`d²f/dK² ≥ (8/π)log(1/|κ(K)|) - 45`。`K → K_c` で `|κ(K)| → 0` なので右辺は `+∞` に発散する。 -/
theorem fSecond_ge {K : ℝ} (hK : K ∈ Dnbhd) (hKc : K ≠ Kc) :
    (8 / Real.pi) * Real.log (1 / |kappaK K|) - 45 ≤ deriv (deriv fFun) K := by
  have h := (specific_heat_log_divergence hK hKc).2.2
  linarith [(abs_le.1 h).1]

/-- `K → K_c`（`K ≠ K_c`）のとき `log(1/|K-K_c|) → +∞`。 -/
theorem tendsto_log_inv_dist_atTop :
    Tendsto (fun K : ℝ => Real.log (1 / |K - Kc|)) (𝓝[≠] Kc) atTop := by
  have habs : Tendsto (fun K : ℝ => |K - Kc|) (𝓝[≠] Kc) (𝓝[>] 0) := by
    rw [tendsto_nhdsWithin_iff]
    constructor
    · have hs : Tendsto (fun K : ℝ => K - Kc) (𝓝 Kc) (𝓝 0) := by
        have h := (Filter.tendsto_id (x := 𝓝 Kc)).sub
          (tendsto_const_nhds (x := Kc) (f := 𝓝 Kc))
        simpa using h
      have h2 : Tendsto (fun K : ℝ => K - Kc) (𝓝[≠] Kc) (𝓝 0) :=
        hs.mono_left (nhdsWithin_le_nhds (s := {Kc}ᶜ))
      simpa using h2.abs
    · filter_upwards [self_mem_nhdsWithin] with K hK
      exact abs_pos.2 (sub_ne_zero.2 hK)
  have hinv : Tendsto (fun x : ℝ => 1 / x) (𝓝[>] (0:ℝ)) atTop := by
    simpa [one_div] using tendsto_inv_nhdsGT_zero
  exact Real.tendsto_log_atTop.comp (hinv.comp habs)

/-- **ノートの Step 8**（対数発散の係数）:

  `lim_{K → K_c} (d²f/dK²)(K) / log(1/|K-K_c|) = 8/π`。

台は `D \ {K_c}`（`D = [K_c - 1/10, K_c + 1/10]`）に制限する。 -/
theorem specific_heat_ratio_tendsto :
    Tendsto (fun K : ℝ => deriv (deriv fFun) K / Real.log (1 / |K - Kc|))
      (𝓝[Dnbhd \ {Kc}] Kc) (𝓝 (8 / Real.pi)) := by
  have hsub : 𝓝[Dnbhd \ {Kc}] Kc ≤ 𝓝[≠] Kc :=
    nhdsWithin_mono _ (fun x hx => hx.2)
  have hlog : Tendsto (fun K : ℝ => Real.log (1 / |K - Kc|)) (𝓝[Dnbhd \ {Kc}] Kc) atTop :=
    tendsto_log_inv_dist_atTop.mono_left hsub
  -- |ratio - 8/π| ≤ 49 / log(1/|K-K_c|)（log > 0 の範囲で）
  have hbound : ∀ᶠ K in 𝓝[Dnbhd \ {Kc}] Kc,
      |deriv (deriv fFun) K / Real.log (1 / |K - Kc|) - 8 / Real.pi|
        ≤ 49 / Real.log (1 / |K - Kc|) := by
    filter_upwards [self_mem_nhdsWithin, hlog.eventually_gt_atTop 0] with K hK hpos
    have hKD : K ∈ Dnbhd := hK.1
    have hKc : K ≠ Kc := hK.2
    have h49 := specific_heat_log_divergence_dist hKD hKc
    set L : ℝ := Real.log (1 / |K - Kc|) with hL
    have hdiff : deriv (deriv fFun) K / L - 8 / Real.pi
        = (deriv (deriv fFun) K - (8 / Real.pi) * L) / L := by
      field_simp
    rw [hdiff, abs_div, abs_of_pos hpos]
    gcongr
  have hzero : Tendsto (fun K : ℝ => (49:ℝ) / Real.log (1 / |K - Kc|))
      (𝓝[Dnbhd \ {Kc}] Kc) (𝓝 0) := by
    have h0 : Tendsto (fun K : ℝ => (Real.log (1 / |K - Kc|))⁻¹)
        (𝓝[Dnbhd \ {Kc}] Kc) (𝓝 0) := hlog.inv_tendsto_atTop
    have h1 := h0.const_mul (49:ℝ)
    rw [mul_zero] at h1
    exact h1.congr (fun K => (div_eq_mul_inv (49:ℝ) _).symm)
  rw [← tendsto_sub_nhds_zero_iff]
  exact squeeze_zero_norm' (by simpa [Real.norm_eq_abs] using hbound) hzero

end Ising2D
