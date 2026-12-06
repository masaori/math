import Ising2DLambda.ThermodynamicLimit.OpenRectangleIteratedGluingFirstRationalFromNecSuf

namespace Ising2DLambda.ThermodynamicLimit

open NecSuf.ThermodynamicLimit

/-- `1 ≤ q` の場合の導出。 -/
theorem openPartitionValueRat_iteratedGlueFirst_bounds_of_one_le_from_necSuf
    (a b : ℕ) (ha : 0 < a) {q : ℚ} (hq : 1 ≤ q) :
    ∀ k : ℕ, 1 ≤ k →
      openPartitionValueRat a b q ^ k ≤ openPartitionValueRat (k * a) b q ∧
        openPartitionValueRat (k * a) b q ≤
          q ^ ((k - 1) * b) * openPartitionValueRat a b q ^ k := by
  have hq0 : (0 : ℚ) < q := lt_of_lt_of_le zero_lt_one hq
  intro k hk
  have h := NecSuf.ThermodynamicLimit.iterated_glue_pow_bounds_necSuf
    (fun n => openPartitionValueRat (n * a) b q) (openPartitionValueRat a b q)
    1 (q ^ b)
    (openPartitionValueRat_pos a b hq0).le zero_le_one (pow_pos_by_induction_rat hq0 b).le
    (by rw [Nat.one_mul])
    (fun m hm => by
      show (1 : ℚ) * (openPartitionValueRat (m * a) b q * openPartitionValueRat a b q) ≤
        openPartitionValueRat ((m + 1) * a) b q
      rw [one_mul, Nat.succ_mul]
      exact (openPartitionValueRat_glueFirst_bounds_of_one_le (m * a) b a
        (Nat.mul_pos hm ha) ha hq).1)
    (fun m hm => by
      show openPartitionValueRat ((m + 1) * a) b q ≤
        q ^ b * (openPartitionValueRat (m * a) b q * openPartitionValueRat a b q)
      rw [Nat.succ_mul]
      exact (openPartitionValueRat_glueFirst_bounds_of_one_le (m * a) b a
        (Nat.mul_pos hm ha) ha hq).2)
    k hk
  constructor
  · calc openPartitionValueRat a b q ^ k
        = 1 * openPartitionValueRat a b q ^ k := (one_mul _).symm
      _ = (1 : ℚ) ^ (k - 1) * openPartitionValueRat a b q ^ k := by rw [one_pow]
      _ ≤ openPartitionValueRat (k * a) b q := h.1
  · calc openPartitionValueRat (k * a) b q
        ≤ (q ^ b) ^ (k - 1) * openPartitionValueRat a b q ^ k := h.2
      _ = q ^ ((k - 1) * b) * openPartitionValueRat a b q ^ k := by
          rw [← pow_mul, Nat.mul_comm b (k - 1)]

end Ising2DLambda.ThermodynamicLimit
