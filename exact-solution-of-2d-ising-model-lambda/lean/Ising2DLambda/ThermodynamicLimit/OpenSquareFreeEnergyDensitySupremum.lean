/-
章「熱力学極限」の「下組の実現像の上限としての開境界正方形の自由エネルギー密度
（実数体への脱出: 完備性）」（`def_open_square_free_energy_density`）の具体版。
定義ブロックなので必要十分版は無い。

  人手証明（定義と上限の特徴づけ）                                       このファイル
  ρ_ℝ(A^op(q)) は空でなく上に有界（def_open_square_realized_lower_set）なので、
    完備性により上限を持つ                                                 `openSquareRealizedLowerSet_exists_isLUB`
  f^op(q) := sup ρ_ℝ(A^op(q))                                              `openSquareFreeEnergyDensity`
  上限の特徴づけ（上界である・最小である）                                 `openSquareFreeEnergyDensity_isLUB`
  f^op(q) は ρ_ℝ(A^op(q)) の上限に等しい                                    `openSquareFreeEnergyDensity_eq_sSup`
実数体の完備性はここで使う（`Real` の `ConditionallyCompleteLinearOrder`）。
-/
import Ising2DLambda.ThermodynamicLimit.OpenSquareFreeEnergyDensity

namespace Ising2DLambda.ThermodynamicLimit

open FreeEntropy

/-- 空でなく上に有界な実数の集合 `ρ_ℝ(A^op(q))` は上限を持つ（完備性）。 -/
theorem openSquareRealizedLowerSet_exists_isLUB {q : ℚ} (hq : 0 < q) :
    ∃ f : ℝ, IsLUB (openSquareRealizedLowerSet q) f :=
  ⟨sSup (openSquareRealizedLowerSet q),
    isLUB_csSup (openSquareRealizedLowerSet_nonempty hq) (openSquareRealizedLowerSet_bddAbove hq)⟩

/-- `def_open_square_free_energy_density`: 定義域 `0 < q` では上限の存在証明から
`f^op(q) := sup ρ_ℝ(A^op(q))` を選ぶ。 -/
noncomputable def openSquareFreeEnergyDensity (q : ℚ) : ℝ :=
  if hq : 0 < q then Classical.choose (openSquareRealizedLowerSet_exists_isLUB hq)
  else sSup (openSquareRealizedLowerSet q)

/-- 上限の特徴づけ: `f^op(q)` は `ρ_ℝ(A^op(q))` の上界であり（任意の `μ ∈ A^op(q)` で
`ρ_ℝ(μ) ≤ f^op(q)`）、最小である（全ての `μ` で `ρ_ℝ(μ) ≤ b` なら `f^op(q) ≤ b`）。 -/
theorem openSquareFreeEnergyDensity_isLUB {q : ℚ} (hq : 0 < q) :
    IsLUB (openSquareRealizedLowerSet q) (openSquareFreeEnergyDensity q) := by
  simpa [openSquareFreeEnergyDensity, hq] using
    (Classical.choose_spec (openSquareRealizedLowerSet_exists_isLUB hq))

/-- `f^op(q) = sup ρ_ℝ(A^op(q))`。 -/
theorem openSquareFreeEnergyDensity_eq_sSup (q : ℚ) :
    openSquareFreeEnergyDensity q = sSup (openSquareRealizedLowerSet q) := by
  by_cases hq : 0 < q
  · exact (openSquareFreeEnergyDensity_isLUB hq).unique
      (isLUB_csSup (openSquareRealizedLowerSet_nonempty hq) (openSquareRealizedLowerSet_bddAbove hq))
  · simp [openSquareFreeEnergyDensity, hq]

end Ising2DLambda.ThermodynamicLimit
