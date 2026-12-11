/-
具体版が必要十分版の特殊化として得られることの導出。
内側の環を部分体の台 `R`、外側の整域を `Qbar`、`ι` を台の包含とし、零の一意表示は第 4 条件を `0` へ当てて得る。
住処: ここに ℝ / ℂ は現れない。
-/
import Ising2DLambda.FisherZero.RealClosedSumOfTwoSquaresZero
import Ising2DLambda.NecSuf.FisherZero.RealClosedSumOfTwoSquaresZero

namespace Ising2DLambda.FisherZero

open Ising2DLambda.AlgebraicEigenvalue

theorem realClosed_sq_add_sq_eq_zero_from_necSuf (data : RealClosedSubfieldData)
    (x y : data.carrier)
    (h : (x : Qbar) * (x : Qbar) + (y : Qbar) * (y : Qbar) = 0) :
    x = 0 ∧ y = 0 :=
  Ising2DLambda.NecSuf.FisherZero.sq_add_sq_eq_zero_necSuf
    data.carrier.subtype data.omega data.omega_sq
    (data.unique_decomposition 0) x y h

end Ising2DLambda.FisherZero
