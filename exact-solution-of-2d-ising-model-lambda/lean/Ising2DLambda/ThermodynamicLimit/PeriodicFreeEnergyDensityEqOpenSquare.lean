/-
章「熱力学極限」の「下組の実現像の上限としての周期境界の自由エネルギー密度と、開境界正方形のそれとの一致
（実数体への脱出: 完備性。q は 1 以下）」（`def_periodic_free_energy_density_le_one`）のうち、
開境界正方形の自由エネルギー密度との一致の式変形の具体版。

  f^per(q) = sup ρ_ℝ(A^per(q))     （上の定義）                         `periodicFreeEnergyDensity_eq_sSup`
           = sup ρ_ℝ(A^op(q))      （ρ_ℝ(A^per(q)) = ρ_ℝ(A^op(q))、同じ集合の上限は同じ）
                                                                          `periodicRealizedLowerSet_eq_openSquare_of_le_one`
           = f^op(q)               （def_open_square_free_energy_density）  `openSquareFreeEnergyDensity_eq_sSup`
-/
import Ising2DLambda.ThermodynamicLimit.PeriodicFreeEnergyDensity
import Ising2DLambda.ThermodynamicLimit.OpenSquareFreeEnergyDensitySupremum

namespace Ising2DLambda.ThermodynamicLimit

open FreeEntropy

/-- `0 < q ≤ 1` で `f^per(q) = f^op(q)`。 -/
theorem periodicFreeEnergyDensity_eq_openSquare_of_le_one {q : ℚ} (hq0 : 0 < q) (hq1 : q ≤ 1) :
    periodicFreeEnergyDensity q = openSquareFreeEnergyDensity q :=
  calc
    periodicFreeEnergyDensity q = sSup (periodicRealizedLowerSet q) :=
      periodicFreeEnergyDensity_eq_sSup q
    _ = sSup (openSquareRealizedLowerSet q) := by
      rw [periodicRealizedLowerSet_eq_openSquare_of_le_one hq0 hq1]
    _ = openSquareFreeEnergyDensity q := (openSquareFreeEnergyDensity_eq_sSup q).symm

end Ising2DLambda.ThermodynamicLimit
