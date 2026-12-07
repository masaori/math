/-
定義「代数的数の全体」（`def_algebraic_numbers`）の第三条件「`Qbar` の各元は、それを根に持つ
有理係数の零でない多項式を持つ」の具体版。

多項式の値は、有理数の包含 `algebraMap ℚ Qbar`（環準同型）による代入 `Polynomial.eval₂` で書く。
`Qbar` は ℚ の代数閉包の構成（mathlib）を 1 つ固定したものなので、第三条件はその構成から取り出すほかない。
本文はこの定義で代数閉包の存在と一意性を定義せずに用いると書き、`lean/declared-general-theory.txt` は
この宣言一つだけに、その取り出しが通る代数の準同型（多項式の値 `Polynomial.aeval`）を許す。

住処: Qbar。ℝ / ℂ は現れない。
-/
import Ising2DLambda.AlgebraicEigenvalue.RootOfUnity

namespace Ising2DLambda.AlgebraicEigenvalue

/-- `def_algebraic_numbers` の第三条件の具体版。任意の `z ∈ Qbar` に対し、零でない `p ∈ ℚ[X]` で
`p` に `z` を代入した値が零であるものが存在する。 -/
theorem qbar_rationalPolynomialRoot_exists (z : Qbar) :
    ∃ p : Polynomial ℚ, p ≠ 0 ∧ p.eval₂ (algebraMap ℚ Qbar) z = 0 := by
  obtain ⟨p, hp, hz⟩ := Algebra.IsAlgebraic.isAlgebraic (R := ℚ) z
  exact ⟨p, hp, by rw [← Polynomial.aeval_def]; exact hz⟩

end Ising2DLambda.AlgebraicEigenvalue
