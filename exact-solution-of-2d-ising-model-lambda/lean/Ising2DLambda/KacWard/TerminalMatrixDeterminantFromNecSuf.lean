/- 必要十分版へ実際の整数反転行列、整数包含と定数埋め込み、その行列式一を渡す。 -/
import Ising2DLambda.AlgebraicEigenvalue.QbarPolynomialDeterminantMathlibFromNecSuf
import Ising2DLambda.KacWard.TerminalMatrixDeterminant
import Ising2DLambda.NecSuf.KacWard.TerminalMatrixDeterminant

namespace Ising2DLambda.KacWard

open scoped BigOperators in
/-- 本文の整数行列式（転倒数の符号による行指定の有限和）を mathlib の行列式へ結ぶ橋渡し。
mathlib の列指定展開を転置で行指定へ直し、転倒数の符号へ結ぶ。必要十分版が mathlib の行列式で述べられているので、
この導出のファイルだけが使う。 -/
theorem integerDeterminant_eq_mathlib {ι : Type*} [Fintype ι] [LinearOrder ι]
    (A : IntegerMatrix.Square ι) : IntegerMatrix.determinant A = Matrix.det A := by
  classical
  calc
    IntegerMatrix.determinant A = ∑ σ : Equiv.Perm ι,
        AlgebraicEigenvalue.IndependentFiniteOrderedSign.finiteOrderedSign σ * ∏ i, A i (σ i) := rfl
    _ = ∑ σ : Equiv.Perm ι, (Equiv.Perm.sign σ : ℤ) * ∏ i, A i (σ i) := by
      simp only [IntegerMatrix.inversionSignIndependent_eq_mathlibSign]
    _ = ∑ σ : Equiv.Perm ι, (Equiv.Perm.sign σ : ℤ) * ∏ i, A.transpose (σ i) i := by
      simp only [Matrix.transpose_apply]
    _ = Matrix.det A.transpose := (Matrix.det_apply' _).symm
    _ = Matrix.det A := Matrix.det_transpose A

open Ising2DLambda.AlgebraicEigenvalue Ising2DLambda.PartitionPolynomial

/-- 有向辺の反転行列を、実際の整数から定数多項式への写像で移した特殊化。 -/
theorem polynomialReversalMatrix_determinant_from_necSuf (L : ℕ) :
    qbarPolynomialDeterminant (polynomialReversalMatrix L) = 1 := by
  rw [qbarPolynomialDeterminant_eq_mathlib]
  exact NecSuf.KacWard.mappedMatrix_determinant_one_necSuf
    integerConstantPolynomialHom (reversalMatrix L)
    (by simpa only [integerDeterminant_eq_mathlib] using reversalMatrix_determinant L)

/-- 任意の行列に関する必要十分版に、本文の Kac--Ward 行列を代入する。主張の範囲は具体版と同じ L ≥ 1 に置く
（必要十分版は空の添字でも成り立つので、この仮定を使わない）。 -/
theorem terminalMatrix_determinant_from_necSuf (L : ℕ) [NeZero L] (z : Qbar) (s : SpinStructure) :
    qbarPolynomialDeterminant (terminalMatrix L z s) =
      kacWardDeterminant (kacWardTransitionMatrix L z s) := by
  rw [qbarPolynomialDeterminant_eq_mathlib]
  calc
    Matrix.det (terminalMatrix L z s) =
        Matrix.det (spinKacWardPolynomialMatrix L z s) :=
      NecSuf.KacWard.mappedMatrix_mul_determinant_necSuf
        integerConstantPolynomialHom (reversalMatrix L) (spinKacWardPolynomialMatrix L z s)
        (by simpa only [integerDeterminant_eq_mathlib] using reversalMatrix_determinant L)
    _ = kacWardDeterminant (kacWardTransitionMatrix L z s) := by
      rw [kacWardDeterminant_eq_qbarPolynomialDeterminant, qbarPolynomialDeterminant_eq_mathlib]
      rfl

end Ising2DLambda.KacWard
