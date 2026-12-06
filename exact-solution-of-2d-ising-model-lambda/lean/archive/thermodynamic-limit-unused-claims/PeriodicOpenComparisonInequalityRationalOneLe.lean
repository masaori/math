import Ising2DLambda.ThermodynamicLimit.PeriodicOpenComparisonInequalityRational

namespace Ising2DLambda.ThermodynamicLimit

open Finset PartitionPolynomial

variable (L : ℕ) [NeZero L]

/-- `claim_periodic_open_boundary_comparison_rational` の `1 ≤ q` の場合:
`Z^op_{L,L}(q) ≤ Z_L(q) ≤ q^{2L} Z^op_{L,L}(q)`。 -/
theorem partitionValueRat_periodicOpen_bounds_of_one_le
    {q : ℚ} (hq : 1 ≤ q) :
    openPartitionValueRat L L q ≤ Polynomial.aeval q (partitionPolynomial L) ∧
      Polynomial.aeval q (partitionPolynomial L) ≤
        q ^ (2 * L) * openPartitionValueRat L L q := by
  have hq0 : 0 < q := lt_of_lt_of_le zero_lt_one hq
  constructor
  · rw [openPartitionValueRat_eq_sum, partitionValueRat_eq_open_double_product L q]
    refine sum_le_sum fun τ _ => ?_
    calc
      q ^ openBrokenBondCount L L τ
          = q ^ openBrokenBondCount L L τ * 1 := (mul_one _).symm
      _ ≤ q ^ openBrokenBondCount L L τ * q ^ periodicBoundaryBrokenCount L τ :=
        mul_le_mul_of_nonneg_left (one_le_pow_by_induction_rat hq _)
          (pow_pos_by_induction_rat hq0 _).le
  · rw [openPartitionValueRat_eq_sum, partitionValueRat_eq_open_double_product L q, mul_sum]
    refine sum_le_sum fun τ _ => ?_
    calc
      q ^ openBrokenBondCount L L τ * q ^ periodicBoundaryBrokenCount L τ
          ≤ q ^ openBrokenBondCount L L τ * q ^ (2 * L) :=
        mul_le_mul_of_nonneg_left
          (pow_le_pow_of_one_le_of_exp_le_by_induction_rat hq
            (periodicBoundaryBrokenCount_le L τ))
          (pow_pos_by_induction_rat hq0 _).le
      _ = q ^ (2 * L) * q ^ openBrokenBondCount L L τ := mul_comm _ _

end Ising2DLambda.ThermodynamicLimit
