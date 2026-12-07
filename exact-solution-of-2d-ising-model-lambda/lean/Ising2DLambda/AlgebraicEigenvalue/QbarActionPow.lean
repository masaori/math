/-
章「固有値の代数性」の定義「代数的数を成分とする行列の冪」の具体版。
冪は単位行列から始め、左から行列を掛ける再帰として定義する。
成分は代数的数、添字は行配位であり、実数体と複素数体は使わない。
-/
import Ising2DLambda.AlgebraicEigenvalue.QbarIdentityAction

namespace Ising2DLambda.AlgebraicEigenvalue

open Ising2DLambda.TransferMatrix

variable (L : ℕ) [NeZero L]

/-- 代数的数を成分とする行列の冪（`def_qbar_matrix_power`）。
`A^0 = I^Qbar_L`、`A^{k+1} = A A^k`（左から掛ける）。 -/
noncomputable def qbarMatrixPow (A : QbarRowMatrix L) : ℕ → QbarRowMatrix L
  | 0 => qbarIdentityMatrix L
  | k + 1 => qbarRowMatrixProduct L A (qbarMatrixPow A k)

end Ising2DLambda.AlgebraicEigenvalue
