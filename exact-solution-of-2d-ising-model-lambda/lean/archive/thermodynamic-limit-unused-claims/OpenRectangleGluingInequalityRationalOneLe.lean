import Ising2DLambda.ThermodynamicLimit.OpenRectangleGluingInequalityRational

namespace Ising2DLambda.ThermodynamicLimit

open Finset PartitionPolynomial
variable (a b c : ℕ)

/-- `claim_open_rectangle_gluing_inequality_rational` の第一の座標の向き、`1 ≤ q` の場合:
`Z^op_{a,b}(q) Z^op_{c,b}(q) ≤ Z^op_{a+c,b}(q) ≤ q^b Z^op_{a,b}(q) Z^op_{c,b}(q)`。 -/
theorem openPartitionValueRat_glueFirst_bounds_of_one_le
    (ha : 0 < a) (hc : 0 < c) {q : ℚ} (hq : 1 ≤ q) :
    openPartitionValueRat a b q * openPartitionValueRat c b q ≤
        openPartitionValueRat (a + c) b q ∧
      openPartitionValueRat (a + c) b q ≤
        q ^ b * (openPartitionValueRat a b q * openPartitionValueRat c b q) := by
  have hq0 : 0 < q := lt_of_lt_of_le zero_lt_one hq
  constructor
  · rw [openPartitionValueRat_mul_eq_double_sum a b c b q,
      openPartitionValueRat_glueFirst_eq a b c ha hc q]
    refine sum_le_sum fun σ _ => sum_le_sum fun τ _ => ?_
    calc
      q ^ (openBrokenBondCount a b σ + openBrokenBondCount c b τ)
          = q ^ (openBrokenBondCount a b σ + openBrokenBondCount c b τ) * 1 :=
        (mul_one _).symm
      _ ≤ q ^ (openBrokenBondCount a b σ + openBrokenBondCount c b τ) *
            q ^ openSeamBrokenCountFirst a b c ha hc σ τ :=
        mul_le_mul_of_nonneg_left (one_le_pow_by_induction_rat hq _)
          (pow_pos_by_induction_rat hq0 _).le
  · rw [openPartitionValueRat_mul_eq_double_sum a b c b q,
      openPartitionValueRat_glueFirst_eq a b c ha hc q, mul_sum]
    refine sum_le_sum fun σ _ => ?_
    rw [mul_sum]
    refine sum_le_sum fun τ _ => ?_
    calc
      q ^ (openBrokenBondCount a b σ + openBrokenBondCount c b τ) *
            q ^ openSeamBrokenCountFirst a b c ha hc σ τ
          ≤ q ^ (openBrokenBondCount a b σ + openBrokenBondCount c b τ) * q ^ b :=
        mul_le_mul_of_nonneg_left
          (pow_le_pow_of_one_le_of_exp_le_by_induction_rat hq
            (openSeamBrokenCountFirst_le a b c ha hc σ τ))
          (pow_pos_by_induction_rat hq0 _).le
      _ = q ^ b * q ^ (openBrokenBondCount a b σ + openBrokenBondCount c b τ) :=
        mul_comm _ _

/-- `claim_open_rectangle_gluing_inequality_rational` の第二の座標の向き、`1 ≤ q` の場合:
`Z^op_{a,b}(q) Z^op_{a,c}(q) ≤ Z^op_{a,b+c}(q) ≤ q^a Z^op_{a,b}(q) Z^op_{a,c}(q)`。 -/
theorem openPartitionValueRat_glueSecond_bounds_of_one_le
    (hb : 0 < b) (hc : 0 < c) {q : ℚ} (hq : 1 ≤ q) :
    openPartitionValueRat a b q * openPartitionValueRat a c q ≤
        openPartitionValueRat a (b + c) q ∧
      openPartitionValueRat a (b + c) q ≤
        q ^ a * (openPartitionValueRat a b q * openPartitionValueRat a c q) := by
  have hq0 : 0 < q := lt_of_lt_of_le zero_lt_one hq
  constructor
  · rw [openPartitionValueRat_mul_eq_double_sum a b a c q,
      openPartitionValueRat_glueSecond_eq a b c hb hc q]
    refine sum_le_sum fun σ _ => sum_le_sum fun τ _ => ?_
    calc
      q ^ (openBrokenBondCount a b σ + openBrokenBondCount a c τ)
          = q ^ (openBrokenBondCount a b σ + openBrokenBondCount a c τ) * 1 :=
        (mul_one _).symm
      _ ≤ q ^ (openBrokenBondCount a b σ + openBrokenBondCount a c τ) *
            q ^ openSeamBrokenCountSecond a b c hb hc σ τ :=
        mul_le_mul_of_nonneg_left (one_le_pow_by_induction_rat hq _)
          (pow_pos_by_induction_rat hq0 _).le
  · rw [openPartitionValueRat_mul_eq_double_sum a b a c q,
      openPartitionValueRat_glueSecond_eq a b c hb hc q, mul_sum]
    refine sum_le_sum fun σ _ => ?_
    rw [mul_sum]
    refine sum_le_sum fun τ _ => ?_
    calc
      q ^ (openBrokenBondCount a b σ + openBrokenBondCount a c τ) *
            q ^ openSeamBrokenCountSecond a b c hb hc σ τ
          ≤ q ^ (openBrokenBondCount a b σ + openBrokenBondCount a c τ) * q ^ a :=
        mul_le_mul_of_nonneg_left
          (pow_le_pow_of_one_le_of_exp_le_by_induction_rat hq
            (openSeamBrokenCountSecond_le a b c hb hc σ τ))
          (pow_pos_by_induction_rat hq0 _).le
      _ = q ^ a * q ^ (openBrokenBondCount a b σ + openBrokenBondCount a c τ) :=
        mul_comm _ _

end Ising2DLambda.ThermodynamicLimit
