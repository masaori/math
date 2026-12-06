/-
周期延長した持ち上げの整数横断平行移動と、その座標の等式の必要十分版。

格子から切り離すと、必要なのは加法群の点族、整数平行移動の方向、整数値加法準同型だけである。
-/
import Mathlib.Tactic

namespace Ising2DLambda.NecSuf.KacWard

/-- 点族を一つの方向へ整数回だけ平行移動する。 -/
def translatedFamily {I G : Type*} [AddCommGroup G]
    (base : I → G) (shift : G) (u : ℤ) (i : I) : G :=
  base i + u • shift

/-- 平行移動後の座標は、元の座標と移動回数倍の座標増分との和である。 -/
theorem translatedFamily_coordinate_necSuf
    {I G : Type*} [AddCommGroup G]
    (base : I → G) (shift : G) (coordinate : G →+ ℤ) (u : ℤ) (i : I) :
    coordinate (translatedFamily base shift u i) =
      coordinate (base i) + u * coordinate shift := by
  simp [translatedFamily]

end Ising2DLambda.NecSuf.KacWard
