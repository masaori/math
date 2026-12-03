/-
# ℂ の積の結合律（具体版を必要十分版から導く）

具体版 `ClaimComplexMultiplicationIsAssociative.lean` の主張を、必要十分版 `Ising2D/NecSuf/CartesianPairMulAssoc.lean` の
係数 `R := ℝ` の特殊化として得る。人手のラベルは `complex_multiplication_is_associative`。
仮定 `hsubDef` は具体版 `real_sub_eq_add_neg`、`hnegMul`・`hmulNeg`・`hnegAdd` は具体版 `real_negation_times_is_negation_of_product`・
`real_times_negation_is_negation_of_product`・`real_negation_of_sum_is_sum_of_negations`、残りは ℝ の `add_mul`・`mul_add`・`mul_assoc`・
`add_assoc`・`add_comm`（本文 `set_and_algebra_notation` の ℝ の演算律）で与える。
-/
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimComplexMultiplicationIsAssociative
import Ising2D.NecSuf.CartesianPairMulAssoc

namespace Ising2D

/-- `complex_multiplication_is_associative` を `NecSuf.cartesianPairMul_assoc`（係数 `ℝ`）の特殊化として得る。 -/
theorem complex_multiplication_is_associative_of_necSuf (z w u : ℂ) : (z * w) * u = z * (w * u) := by
  have h := NecSuf.cartesianPairMul_assoc (R := ℝ) real_sub_eq_add_neg add_mul mul_add mul_assoc add_assoc add_comm
    real_negation_times_is_negation_of_product real_times_negation_is_negation_of_product
    real_negation_of_sum_is_sum_of_negations (z.re, z.im) (w.re, w.im) (u.re, u.im)
  exact Complex.ext (congrArg Prod.fst h) (congrArg Prod.snd h)

end Ising2D
