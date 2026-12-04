/-
対合の行列（反転置換行列の必要十分版）。成分には零と一だけを使う。
-/
import Mathlib.Data.Matrix.Mul

namespace Ising2DLambda.NecSuf.KacWard

def involutionMatrix {α R : Type*} [DecidableEq α] [Zero R] [One R]
    (reverse : α → α) : Matrix α α R :=
  fun e f => if f = reverse e then 1 else 0

end Ising2DLambda.NecSuf.KacWard
