/-
「個数は重複度付きの個数を超えない」と主定理「重複度付きの個数は 2L^2 を超えない」の具体版が、
必要十分版の特殊化として得られることの導出（`α := Qbar`、`s := F_L ∩ D(c,r)`、`f := ξ ↦ mult_ξ(Ẑ_L^F)`）。
具体側の仕事は、「各項が 1 以上」と、重複度の和の上界の主張・持ち上げが零でなく係数が 2L^2 より上で零であることを供給することだけである。
住処: ここに ℝ / ℂ は現れない。
-/
import Ising2DLambda.ThermodynamicLimit.FisherZeroMultCountSqueeze
import Ising2DLambda.NecSuf.ThermodynamicLimit.FisherZeroMultCountSqueeze

namespace Ising2DLambda.ThermodynamicLimit

open Ising2DLambda.AlgebraicEigenvalue
open Ising2DLambda.FisherZero
open Ising2DLambda.PartitionPolynomial

variable (L : ℕ) [NeZero L]

theorem fisherZeroCount_le_fisherZeroMultCount_from_necSuf
    (data : RealClosedSubfieldData) (c : ℚ × ℚ) (r : {r : ℚ // 0 < r}) :
    fisherZeroCountInRationalDisc L data c r ≤ fisherZeroMultCountInRationalDisc L data c r := by
  rw [← fisherZeroMultCount_index_card L data c r, fisherZeroMultCountInRationalDisc]
  exact Ising2DLambda.NecSuf.ThermodynamicLimit.card_le_sum_of_one_le_necSuf
    (fisherZeroMultCountIndex L data c r)
    (fun ξ => qbarRootMultiplicity ξ (integerPolynomialQbarLift (partitionPolynomial L))
      (integerPolynomialQbarLift_partitionPolynomial_ne_zero L))
    (one_le_fisherZeroMultiplicity L data c r)

/-- 主定理「重複度付きの個数は 2L^2 を超えない（零点密度の挟み込み）」の具体版が、
必要十分版 `card_le_multiplicity_sum_le_bound_necSuf` の特殊化として得られることの導出
（`P := QbarPoly`、`zero := 0`、`Bound n f := ∀ i, n < i → ac_i(f) = 0`、`p := Lift^F(Z_L)`、
`s := F_L ∩ D(c,r)`、`n := 2L^2`）。 -/
theorem fisherZeroMultCount_le_edge_bound_from_necSuf
    (data : RealClosedSubfieldData) (c : ℚ × ℚ) (r : {r : ℚ // 0 < r}) :
    fisherZeroCountInRationalDisc L data c r ≤ fisherZeroMultCountInRationalDisc L data c r ∧
      fisherZeroMultCountInRationalDisc L data c r ≤ 2 * L ^ 2 := by
  have h := Ising2DLambda.NecSuf.ThermodynamicLimit.card_le_multiplicity_sum_le_bound_necSuf
    (0 : QbarPoly) (fun n f => ∀ i : ℕ, n < i → f.coeff i = 0)
    (fun f hf ξ => qbarRootMultiplicity ξ f hf)
    (fun f hf s n hcoeff => qbarFiniteRootMultiplicitySumLeCoeffBound f s n hf hcoeff)
    (integerPolynomialQbarLift (partitionPolynomial L))
    (integerPolynomialQbarLift_partitionPolynomial_ne_zero L) (2 * L ^ 2)
    (integerPolynomialQbarLift_partitionPolynomial_coeff_eq_zero_of_lt L)
    (fisherZeroMultCountIndex L data c r) (one_le_fisherZeroMultiplicity L data c r)
  rw [fisherZeroMultCount_index_card L data c r] at h
  exact h

end Ising2DLambda.ThermodynamicLimit
