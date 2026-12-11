/-
「周期境界の自由エネルギー密度は分散因子の積分に等しい」（`theorem_periodic_density_onsager_integral`）の合成の段のうち、
対数順序群の鎖を `claim_partition_log_order_bounds` の具体版で与え、四つのモード和の極限
（`claim_shifted_mode_riemann_sums`）だけを仮定 `hmode` に残す段の具体版。

  人手証明                                                         このファイル
  `I_q := (1/8π²)∫₀^{2π}∫₀^{2π} log_ℝ B_q`、`B_q` は `claim_dispersion_angle_log_continuous` の被対数
                                                                    `dispersionIntegral`
  `theorem_periodic_density_onsager_integral` の証明の鎖は `claim_partition_log_order_bounds` から取る
                                                                    `partitionLogOrderBounds`
  四つの `u_{L,a,b} → I_q`（`claim_shifted_mode_riemann_sums`）から `ρ(Ψ_L(q)) → I_q`
  （`claim_periodic_density_sequence_real_limit_onsager_integral`）
                                                                    `tendsto_periodicDensitySequence_dispersionIntegral_of_modeLimits`
  `f^per(q) = sup ρ(A^per(q)) = I_q`                                `periodicFreeEnergyDensity_eq_of_tendsto`
                                                                    `periodicFreeEnergyDensity_eq_dispersionIntegral_of_modeLimits`

人手証明の残り（四つの列 `u_{L,a,b}` が `I_q` に収束すること＝`claim_shifted_mode_riemann_sums`）は、
仮定 `hmode` として受ける。`ShiftedModeRiemannSums.lean` がその主張の具体版を当てる。
必要十分版の定理は使わない（`NecSuf.` を参照しない）。
実数体への脱出: 実現写像 `ρ_{R→ℝ}`、実対数、実数列の極限、上限、Riemann 積分、指数評価（引いた段で宣言済み）。
-/
import Ising2DLambda.RealEscape.PeriodicDensityModeMaxLimit
import Ising2DLambda.RealEscape.OnsagerHyperbolicIntegralRewrite
import Ising2DLambda.KacWard.PartitionLogOrderBounds

namespace Ising2DLambda.RealEscape

open Ising2DLambda.ThermodynamicLimit Ising2DLambda.KacWard
open Ising2DLambda.FisherZero Ising2DLambda.AlgebraicEigenvalue
open Filter Topology

/-- `I_q := (1/8π²)∫₀^{2π}∫₀^{2π} log_ℝ B_q(θ₁,θ₂) dθ₂ dθ₁`。 -/
noncomputable def dispersionIntegral (q : ℚ) (hq0 : 0 < q) (hq1 : q < 1) : ℝ :=
  1 / (8 * Real.pi ^ 2) *
    (∫ θ₁ in (0 : ℝ)..2 * Real.pi, ∫ θ₂ in (0 : ℝ)..2 * Real.pi,
      dispersionAngleLog q hq0 hq1 (θ₁, θ₂))

/-- `claim_periodic_density_sequence_real_limit_onsager_integral` の合成の段: 鎖を
`claim_partition_log_order_bounds` から取り、四つの `u_{L,a,b} → I_q` から `ρ(Ψ_L(q)) → I_q`
（`v_L → I_q`、両側評価、挟み込み）。 -/
theorem tendsto_periodicDensitySequence_dispersionIntegral_of_modeLimits
    (data : RealClosedSubfieldData) (z : Qbar) (hz4 : z ^ 4 = -1)
    (q : ℚ) (hq0 : 0 < q) (hq1 : q < 1)
    (hmode : ∀ s : SpinStructure,
      Tendsto (modeLogDensity data q s) atTop (𝓝 (dispersionIntegral q hq0 hq1))) :
    Tendsto (fun L => realizeRational (periodicDensitySequence q L)) atTop
      (𝓝 (dispersionIntegral q hq0 hq1)) :=
  tendsto_realizeRational_periodicDensitySequence q (dispersionIntegral q hq0 hq1)
    (fun _ _ => signedEvenSubgraphAbsMax_pos data z hz4 q hq0 hq1)
    (fun L _ => partitionLogOrderBounds (L := L) data z hz4 q hq0 hq1)
    (tendsto_scaledLogAbsMax_of_modeLimits data z hz4 q hq0 hq1 _ hmode)

/-- `theorem_periodic_density_onsager_integral` の合成: `claim_periodic_density_sequence_real_limit_onsager_integral`
の `ρ(Ψ_L(q)) → I_q` から `f^per(q) = I_q`。 -/
theorem periodicFreeEnergyDensity_eq_dispersionIntegral_of_modeLimits
    (data : RealClosedSubfieldData) (z : Qbar) (hz4 : z ^ 4 = -1)
    (q : ℚ) (hq0 : 0 < q) (hq1 : q < 1)
    (hmode : ∀ s : SpinStructure,
      Tendsto (modeLogDensity data q s) atTop (𝓝 (dispersionIntegral q hq0 hq1))) :
    periodicFreeEnergyDensity q = dispersionIntegral q hq0 hq1 :=
  periodicFreeEnergyDensity_eq_of_tendsto q _
    (tendsto_periodicDensitySequence_dispersionIntegral_of_modeLimits data z hz4 q hq0 hq1 hmode)

end Ising2DLambda.RealEscape
