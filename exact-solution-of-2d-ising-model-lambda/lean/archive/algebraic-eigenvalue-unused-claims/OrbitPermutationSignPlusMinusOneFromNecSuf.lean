/- 退避: 「軌道の上の全単射の符号は +1 か -1 である」を必要十分版から導いたもの（元は Ising2DLambda/AlgebraicEigenvalue/OrbitPermutationSignValuesFromNecSuf.lean）。ビルドの対象ではない。 -/
import Ising2DLambda.AlgebraicEigenvalue.OrbitPermutationSignValuesFromNecSuf

namespace Ising2DLambda.AlgebraicEigenvalue

open Finset TransferMatrix

variable {L : ℕ} [NeZero L]

/-- 第一の主張を、必要十分版から導いたもの。 -/
theorem orbitPermSign_eq_one_or_neg_one_from_necSuf (O : Finset (RowConfig L))
    (g : RowConfig L → RowConfig L) :
    orbitPermSign L O g = 1 ∨ orbitPermSign L O g = -1 := by
  rw [orbitPermSign_eq_necSuf]
  exact NecSuf.AlgebraicEigenvalue.signOn_eq_or (rowConfigLess L) _ g

end Ising2DLambda.AlgebraicEigenvalue
