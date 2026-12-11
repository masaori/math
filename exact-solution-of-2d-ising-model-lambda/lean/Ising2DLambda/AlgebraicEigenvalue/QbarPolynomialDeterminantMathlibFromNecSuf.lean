/- 本文の行列式 `qbarPolynomialDeterminant` と mathlib の `Matrix.det` の一致。
必要十分版は `Matrix.det` で述べるので、導出が本文の行列式へ移すときにだけ使う。具体版の証明はこれを使わない。 -/
import Ising2DLambda.AlgebraicEigenvalue.QbarPolynomialDeterminantFunctionExpansion
import Ising2DLambda.IntegerMatrix.DeterminantMathlibSignFromNecSuf

namespace Ising2DLambda.AlgebraicEigenvalue

open Finset

/-- mathlib の行列式との一致（本文の行列式の定義と mathlib の `Matrix.det` を結ぶ唯一の補題）。
mathlib の列指定展開を転置で行指定へ直し、符号は転倒数の符号と mathlib の符号の一致で結ぶ。
必要十分版が `Matrix.det` で述べるので、導出だけが使う。 -/
theorem qbarPolynomialDeterminant_eq_mathlib {J : Type*} [Fintype J] [LinearOrder J]
    (A : Matrix J J (Polynomial Qbar)) :
    qbarPolynomialDeterminant A = Matrix.det A := by
  classical
  calc
    qbarPolynomialDeterminant A = ∑ σ : Equiv.Perm J,
        Polynomial.C ((qbarPermutationSign σ : ℤ) : Qbar) *
          ∏ i : J, A i (σ i) := rfl
    _ = ∑ σ : Equiv.Perm J, ((Equiv.Perm.sign σ : ℤ) : Polynomial Qbar) *
        ∏ i : J, A.transpose (σ i) i := by
      simp only [qbarPermutationSign, IntegerMatrix.inversionSignIndependent_eq_mathlibSign,
        Matrix.transpose_apply, map_intCast]
    _ = Matrix.det A.transpose := (Matrix.det_apply' _).symm
    _ = Matrix.det A := Matrix.det_transpose A

end Ising2DLambda.AlgebraicEigenvalue
