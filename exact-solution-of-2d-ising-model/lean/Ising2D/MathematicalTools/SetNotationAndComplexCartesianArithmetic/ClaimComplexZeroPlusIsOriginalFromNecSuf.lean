/-
# 複素数に 0 を左から足しても変わらない（具体版を必要十分版から導く）

具体版 `ClaimComplexZeroPlusIsOriginal.lean` の主張を、必要十分版 `Ising2D/NecSuf/CartesianPairZeroAdd.lean` の
係数 `R := ℝ` の特殊化として得る。人手のラベルは `complex_zero_plus_is_original`。
仮定 `hadd` は ℝ の加法の単位元 `0 + x = x`（`zero_add`）で与える。
`ℂ` の元 `z` と組 `(z.re, z.im)` の間は、`ℂ` の和の実部・虚部が組の和の第 1・第 2 成分と定義として等しいことで渡る。
-/
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimComplexZeroPlusIsOriginal
import Ising2D.NecSuf.CartesianPairZeroAdd

namespace Ising2D

/-- `complex_zero_plus_is_original` を `NecSuf.cartesianPairZeroAdd`（係数 `ℝ`）の特殊化として得る。 -/
theorem complex_zero_plus_is_original_of_necSuf (z : ℂ) : 0 + z = z := by
  have h := NecSuf.cartesianPairZeroAdd (zero_add : ∀ x : ℝ, 0 + x = x) (z.re, z.im)
  exact Complex.ext (congrArg Prod.fst h) (congrArg Prod.snd h)

end Ising2D
