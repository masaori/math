/-
周期延長した持ち上げの整数横断平行移動の定義（必要十分版の側）。

格子から切り離すと、必要なのは加法群の点族、整数平行移動の方向、整数値加法準同型だけである。
-/
import Mathlib.Tactic

namespace Ising2DLambda.NecSuf.KacWard

/-- 点族を一つの方向へ整数回だけ平行移動する。 -/
def translatedFamily {I G : Type*} [AddCommGroup G]
    (base : I → G) (shift : G) (u : ℤ) (i : I) : G :=
  base i + u • shift

end Ising2DLambda.NecSuf.KacWard
