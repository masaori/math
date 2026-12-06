import Ising2DLambda.ThermodynamicLimit.OpenSquareBlockTilingRational

namespace Ising2DLambda.ThermodynamicLimit

/-- `claim_open_square_block_tiling_rational` の `1 ≤ q` の場合。 -/
theorem openPartitionValueRat_squareBlockTiling_bounds_of_one_le
    (a k : ℕ) (ha : 0 < a) (hk : 1 ≤ k) {q : ℚ} (hq : 1 ≤ q) :
    (openPartitionValueRat a a q ^ k) ^ k ≤ openPartitionValueRat (k * a) (k * a) q ∧
      openPartitionValueRat (k * a) (k * a) q ≤
        q ^ ((k - 1) * (k * a)) *
          (q ^ ((k - 1) * a) * openPartitionValueRat a a q ^ k) ^ k := by
  have hq0 : 0 < q := lt_of_lt_of_le zero_lt_one hq
  have hfirst := openPartitionValueRat_iteratedGlueFirst_bounds_of_one_le a a ha hq k hk
  have hsecond := openPartitionValueRat_iteratedGlueSecond_bounds_of_one_le
    (k * a) a ha hq k hk
  have hbase0 : 0 < openPartitionValueRat a a q ^ k :=
    pow_pos_by_induction_rat (openPartitionValueRat_pos a a hq0) _
  have hstrip0 : 0 < openPartitionValueRat (k * a) a q := openPartitionValueRat_pos _ _ hq0
  have hlowerPow := pow_le_pow_of_pos_of_le_by_induction_rat hbase0 hfirst.1 k
  have hupperPow := pow_le_pow_of_pos_of_le_by_induction_rat hstrip0 hfirst.2 k
  constructor
  · calc (openPartitionValueRat a a q ^ k) ^ k
        ≤ openPartitionValueRat (k * a) a q ^ k := hlowerPow
      _ ≤ openPartitionValueRat (k * a) (k * a) q := hsecond.1
  · calc openPartitionValueRat (k * a) (k * a) q
        ≤ q ^ ((k - 1) * (k * a)) * openPartitionValueRat (k * a) a q ^ k := hsecond.2
      _ ≤ q ^ ((k - 1) * (k * a)) *
          (q ^ ((k - 1) * a) * openPartitionValueRat a a q ^ k) ^ k :=
          mul_le_mul_of_nonneg_left hupperPow (pow_pos_by_induction_rat hq0 _).le

end Ising2DLambda.ThermodynamicLimit
