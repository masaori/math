/-
章「熱力学極限」の「開境界正方形の自由エントロピー密度」（`def_open_square_free_entropy_density`）の具体版
（人手証明と 1 対 1 に対応させる）。

  人手証明の段                                                このファイル
  Ψ^op_L(q) := (1/L²)·ι(log Z^op_{L,L}(q)) ∈ Λ_ℚ               openScaledFreeEntropy

住処: ℕ・ℚ・Λ・Λ_ℚ のみ。ℝ / ℂ は現れない。周期境界の `scaledFreeEntropy`
（`RationalLogOrderGroup.lean`）と同じ形で、`freeEntropy L q` の代わりに開境界正方形の値
`openPartitionValueRat L L q` の対数 `logRat` を置いたものである。
-/
import Ising2DLambda.ThermodynamicLimit.RationalLogOrderGroup
import Ising2DLambda.ThermodynamicLimit.OpenRectanglePartitionValueRational

namespace Ising2DLambda.ThermodynamicLimit

open FreeEntropy

/-- `def_open_square_free_entropy_density`。開境界正方形の自由エントロピー密度
`Ψ^op_L(q) := (1/L^2)·ι(log Z^op_{L,L}(q)) ∈ Λ_ℚ`。 -/
noncomputable def openScaledFreeEntropy (L : ℕ) [NeZero L] (q : ℚ) : RationalLogOrderGroup :=
  ((1 : ℚ) / ((L : ℚ) ^ 2)) • toRational (logRat (openPartitionValueRat L L q))

end Ising2DLambda.ThermodynamicLimit
