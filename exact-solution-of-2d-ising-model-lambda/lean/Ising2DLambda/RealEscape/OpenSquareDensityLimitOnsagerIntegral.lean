/-
「開境界正方形の密度の熱力学極限は分散因子の積分に等しい」（`theorem_open_square_density_real_limit_onsager_integral`）の具体版。

  人手証明                                                         このファイル
  `claim_open_square_real_limit_eq_periodic_density` により `ρ(Ψ^op_L(q)) → J_q` かつ `f^per(q) = J_q`
    （`q < 1` なので `q ≤ 1`）                                       `openSquare_realLimit_eq_periodicFreeEnergyDensity_of_le_one`
  `J_q = f^per(q)`（`claim_open_square_real_limit_eq_periodic_density`）
    `= I_q`（`theorem_periodic_density_onsager_integral`）           `periodicFreeEnergyDensity_eq_dispersionIntegral`
  収束先 `J_q` は `I_q`                                              `tendsto_openSquareDensitySequence_dispersionIntegral`

必要十分版の定理は使わない（`NecSuf.` を参照しない）。
実数体への脱出: 連続極限（開境界密度の Cauchy 列の実数極限）、実対数、Riemann 積分（引いた段で宣言済み）。
-/
import Ising2DLambda.RealEscape.ShiftedModeRiemannSums
import Ising2DLambda.RealEscape.OpenSquareLimitPeriodicDensity

namespace Ising2DLambda.RealEscape

open Ising2DLambda.ThermodynamicLimit Ising2DLambda.FisherZero Ising2DLambda.AlgebraicEigenvalue
open Filter Topology

/-- `theorem_open_square_density_real_limit_onsager_integral` の具体版: `ρ(Ψ^op_L(q)) → I_q`。 -/
theorem tendsto_openSquareDensitySequence_dispersionIntegral
    (data : RealClosedSubfieldData) (z : Qbar) (hz4 : z ^ 4 = -1)
    (q : ℚ) (hq0 : 0 < q) (hq1 : q < 1) :
    Tendsto (fun L => realizeRational (openSquareDensitySequence q L)) atTop
      (𝓝 (dispersionIntegral q hq0 hq1)) := by
  -- claim_open_square_real_limit_eq_periodic_density（q < 1 なので q ≤ 1）
  obtain ⟨J, hlim, hJ⟩ :=
    openSquare_realLimit_eq_periodicFreeEnergyDensity_of_le_one hq0 (le_of_lt hq1)
  have hJI : J = dispersionIntegral q hq0 hq1 := by
    calc J = periodicFreeEnergyDensity q := hJ.symm
      -- theorem_periodic_density_onsager_integral
      _ = dispersionIntegral q hq0 hq1 :=
          periodicFreeEnergyDensity_eq_dispersionIntegral data z hz4 q hq0 hq1
  rw [← hJI]
  exact hlim

end Ising2DLambda.RealEscape
