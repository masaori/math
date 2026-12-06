/-
参照用ノート `note_thermodynamic_limit_def_open_square_realized_lower_set_free_energy_density_archived`
に移した「下組の実現像の上限としての開境界正方形の自由エネルギー密度（実数体への脱出: 完備性）」の具体版。

  上限の定義: f^op(q) := sup ρ_ℝ(A^op(q))                                   `openSquareFreeEnergyDensity`（`sSup`）
  上限の特徴づけ: 上界である／最小である                                    `realizeRational_le_openSquareFreeEnergyDensity`（`le_csSup`）
                                                                              `openSquareFreeEnergyDensity_le_of_forall_le`（`csSup_le`）
-/
import Ising2DLambda.ThermodynamicLimit.OpenSquareFreeEnergyDensity

namespace Ising2DLambda.ThermodynamicLimit

open FreeEntropy

/-- `def_open_square_free_energy_density`: `f^op(q) := sup ρ_ℝ(A^op(q))`。
実数体の完備性はここで使う。 -/
noncomputable def openSquareFreeEnergyDensity (q : ℚ) : ℝ :=
  sSup (openSquareRealizedLowerSet q)

/-- 上限は上界である: `μ ∈ A^op(q)` なら `ρ_ℝ(μ) ≤ f^op(q)`。 -/
theorem realizeRational_le_openSquareFreeEnergyDensity {q : ℚ} (hq : 0 < q)
    {μ : RationalLogOrderGroup} (hμ : μ ∈ openSquareDensityLowerSet q) :
    realizeRational μ ≤ openSquareFreeEnergyDensity q :=
  le_csSup (openSquareRealizedLowerSet_bddAbove hq) ⟨μ, hμ, rfl⟩

/-- 上限は最小の上界である: すべての `μ ∈ A^op(q)` で `ρ_ℝ(μ) ≤ b` なら `f^op(q) ≤ b`。 -/
theorem openSquareFreeEnergyDensity_le_of_forall_le {q : ℚ} (hq : 0 < q) {b : ℝ}
    (hb : ∀ μ ∈ openSquareDensityLowerSet q, realizeRational μ ≤ b) :
    openSquareFreeEnergyDensity q ≤ b := by
  apply csSup_le (openSquareRealizedLowerSet_nonempty hq)
  rintro t ⟨μ, hμ, rfl⟩
  exact hb μ hμ

end Ising2DLambda.ThermodynamicLimit
