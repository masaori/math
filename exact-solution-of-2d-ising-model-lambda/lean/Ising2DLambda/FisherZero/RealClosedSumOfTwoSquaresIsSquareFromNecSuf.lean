/-
具体版が必要十分版の特殊化として得られることの導出。
内側の環を部分体の台 `R`、外側の環を `Qbar`、`ι` を台の包含とし、一意表示は第 4 条件、
平方根の存在は `Qbar` の代数閉性から得る。
住処: ここに ℝ / ℂ は現れない。
-/
import Ising2DLambda.FisherZero.RealClosedSumOfTwoSquaresIsSquare
import Ising2DLambda.NecSuf.FisherZero.RealClosedSumOfTwoSquaresIsSquare

namespace Ising2DLambda.FisherZero

open Ising2DLambda.AlgebraicEigenvalue

theorem realClosed_sum_of_two_squares_is_square_from_necSuf (data : RealClosedSubfieldData)
    (x y : data.carrier) :
    ∃ c : data.carrier, x * x + y * y = c * c := by
  refine Ising2DLambda.NecSuf.FisherZero.sum_of_two_squares_is_square_necSuf
    data.carrier.subtype data.omega data.omega_sq data.unique_decomposition ?_ x y
  intro a b
  obtain ⟨u, hu⟩ :=
    IsAlgClosed.exists_pow_nat_eq ((a : Qbar) + (b : Qbar) * data.omega) (n := 2) two_pos
  exact ⟨u, by rw [Subfield.coe_subtype, ← hu]; ring⟩

end Ising2DLambda.FisherZero
