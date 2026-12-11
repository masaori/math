/-
具体版が必要十分版の特殊化であることの導出。係数の環を `ℤ`、値の環を `ℚ`、多重度を `Ω_L`、
総和を `2^{L^2}` とし、係数表示と多重度の総和の主張を渡す。住処: Qbar。
-/
import Ising2DLambda.FisherZero.Algebraicity
import Ising2DLambda.NecSuf.FisherZero.Algebraicity

namespace Ising2DLambda.FisherZero

open Ising2DLambda PartitionPolynomial AlgebraicEigenvalue

theorem fisherZero_algebraicity_from_necSuf
    (L : ℕ) [NeZero L] (xi : Qbar) (hxi : xi ∈ FisherZeroSet L) :
    partitionPolynomial L ≠ 0 ∧ qbarPolynomialEval xi (partitionPolynomial L) = 0 :=
  Ising2DLambda.NecSuf.FisherZero.nonzero_root_of_coefficient_sum_necSuf
    (Int.castRingHom ℚ) (PartitionPolynomial.multiplicity L) (Finset.range (2 * L ^ 2 + 1)) (2 ^ L ^ 2)
    (partitionPolynomial L) (partitionPolynomial_eq_sum_multiplicity L)
    (multiplicity_sum_eq_two_pow L) (by norm_cast; positivity)
    qbarPolynomialEval xi ((mem_fisherZero).1 hxi)

end Ising2DLambda.FisherZero
