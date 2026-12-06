/-
章「Onsager 閉形式への接続」の一側閉包（`def_one_sided_periodic_lift_closure`）の、
四つの部分を並べる有限列の具体版。

本文の四部分はどれも `ℤ × ℤ` の点（または歩ベクトル）の有限列である。
ここでも値の型を `ℤ × ℤ` に固定する。必要十分版は import しない。
-/
import Mathlib.Tactic

namespace Ising2DLambda.KacWard

/-- 長さ `a`, `b`, `c`, `b` の四部分を、第四部分だけ逆向きにたどって連結する有限路。 -/
def oneSidedFourSegmentPath (first second third fourth : ℕ → ℤ × ℤ) (a b c j : ℕ) :
    ℤ × ℤ :=
  if j < a then first j
  else if j < a + b then second (j - a)
  else if j < a + b + c then third (j - a - b)
  else fourth (a + 2 * b + c - j)

end Ising2DLambda.KacWard
