import Ising2DLambda.ThermodynamicLimit.PeriodicOpenComparisonInequalityRational
import Ising2DLambda.NecSuf.ThermodynamicLimit.PeriodicOpenComparisonInequality

namespace Ising2DLambda.ThermodynamicLimit

open Finset PartitionPolynomial

/-- `1 ≤ q` の場合の導出。 -/
theorem partitionValueRat_periodicOpen_bounds_of_one_le_from_necSuf
    (L : ℕ) [NeZero L] {q : ℚ} (hq : 1 ≤ q) :
    openPartitionValueRat L L q ≤ Polynomial.aeval q (partitionPolynomial L) ∧
      Polynomial.aeval q (partitionPolynomial L) ≤
        q ^ (2 * L) * openPartitionValueRat L L q := by
  have hq0 : (0 : ℚ) ≤ q := le_trans zero_le_one hq
  have h := NecSuf.ThermodynamicLimit.sum_pow_reindex_bounds_necSuf
    (periodicOpenConfigEquiv L) q
    (openBrokenBondCount L L) (brokenBondCount L) (periodicBoundaryBrokenCount L)
    (fun τ => brokenBondCount_openConfigToPeriodic L τ)
    1 (q ^ (2 * L)) hq0
    (fun τ => one_le_pow_by_induction_rat hq _)
    (fun τ => pow_le_pow_of_one_le_of_exp_le_by_induction_rat hq
      (periodicBoundaryBrokenCount_le L τ))
  rw [one_mul] at h
  rw [FreeEntropy.eval_partitionPolynomial, openPartitionValueRat_eq_sum]
  exact h

end Ising2DLambda.ThermodynamicLimit
