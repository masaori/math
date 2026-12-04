/-
向き付き辺の反転置換行列（本文 `def_reversal_matrix`）。成分の住処は ℤ。
-/
import Ising2DLambda.IntegerMatrix.Basic
import Ising2DLambda.KacWard.Basic

namespace Ising2DLambda.KacWard

open scoped BigOperators

def reversalMatrix (L : ℕ) : IntegerMatrix.Square (OrientedEdge L) :=
  fun e f => if f = reversal e then 1 else 0

end Ising2DLambda.KacWard
