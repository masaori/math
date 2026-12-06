import Ising2DLambda.ThermodynamicLimit.OpenSquareBlockTilingDensity

namespace Ising2DLambda.ThermodynamicLimit

open FreeEntropy

/-- `claim_open_square_block_tiling_density` の `1 ≤ q` の場合:
`Ψ^op_a(q) ≤_{Λ_ℚ} Ψ^op_{ka}(q) ≤_{Λ_ℚ} (2(k-1)/(ka))·ι(log q) + Ψ^op_a(q)`。 -/
theorem rationalLogOrderLE_openSquareBlockTilingDensity_bounds_of_one_le
    (a k : ℕ) [NeZero a] [NeZero k] {q : ℚ} (hq : 1 ≤ q) :
    rationalLogOrderLE (openScaledFreeEntropy a q) (openScaledFreeEntropy (k * a) q) ∧
      rationalLogOrderLE (openScaledFreeEntropy (k * a) q)
        (((2 * ((k - 1 : ℕ) : ℚ)) / ((k : ℚ) * a)) • toRational (logRat q) +
          openScaledFreeEntropy a q) := by
  -- Λ の鎖（claim_open_square_block_tiling_log の 1≤q の場合）
  have hbounds := logOrderLE_openSquareBlockTilingLog_bounds_of_one_le a k
    (Nat.pos_of_ne_zero (NeZero.ne a)) (Nat.one_le_iff_ne_zero.mpr (NeZero.ne k)) hq
  constructor
  · -- 準備の第二 → 順序の移送 → 定義
    have h := (rationalLogOrderLE_scaled_toRational_iff (k * a) _ _).mpr hbounds.1
    rw [scaled_blockTilingUpperForm_eq a k q] at h
    exact h
  · -- 定義 → 順序の移送 → 準備の第三
    have h := (rationalLogOrderLE_scaled_toRational_iff (k * a) _ _).mpr hbounds.2
    rw [scaled_blockTilingLowerForm_eq a k q] at h
    exact h

end Ising2DLambda.ThermodynamicLimit
