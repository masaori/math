/-
具体版が必要十分版の特殊化として得られることの明示（`lean/README.md` の要件 4）。

具体版の特性行列は、必要十分版の `charMatrix` に `B := fun τ τ' => -A τ τ'` を代入したものである。
符号の反転は特性行列の定義で ℤ[x] の中に閉じ込めてあり、ℤ[x][t] の引き算は使わない。

住処: ℤ[x] と ℕ のみ。ℝ / ℂ は現れない。
-/
import Ising2DLambda.AlgebraicEigenvalue.CharacteristicPolynomial
import Ising2DLambda.NecSuf.AlgebraicEigenvalue.CharacteristicPolynomial

namespace Ising2DLambda.AlgebraicEigenvalue

open Finset TransferMatrix

variable {L : ℕ} [NeZero L]

/-- 具体版の特性行列は、必要十分版の `charMatrix` に `B := fun τ τ' => -A τ τ'` を
代入したものである。 -/
theorem charMatrix_eq_necSuf (A : RowMatrix L) (τ τ' : RowConfig L) :
    charMatrix L A τ τ' = NecSuf.AlgebraicEigenvalue.charMatrix (fun a b => -A a b) τ τ' := by
  unfold charMatrix NecSuf.AlgebraicEigenvalue.charMatrix constSecond
  split <;> rfl


end Ising2DLambda.AlgebraicEigenvalue
