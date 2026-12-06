import Ising2DLambda.ThermodynamicLimit.OpenSquareBlockTilingLog

namespace Ising2DLambda.ThermodynamicLimit

open FreeEntropy

/-- `claim_open_square_block_tiling_log` の `1 ≤ q` の場合:
`k²·log Z^op_{a,a}(q) ≤_Λ log Z^op_{ka,ka}(q) ≤_Λ 2k(k-1)a·log q + k²·log Z^op_{a,a}(q)`。 -/
theorem logOrderLE_openSquareBlockTilingLog_bounds_of_one_le
    (a k : ℕ) (ha : 0 < a) (hk : 1 ≤ k) {q : ℚ} (hq : 1 ≤ q) :
    logOrderLE ((k * k) • logRat (openPartitionValueRat a a q))
        (logRat (openPartitionValueRat (k * a) (k * a) q)) ∧
      logOrderLE (logRat (openPartitionValueRat (k * a) (k * a) q))
        ((2 * (k * ((k - 1) * a))) • logRat q +
          (k * k) • logRat (openPartitionValueRat a a q)) := by
  have hq0 : 0 < q := lt_of_lt_of_le one_pos hq
  -- 準備の第一: 値と両側の評価の値の正値性
  have hZa : 0 < openPartitionValueRat a a q := openPartitionValueRat_pos a a hq0
  have hZka : 0 < openPartitionValueRat (k * a) (k * a) q :=
    openPartitionValueRat_pos (k * a) (k * a) hq0
  have hinner : 0 < q ^ ((k - 1) * a) * openPartitionValueRat a a q ^ k :=
    mul_pos (pow_pos_by_induction_rat hq0 _) (pow_pos_by_induction_rat hZa _)
  have hlow : 0 < q ^ ((k - 1) * (k * a)) *
      (q ^ ((k - 1) * a) * openPartitionValueRat a a q ^ k) ^ k :=
    mul_pos (pow_pos_by_induction_rat hq0 _) (pow_pos_by_induction_rat hinner _)
  have hup : 0 < (openPartitionValueRat a a q ^ k) ^ k :=
    pow_pos_by_induction_rat (pow_pos_by_induction_rat hZa _) _
  -- ブロック敷き詰め評価（claim_open_square_block_tiling_rational の 1≤q の場合）
  have hbounds := openPartitionValueRat_squareBlockTiling_bounds_of_one_le a k ha hk hq
  constructor
  · -- 対数の順序移送（claim_rational_log_order_iff）と準備の第三
    have h := (logRat_le_iff hup hZka).mp hbounds.1
    rwa [logRat_blockTilingUpperValue_eq a k hq0] at h
  · -- 対数の順序移送（claim_rational_log_order_iff）と準備の第二
    have h := (logRat_le_iff hZka hlow).mp hbounds.2
    rwa [logRat_blockTilingLowerValue_eq a k hq0] at h

end Ising2DLambda.ThermodynamicLimit
