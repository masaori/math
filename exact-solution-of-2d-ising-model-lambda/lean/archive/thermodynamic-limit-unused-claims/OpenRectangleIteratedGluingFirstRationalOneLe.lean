import Ising2DLambda.ThermodynamicLimit.OpenRectangleIteratedGluingFirstRational

namespace Ising2DLambda.ThermodynamicLimit

variable (a b : ℕ)

/-- `claim_open_rectangle_iterated_gluing_first_rational` の `1 ≤ q` の場合:
`(Z^op_{a,b}(q))^k ≤ Z^op_{ka,b}(q) ≤ q^{(k-1)b} (Z^op_{a,b}(q))^k`。 -/
theorem openPartitionValueRat_iteratedGlueFirst_bounds_of_one_le
    (ha : 0 < a) {q : ℚ} (hq : 1 ≤ q) :
    ∀ k : ℕ, 1 ≤ k →
      openPartitionValueRat a b q ^ k ≤ openPartitionValueRat (k * a) b q ∧
        openPartitionValueRat (k * a) b q ≤
          q ^ ((k - 1) * b) * openPartitionValueRat a b q ^ k := by
  have hq0 : (0 : ℚ) < q := lt_of_lt_of_le zero_lt_one hq
  intro k hk
  induction k, hk using Nat.le_induction with
  | base =>
      constructor
      · exact le_of_eq (by
          calc openPartitionValueRat a b q ^ 1
              = openPartitionValueRat a b q := pow_one _
            _ = openPartitionValueRat (1 * a) b q := by rw [Nat.one_mul])
      · exact le_of_eq (by
          calc openPartitionValueRat (1 * a) b q
              = openPartitionValueRat a b q := by rw [Nat.one_mul]
            _ = openPartitionValueRat a b q ^ 1 := (pow_one _).symm
            _ = 1 * openPartitionValueRat a b q ^ 1 := (one_mul _).symm
            _ = q ^ 0 * openPartitionValueRat a b q ^ 1 := by rw [pow_zero]
            _ = q ^ (0 * b) * openPartitionValueRat a b q ^ 1 := by rw [Nat.zero_mul]
            _ = q ^ ((1 - 1) * b) * openPartitionValueRat a b q ^ 1 := by rw [Nat.sub_self])
  | succ k hk ih =>
      have hka : 0 < k * a := Nat.mul_pos hk ha
      have hglue := openPartitionValueRat_glueFirst_bounds_of_one_le (k * a) b a hka ha hq
      have hz0 : (0 : ℚ) ≤ openPartitionValueRat a b q := (openPartitionValueRat_pos a b hq0).le
      have hkb : k * b = b + (k - 1) * b := by
        conv_lhs => rw [← Nat.sub_add_cancel hk]
        rw [Nat.add_mul, Nat.one_mul]
        exact Nat.add_comm _ _
      constructor
      · -- 下からの評価。
        calc openPartitionValueRat a b q ^ (k + 1)
            = openPartitionValueRat a b q ^ k * openPartitionValueRat a b q := pow_succ _ _
          _ ≤ openPartitionValueRat (k * a) b q * openPartitionValueRat a b q :=
              mul_le_mul_of_nonneg_right ih.1 hz0
          _ ≤ openPartitionValueRat (k * a + a) b q := hglue.1
          _ = openPartitionValueRat ((k + 1) * a) b q := by rw [Nat.succ_mul]
      · -- 上からの評価（人手証明の calc と同じ順）。
        calc openPartitionValueRat ((k + 1) * a) b q
            = openPartitionValueRat (k * a + a) b q := by rw [Nat.succ_mul]
          _ ≤ q ^ b * (openPartitionValueRat (k * a) b q * openPartitionValueRat a b q) :=
              hglue.2
          _ ≤ q ^ b * (q ^ ((k - 1) * b) * openPartitionValueRat a b q ^ k *
                openPartitionValueRat a b q) := by
              apply mul_le_mul_of_nonneg_left _ (pow_pos_by_induction_rat hq0 b).le
              exact mul_le_mul_of_nonneg_right ih.2 hz0
          _ = q ^ b * q ^ ((k - 1) * b) *
                (openPartitionValueRat a b q ^ k * openPartitionValueRat a b q) := by
              rw [mul_assoc, mul_assoc]
          _ = q ^ b * q ^ ((k - 1) * b) * openPartitionValueRat a b q ^ (k + 1) := by
              rw [pow_succ]
          _ = q ^ (b + (k - 1) * b) * openPartitionValueRat a b q ^ (k + 1) := by
              rw [pow_add q b ((k - 1) * b)]
          _ = q ^ (k * b) * openPartitionValueRat a b q ^ (k + 1) := by rw [hkb]
          _ = q ^ ((k + 1 - 1) * b) * openPartitionValueRat a b q ^ (k + 1) := by
              rw [Nat.add_sub_cancel]

end Ising2DLambda.ThermodynamicLimit
