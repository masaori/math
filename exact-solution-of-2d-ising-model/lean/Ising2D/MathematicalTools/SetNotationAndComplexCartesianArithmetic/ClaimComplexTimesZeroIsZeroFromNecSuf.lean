/-
# 複素数に 0 を右から掛けると 0 になる（具体版を必要十分版から導く）

具体版 `ClaimComplexTimesZeroIsZero.lean` の主張を、必要十分版 `Ising2D/NecSuf/CartesianPairMulZero.lean` の
係数 `R := ℝ` の特殊化として得る。人手のラベルは `complex_times_zero_is_zero`。
仮定 `hmul` は具体版 `real_times_zero_is_zero`、`hsub` は具体版 `real_minus_zero_is_self`（`a → 0`）、`hadd` は `add_zero` で与える。
`ℂ` の元 `z` と組 `(z.re, z.im)` の間は、`ℂ` の積の実部・虚部が組の積の第 1・第 2 成分と定義として等しいことで渡る。
-/
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimComplexTimesZeroIsZero
import Ising2D.NecSuf.CartesianPairMulZero

namespace Ising2D

/-- `complex_times_zero_is_zero` を `NecSuf.cartesianPairMul_zero`（係数 `ℝ`）の特殊化として得る。 -/
theorem complex_times_zero_is_zero_of_necSuf (z : ℂ) : z * 0 = 0 := by
  have h := NecSuf.cartesianPairMul_zero real_times_zero_is_zero (real_minus_zero_is_self 0)
    (add_zero (0 : ℝ)) (z.re, z.im)
  exact Complex.ext (congrArg Prod.fst h) (congrArg Prod.snd h)

end Ising2D
