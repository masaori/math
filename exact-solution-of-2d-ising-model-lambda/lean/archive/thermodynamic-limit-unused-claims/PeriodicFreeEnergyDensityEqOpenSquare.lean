/-
参照用ノート `note_thermodynamic_limit_def_open_square_realized_lower_set_free_energy_density_archived`
に移した「周期境界の自由エネルギー密度と開境界正方形の自由エネルギー密度の一致」の具体版。

  f^per(q) = f^op(q)（同じ集合の上限は同じ）                                 `periodicFreeEnergyDensity_eq_openSquare_of_le_one`
-/
import Ising2DLambda.ThermodynamicLimit.PeriodicFreeEnergyDensity
import Ising2DLambda.ThermodynamicLimit.OpenSquareFreeEnergyDensitySupremum

namespace Ising2DLambda.ThermodynamicLimit

open FreeEntropy

/-- `f^per(q) = f^op(q)`（同じ集合の上限は同じ実数）。 -/
theorem periodicFreeEnergyDensity_eq_openSquare_of_le_one {q : ℚ} (hq0 : 0 < q) (hq1 : q ≤ 1) :
    periodicFreeEnergyDensity q = openSquareFreeEnergyDensity q := by
  apply (periodicFreeEnergyDensity_isLUB_of_le_one hq0 hq1).unique
  rw [periodicRealizedLowerSet_eq_openSquare_of_le_one hq0 hq1]
  exact isLUB_csSup (openSquareRealizedLowerSet_nonempty hq0)
    (openSquareRealizedLowerSet_bddAbove hq0)

end Ising2DLambda.ThermodynamicLimit
