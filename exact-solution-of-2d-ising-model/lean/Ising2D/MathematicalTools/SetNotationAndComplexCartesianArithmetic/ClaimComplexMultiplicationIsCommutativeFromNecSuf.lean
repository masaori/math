/-
# ℂ の積の可換律（具体版を必要十分版から導く）

具体版 `ClaimComplexMultiplicationIsCommutative.lean` の主張を、必要十分版 `Ising2D/NecSuf/CartesianPairMulComm.lean` の
係数 `R := ℝ` の特殊化として得る。人手のラベルは `complex_multiplication_is_commutative`。
仮定 `hmul`・`hadd` は ℝ の `mul_comm`・`add_comm`（本文 `set_and_algebra_notation` の ℝ の演算律）で与える。
`ℂ` の元 `z` と組 `(z.re, z.im)` の間は、`ℂ` の積の実部・虚部が組の積の第 1・第 2 成分と定義として等しいことで渡る。
-/
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimComplexMultiplicationIsCommutative
import Ising2D.NecSuf.CartesianPairMulComm

namespace Ising2D

/-- `complex_multiplication_is_commutative` を `NecSuf.cartesianPairMul_comm`（係数 `ℝ`）の特殊化として得る。 -/
theorem complex_multiplication_is_commutative_of_necSuf (z w : ℂ) : w * z = z * w := by
  have h := NecSuf.cartesianPairMul_comm (R := ℝ) mul_comm add_comm (z.re, z.im) (w.re, w.im)
  exact Complex.ext (congrArg Prod.fst h) (congrArg Prod.snd h)

end Ising2D
