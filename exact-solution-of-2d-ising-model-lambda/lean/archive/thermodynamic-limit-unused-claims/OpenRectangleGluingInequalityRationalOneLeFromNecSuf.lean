import Ising2DLambda.ThermodynamicLimit.OpenRectangleGluingInequalityRationalFromNecSuf

namespace Ising2DLambda.ThermodynamicLimit

open Finset

/-- 第一の座標の向き、`1 ≤ q` の場合の導出。 -/
theorem openPartitionValueRat_glueFirst_bounds_of_one_le_from_necSuf
    (a b c : ℕ) (ha : 0 < a) (hc : 0 < c) {q : ℚ} (hq : 1 ≤ q) :
    openPartitionValueRat a b q * openPartitionValueRat c b q ≤
        openPartitionValueRat (a + c) b q ∧
      openPartitionValueRat (a + c) b q ≤
        q ^ b * (openPartitionValueRat a b q * openPartitionValueRat c b q) := by
  have hq0 : (0 : ℚ) ≤ q := le_trans zero_le_one hq
  have h := NecSuf.ThermodynamicLimit.sum_pow_glue_bounds_necSuf
    (openConfigGlueEquivFirst a b c) q
    (openBrokenBondCount a b) (openBrokenBondCount c b)
    (openBrokenBondCount (a + c) b)
    (openSeamBrokenCountFirst a b c ha hc)
    (fun σ τ => openBrokenBondCount_glueFirst a b c ha hc σ τ)
    1 (q ^ b) hq0
    (fun σ τ => one_le_pow_by_induction_rat hq _)
    (fun σ τ => pow_le_pow_of_one_le_of_exp_le_by_induction_rat hq
      (openSeamBrokenCountFirst_le a b c ha hc σ τ))
  rw [one_mul] at h
  rw [openPartitionValueRat_eq_sum a b, openPartitionValueRat_eq_sum c b,
    openPartitionValueRat_eq_sum (a + c) b]
  exact h

/-- 第二の座標の向き、`1 ≤ q` の場合の導出。 -/
theorem openPartitionValueRat_glueSecond_bounds_of_one_le_from_necSuf
    (a b c : ℕ) (hb : 0 < b) (hc : 0 < c) {q : ℚ} (hq : 1 ≤ q) :
    openPartitionValueRat a b q * openPartitionValueRat a c q ≤
        openPartitionValueRat a (b + c) q ∧
      openPartitionValueRat a (b + c) q ≤
        q ^ a * (openPartitionValueRat a b q * openPartitionValueRat a c q) := by
  have hq0 : (0 : ℚ) ≤ q := le_trans zero_le_one hq
  have h := NecSuf.ThermodynamicLimit.sum_pow_glue_bounds_necSuf
    (openConfigGlueEquivSecond a b c) q
    (openBrokenBondCount a b) (openBrokenBondCount a c)
    (openBrokenBondCount a (b + c))
    (openSeamBrokenCountSecond a b c hb hc)
    (fun σ τ => openBrokenBondCount_glueSecond a b c hb hc σ τ)
    1 (q ^ a) hq0
    (fun σ τ => one_le_pow_by_induction_rat hq _)
    (fun σ τ => pow_le_pow_of_one_le_of_exp_le_by_induction_rat hq
      (openSeamBrokenCountSecond_le a b c hb hc σ τ))
  rw [one_mul] at h
  rw [openPartitionValueRat_eq_sum a b, openPartitionValueRat_eq_sum a c,
    openPartitionValueRat_eq_sum a (b + c)]
  exact h

end Ising2DLambda.ThermodynamicLimit
