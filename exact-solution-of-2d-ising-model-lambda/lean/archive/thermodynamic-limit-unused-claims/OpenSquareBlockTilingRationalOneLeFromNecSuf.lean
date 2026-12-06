import Ising2DLambda.ThermodynamicLimit.OpenSquareBlockTilingRationalFromNecSuf

namespace Ising2DLambda.ThermodynamicLimit

open NecSuf.ThermodynamicLimit

theorem openPartitionValueRat_squareBlockTiling_bounds_of_one_le_from_necSuf
    (a k : ℕ) (ha : 0 < a) (hk : 1 ≤ k) {q : ℚ} (hq : 1 ≤ q) :
    (openPartitionValueRat a a q ^ k) ^ k ≤ openPartitionValueRat (k * a) (k * a) q ∧
      openPartitionValueRat (k * a) (k * a) q ≤
        q ^ ((k - 1) * (k * a)) *
          (q ^ ((k - 1) * a) * openPartitionValueRat a a q ^ k) ^ k := by
  have hq0 : 0 < q := lt_of_lt_of_le zero_lt_one hq
  have hfirst := openPartitionValueRat_iteratedGlueFirst_bounds_of_one_le a a ha hq k hk
  have hsecond := openPartitionValueRat_iteratedGlueSecond_bounds_of_one_le
    (k * a) a ha hq k hk
  simpa [one_mul] using
    (NecSuf.ThermodynamicLimit.two_direction_pow_bounds_necSuf
      (openPartitionValueRat a a q) (openPartitionValueRat (k * a) a q)
      (openPartitionValueRat (k * a) (k * a) q)
      1 (q ^ ((k - 1) * a)) 1 (q ^ ((k - 1) * (k * a))) k
      (openPartitionValueRat_pos a a hq0).le (openPartitionValueRat_pos (k * a) a hq0).le
      zero_le_one zero_le_one (pow_pos_by_induction_rat hq0 _).le
      (by simpa [one_mul] using hfirst) (by simpa [one_mul] using hsecond))

end Ising2DLambda.ThermodynamicLimit
