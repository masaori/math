import Ising2DLambda.ThermodynamicLimit.OpenRectangleIteratedGluingSecondRational

namespace Ising2DLambda.ThermodynamicLimit

variable (a b : ℕ)

/-- `claim_open_rectangle_iterated_gluing_second_rational` の `1 ≤ q` の場合:
`(Z^op_{a,b}(q))^k ≤ Z^op_{a,kb}(q) ≤ q^{(k-1)a} (Z^op_{a,b}(q))^k`。 -/
theorem openPartitionValueRat_iteratedGlueSecond_bounds_of_one_le
    (hb : 0 < b) {q : ℚ} (hq : 1 ≤ q) :
    ∀ k : ℕ, 1 ≤ k →
      openPartitionValueRat a b q ^ k ≤ openPartitionValueRat a (k * b) q ∧
        openPartitionValueRat a (k * b) q ≤
          q ^ ((k - 1) * a) * openPartitionValueRat a b q ^ k := by
  have hq0 : (0 : ℚ) < q := lt_of_lt_of_le zero_lt_one hq
  intro k hk
  induction k, hk using Nat.le_induction with
  | base =>
      constructor
      · exact le_of_eq (by
          calc openPartitionValueRat a b q ^ 1
              = openPartitionValueRat a b q := pow_one _
            _ = openPartitionValueRat a (1 * b) q := by rw [Nat.one_mul])
      · exact le_of_eq (by
          calc openPartitionValueRat a (1 * b) q
              = openPartitionValueRat a b q := by rw [Nat.one_mul]
            _ = openPartitionValueRat a b q ^ 1 := (pow_one _).symm
            _ = 1 * openPartitionValueRat a b q ^ 1 := (one_mul _).symm
            _ = q ^ 0 * openPartitionValueRat a b q ^ 1 := by rw [pow_zero]
            _ = q ^ (0 * a) * openPartitionValueRat a b q ^ 1 := by rw [Nat.zero_mul]
            _ = q ^ ((1 - 1) * a) * openPartitionValueRat a b q ^ 1 := by rw [Nat.sub_self])
  | succ k hk ih =>
      have hkb : 0 < k * b := Nat.mul_pos hk hb
      have hglue := openPartitionValueRat_glueSecond_bounds_of_one_le a (k * b) b hkb hb hq
      have hz0 : (0 : ℚ) ≤ openPartitionValueRat a b q := (openPartitionValueRat_pos a b hq0).le
      have hka : k * a = a + (k - 1) * a := by
        conv_lhs => rw [← Nat.sub_add_cancel hk]
        rw [Nat.add_mul, Nat.one_mul]
        exact Nat.add_comm _ _
      constructor
      · -- 下からの評価。
        calc openPartitionValueRat a b q ^ (k + 1)
            = openPartitionValueRat a b q ^ k * openPartitionValueRat a b q := pow_succ _ _
          _ ≤ openPartitionValueRat a (k * b) q * openPartitionValueRat a b q :=
              mul_le_mul_of_nonneg_right ih.1 hz0
          _ ≤ openPartitionValueRat a (k * b + b) q := hglue.1
          _ = openPartitionValueRat a ((k + 1) * b) q := by rw [Nat.succ_mul]
      · -- 上からの評価（人手証明の calc と同じ順）。
        calc openPartitionValueRat a ((k + 1) * b) q
            = openPartitionValueRat a (k * b + b) q := by rw [Nat.succ_mul]
          _ ≤ q ^ a * (openPartitionValueRat a (k * b) q * openPartitionValueRat a b q) :=
              hglue.2
          _ ≤ q ^ a * (q ^ ((k - 1) * a) * openPartitionValueRat a b q ^ k *
                openPartitionValueRat a b q) := by
              apply mul_le_mul_of_nonneg_left _ (pow_pos_by_induction_rat hq0 a).le
              exact mul_le_mul_of_nonneg_right ih.2 hz0
          _ = q ^ a * q ^ ((k - 1) * a) *
                (openPartitionValueRat a b q ^ k * openPartitionValueRat a b q) := by
              rw [mul_assoc, mul_assoc]
          _ = q ^ a * q ^ ((k - 1) * a) * openPartitionValueRat a b q ^ (k + 1) := by
              rw [pow_succ]
          _ = q ^ (a + (k - 1) * a) * openPartitionValueRat a b q ^ (k + 1) := by
              rw [pow_add q a ((k - 1) * a)]
          _ = q ^ (k * a) * openPartitionValueRat a b q ^ (k + 1) := by rw [hka]
          _ = q ^ ((k + 1 - 1) * a) * openPartitionValueRat a b q ^ (k + 1) := by
              rw [Nat.add_sub_cancel]

end Ising2DLambda.ThermodynamicLimit
