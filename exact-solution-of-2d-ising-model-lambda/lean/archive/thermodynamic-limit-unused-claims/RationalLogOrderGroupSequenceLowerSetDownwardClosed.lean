/- 退避: 本文から参照用ノート「列が定める下組の下閉性」へ移した主張の具体版
（元は Ising2DLambda/ThermodynamicLimit/RationalLogOrderGroupSequenceLowerSet.lean）。ビルドの対象ではない。 -/
import Ising2DLambda.ThermodynamicLimit.RationalLogOrderGroupSequenceLowerSet

namespace Ising2DLambda.ThermodynamicLimit

/-- `claim_rational_log_order_group_sequence_lower_set_downward_closed`。
`μ ∈ A` かつ `μ' ≤_{Λ_ℚ} μ` なら `μ' ∈ A`。 -/
theorem mem_rationalLogOrderSequenceLowerSet_of_le (l : ℕ → RationalLogOrderGroup)
    {μ μ' : RationalLogOrderGroup} (hμ : μ ∈ rationalLogOrderSequenceLowerSet l)
    (hle : rationalLogOrderLE μ' μ) : μ' ∈ rationalLogOrderSequenceLowerSet l := by
  -- μ の証人 ε, N を取る
  obtain ⟨ε, hε0, hεne, N, hN1, hN⟩ := hμ
  -- 同じ ε, N を μ' の証人にする
  refine ⟨ε, hε0, hεne, N, hN1, ?_⟩
  intro L hL
  -- μ' + ε ≤ μ + ε（claim_rational_log_order_group_add_monotone）
  have h1 : rationalLogOrderLE (μ' + ε) (μ + ε) := rationalLogOrderLE_add_right hle ε
  -- μ + ε ≤ λ_L（証人の性質）
  have h2 : rationalLogOrderLE (μ + ε) (l L) := hN L hL
  -- 推移律（claim_rational_log_order_group_order_transitive）
  exact rationalLogOrderLE_trans h1 h2

end Ising2DLambda.ThermodynamicLimit
