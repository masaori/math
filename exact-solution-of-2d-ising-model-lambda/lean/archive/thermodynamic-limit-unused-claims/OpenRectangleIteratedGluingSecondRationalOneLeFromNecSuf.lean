import Ising2DLambda.ThermodynamicLimit.OpenRectangleIteratedGluingSecondRationalFromNecSuf

namespace Ising2DLambda.ThermodynamicLimit

open NecSuf.ThermodynamicLimit

/-- `1 ≤ q` の場合の導出。 -/
theorem openPartitionValueRat_iteratedGlueSecond_bounds_of_one_le_from_necSuf
    (a b : ℕ) (hb : 0 < b) {q : ℚ} (hq : 1 ≤ q) :
    ∀ k : ℕ, 1 ≤ k →
      openPartitionValueRat a b q ^ k ≤ openPartitionValueRat a (k * b) q ∧
        openPartitionValueRat a (k * b) q ≤
          q ^ ((k - 1) * a) * openPartitionValueRat a b q ^ k := by
  have hq0 : (0 : ℚ) < q := lt_of_lt_of_le zero_lt_one hq
  intro k hk
  have h := NecSuf.ThermodynamicLimit.iterated_glue_pow_bounds_necSuf
    (fun n => openPartitionValueRat a (n * b) q) (openPartitionValueRat a b q)
    1 (q ^ a)
    (openPartitionValueRat_pos a b hq0).le zero_le_one (pow_pos_by_induction_rat hq0 a).le
    (by rw [Nat.one_mul])
    (fun m hm => by
      show (1 : ℚ) * (openPartitionValueRat a (m * b) q * openPartitionValueRat a b q) ≤
        openPartitionValueRat a ((m + 1) * b) q
      rw [one_mul, Nat.succ_mul]
      exact (openPartitionValueRat_glueSecond_bounds_of_one_le a (m * b) b
        (Nat.mul_pos hm hb) hb hq).1)
    (fun m hm => by
      show openPartitionValueRat a ((m + 1) * b) q ≤
        q ^ a * (openPartitionValueRat a (m * b) q * openPartitionValueRat a b q)
      rw [Nat.succ_mul]
      exact (openPartitionValueRat_glueSecond_bounds_of_one_le a (m * b) b
        (Nat.mul_pos hm hb) hb hq).2)
    k hk
  constructor
  · calc openPartitionValueRat a b q ^ k
        = 1 * openPartitionValueRat a b q ^ k := (one_mul _).symm
      _ = (1 : ℚ) ^ (k - 1) * openPartitionValueRat a b q ^ k := by rw [one_pow]
      _ ≤ openPartitionValueRat a (k * b) q := h.1
  · calc openPartitionValueRat a (k * b) q
        ≤ (q ^ a) ^ (k - 1) * openPartitionValueRat a b q ^ k := h.2
      _ = q ^ ((k - 1) * a) * openPartitionValueRat a b q ^ k := by
          rw [← pow_mul, Nat.mul_comm a (k - 1)]

end Ising2DLambda.ThermodynamicLimit
