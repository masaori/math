/-
「双対変換」の定義の具体版。住処は Qbar であり、R / C は現れない。
-/
import Ising2DLambda.AlgebraicEigenvalue.QbarNoZeroDivisors

namespace Ising2DLambda.FisherZero

open Ising2DLambda.AlgebraicEigenvalue

/-- `def_kw_dual_transform` の具体版。 -/
noncomputable def kwDualTransform (xi : Qbar) : Qbar :=
  (1 - xi) * (1 + xi)⁻¹

end Ising2DLambda.FisherZero
