/-
章「熱力学極限」の「有理係数の対数順序群の列が定める下組」（`def_rational_log_order_group_sequence_lower_set`）の具体版
（人手証明と 1 対 1 に対応させる）。

  人手証明                                                          このファイル
  下組 A((λ_L)) := { μ | ∃ ε (0 ≤ ε, ε ≠ 0) ∃ N ≥ 1 ∀ L ≥ N,
                    μ + ε ≤_{Λ_ℚ} λ_L }                              `rationalLogOrderSequenceLowerSet`
    （列は `ℕ → Λ_ℚ`。人手証明は L ≥ 1 の上の列だが、N ≥ 1 なので L = 0 の値は参照されない）

使うのは Λ_ℚ の加法と順序 `rationalLogOrderLE` だけである。極限の存在は主張しない。
住処は ℕ・ℚ・Λ・Λ_ℚ のみで、ℝ / ℂ は現れない。
-/
import Ising2DLambda.ThermodynamicLimit.RationalLogOrderGroupAddMonotone
import Ising2DLambda.ThermodynamicLimit.RationalLogOrderGroupLinearOrder

namespace Ising2DLambda.ThermodynamicLimit

/-- `def_rational_log_order_group_sequence_lower_set`。列 `l` が定める下組。 -/
def rationalLogOrderSequenceLowerSet (l : ℕ → RationalLogOrderGroup) :
    Set RationalLogOrderGroup :=
  { μ | ∃ ε : RationalLogOrderGroup, rationalLogOrderLE 0 ε ∧ ε ≠ 0 ∧
      ∃ N : ℕ, 1 ≤ N ∧ ∀ L : ℕ, N ≤ L → rationalLogOrderLE (μ + ε) (l L) }

end Ising2DLambda.ThermodynamicLimit
