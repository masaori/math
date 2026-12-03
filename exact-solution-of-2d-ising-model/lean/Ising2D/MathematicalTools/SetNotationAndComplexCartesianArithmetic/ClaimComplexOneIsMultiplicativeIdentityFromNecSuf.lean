/-
# `1_ℂ` は ℂ の積の単位元（具体版を必要十分版から導く）

具体版 `ClaimComplexOneIsMultiplicativeIdentity.lean` の主張を、必要十分版 `Ising2D/NecSuf/CartesianPairMulOne.lean` の
係数 `R := ℝ` の特殊化として得る。人手のラベルは `complex_one_is_multiplicative_identity`。
仮定 `hzero` は具体版 `real_times_zero_is_zero`、`hsub` は具体版 `real_minus_zero_is_self`、`hone`・`hadd`・`hmul`・`hcomm` は
ℝ の `mul_one`・`zero_add`・`mul_comm`・`add_comm`（本文 `set_and_algebra_notation` の ℝ の演算律）で与える。
-/
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimComplexOneIsMultiplicativeIdentity
import Ising2D.NecSuf.CartesianPairMulOne

namespace Ising2D

/-- `complex_one_is_multiplicative_identity` を `NecSuf.cartesianPairMul_one`・`NecSuf.cartesianPairOne_mul`（係数 `ℝ`）の特殊化として得る。 -/
theorem complex_one_is_multiplicative_identity_of_necSuf (z : ℂ) : z * 1 = z ∧ 1 * z = z := by
  have hr := NecSuf.cartesianPairMul_one (R := ℝ) mul_one real_times_zero_is_zero real_minus_zero_is_self
    zero_add (z.re, z.im)
  have hl := NecSuf.cartesianPairOne_mul (R := ℝ) mul_one real_times_zero_is_zero real_minus_zero_is_self
    zero_add mul_comm add_comm (z.re, z.im)
  exact ⟨Complex.ext (congrArg Prod.fst hr) (congrArg Prod.snd hr),
    Complex.ext (congrArg Prod.fst hl) (congrArg Prod.snd hl)⟩

end Ising2D
