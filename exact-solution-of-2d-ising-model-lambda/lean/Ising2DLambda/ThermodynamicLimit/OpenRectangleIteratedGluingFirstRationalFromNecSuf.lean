/- 具体版の反復接合評価（正の有理点）が必要十分版の特殊化であることを示す。
必要十分版 `iterated_glue_pow_bounds_necSuf` は実数版と共有する（半環と順序だけを仮定し、
有理数体・実数体は本質でない）。
`P` を「k 枚接いだ長方形の値 k ↦ Z^op_{ka,b}(q)」、`z` を一枚の値、一段の上下評価を
一回の接合不等式（low = q^b・high = 1）へ
それぞれ代入する。`q^{(k-1)b} = (q^b)^{k-1}` は冪の指数法則、`1^{k-1} = 1` で
接合面因子の無い側が復元される。 -/
import Ising2DLambda.ThermodynamicLimit.OpenRectangleIteratedGluingFirstRational
import Ising2DLambda.NecSuf.ThermodynamicLimit.OpenRectangleIteratedGluingFirst

namespace Ising2DLambda.ThermodynamicLimit

open NecSuf.ThermodynamicLimit

/-- `0 < q ≤ 1` の場合の導出。 -/
theorem openPartitionValueRat_iteratedGlueFirst_bounds_of_le_one_from_necSuf
    (a b : ℕ) (ha : 0 < a) {q : ℚ} (hq0 : 0 < q) (hq1 : q ≤ 1) :
    ∀ k : ℕ, 1 ≤ k →
      q ^ ((k - 1) * b) * openPartitionValueRat a b q ^ k ≤
          openPartitionValueRat (k * a) b q ∧
        openPartitionValueRat (k * a) b q ≤ openPartitionValueRat a b q ^ k := by
  intro k hk
  have h := NecSuf.ThermodynamicLimit.iterated_glue_pow_bounds_necSuf
    (fun n => openPartitionValueRat (n * a) b q) (openPartitionValueRat a b q)
    (q ^ b) 1
    (openPartitionValueRat_pos a b hq0).le (pow_pos_by_induction_rat hq0 b).le zero_le_one
    (by rw [Nat.one_mul])
    (fun m hm => by
      show q ^ b * (openPartitionValueRat (m * a) b q * openPartitionValueRat a b q) ≤
        openPartitionValueRat ((m + 1) * a) b q
      rw [Nat.succ_mul]
      exact (openPartitionValueRat_glueFirst_bounds_of_le_one (m * a) b a
        (Nat.mul_pos hm ha) ha hq0 hq1).1)
    (fun m hm => by
      show openPartitionValueRat ((m + 1) * a) b q ≤
        1 * (openPartitionValueRat (m * a) b q * openPartitionValueRat a b q)
      rw [one_mul, Nat.succ_mul]
      exact (openPartitionValueRat_glueFirst_bounds_of_le_one (m * a) b a
        (Nat.mul_pos hm ha) ha hq0 hq1).2)
    k hk
  constructor
  · calc q ^ ((k - 1) * b) * openPartitionValueRat a b q ^ k
        = (q ^ b) ^ (k - 1) * openPartitionValueRat a b q ^ k := by
          rw [Nat.mul_comm (k - 1) b, pow_mul]
      _ ≤ openPartitionValueRat (k * a) b q := h.1
  · calc openPartitionValueRat (k * a) b q
        ≤ (1 : ℚ) ^ (k - 1) * openPartitionValueRat a b q ^ k := h.2
      _ = 1 * openPartitionValueRat a b q ^ k := by rw [one_pow]
      _ = openPartitionValueRat a b q ^ k := one_mul _

end Ising2DLambda.ThermodynamicLimit
