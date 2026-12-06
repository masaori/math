/-
章「熱力学極限」の「開境界正方形の下組の実現像（実数体への脱出: 実対数）」
（`def_open_square_realized_lower_set`）の具体版。
定義ブロックなので必要十分版は無い。

  人手証明（定義と二つの性質）                                           このファイル
  ρ_ℝ(A^op(q)) := { ρ_ℝ(μ) | μ ∈ A^op(q) } ⊂ ℝ                              `openSquareRealizedLowerSet`
  空でない: A^op(q) ≠ ∅（claim_open_square_density_lower_set_nonempty）          `openSquareRealizedLowerSet_nonempty`
  上に有界の含意の鎖:
    μ ∈ A^op(q) ⟹ μ ≤_{Λ_ℚ} ι(ℓ_2)+2·ι(log(1+q))（…_le_upper_bound）
                ⟹ ρ_ℝ(μ) ≤ ρ_ℝ(ι(ℓ_2)+2·ι(log(1+q))) = b(q)（順序保存）     `realizeRational_le_realizeRational_upperBound_of_mem_openSquareDensityLowerSet`
    したがって b(q) は上界                                                  `openSquareRealizedLowerSet_bddAbove`
実対数について使うのは順序保存 `realizeRational_le_of_rationalLogOrderLE` だけである。完備性は使わない。
-/
import Ising2DLambda.ThermodynamicLimit.RationalLogOrderGroupRealizationMonotone
import Ising2DLambda.ThermodynamicLimit.OpenSquareDensityLowerSetLeUpperBound

namespace Ising2DLambda.ThermodynamicLimit

open FreeEntropy

/-- 下組 `A^op(q)` の実現像 `ρ_ℝ(A^op(q)) ⊂ ℝ`。 -/
noncomputable def openSquareRealizedLowerSet (q : ℚ) : Set ℝ :=
  realizeRational '' openSquareDensityLowerSet q

/-- 空でない: `A^op(q)` が空でない（`claim_open_square_density_lower_set_nonempty`）ので、その像も空でない。 -/
theorem openSquareRealizedLowerSet_nonempty {q : ℚ} (hq : 0 < q) :
    (openSquareRealizedLowerSet q).Nonempty :=
  (openSquareDensityLowerSet_nonempty hq).image realizeRational

/-- 含意の鎖: `μ ∈ A^op(q)` ⟹ `μ ≤_{Λ_ℚ} ι(ℓ_2)+2·ι(log(1+q))` ⟹ `ρ_ℝ(μ) ≤ b(q)`。 -/
theorem realizeRational_le_realizeRational_upperBound_of_mem_openSquareDensityLowerSet {q : ℚ}
    (hq : 0 < q) {μ : RationalLogOrderGroup} (hμ : μ ∈ openSquareDensityLowerSet q) :
    realizeRational μ ≤
      realizeRational (toRational (generator ⟨2, Nat.prime_two⟩) +
        (2 : ℚ) • toRational (logRat (1 + q))) := by
  -- 一段目: claim_open_square_density_lower_set_le_upper_bound
  have h1 := rationalLogOrderLE_upperBound_of_mem_openSquareDensityLowerSet hq hμ
  -- 二段目: claim_rational_log_order_group_realization_monotone
  exact realizeRational_le_of_rationalLogOrderLE _ _ h1

/-- 上に有界: `b(q)` が上界。 -/
theorem openSquareRealizedLowerSet_bddAbove {q : ℚ} (hq : 0 < q) :
    BddAbove (openSquareRealizedLowerSet q) := by
  refine ⟨realizeRational (toRational (generator ⟨2, Nat.prime_two⟩) +
    (2 : ℚ) • toRational (logRat (1 + q))), ?_⟩
  rintro t ⟨μ, hμ, rfl⟩
  exact realizeRational_le_realizeRational_upperBound_of_mem_openSquareDensityLowerSet hq hμ

end Ising2DLambda.ThermodynamicLimit
