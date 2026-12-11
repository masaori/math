/- 必要十分版に K = ℚ、A = Qbar と、具体版の有理数の列挙（整数対による）と代数的数の全体の第三条件を
代入した導出版。 -/
import Ising2DLambda.AlgebraicEigenvalue.AlgebraicNumbersEnumeration
import Ising2DLambda.NecSuf.AlgebraicEigenvalue.AlgebraicNumbersEnumeration

namespace Ising2DLambda.AlgebraicEigenvalue

theorem algebraicNumbersEnumeration_from_necSuf :
    ∃ ξ : ℕ → Qbar, Function.Surjective ξ :=
  NecSuf.AlgebraicEigenvalue.algebraicExtensionEnumeration (K := ℚ) (A := Qbar)
    rationalEnumeration_surjective
    (fun z => by
      obtain ⟨p, hp, hz⟩ := qbar_rationalPolynomialRoot_exists z
      exact ⟨p, hp, by rw [Polynomial.aeval_def]; exact hz⟩)

end Ising2DLambda.AlgebraicEigenvalue
