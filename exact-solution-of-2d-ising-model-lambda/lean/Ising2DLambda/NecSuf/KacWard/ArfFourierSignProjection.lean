/- 二元集合の上の二次偶奇・Arf 偶奇・符号の定義（必要十分版の側）。 -/
import Mathlib.Data.Int.Basic

namespace Ising2DLambda.NecSuf.KacWard

def quadraticParity (a b h v : Bool) : Bool :=
  Bool.xor (Bool.xor (h && v) ((!a) && h)) ((!b) && v)

def arfParity (a b : Bool) : Bool := (!a) && (!b)

def sign (b : Bool) : ℤ := if b then -1 else 1

end Ising2DLambda.NecSuf.KacWard
