/-
端末行列と Kac--Ward 行列の行列式の一致の具体版。
整数から定数多項式への写像について、行指定の置換展開・有限積・積・有限和の
順に計算する準備の八つの等号と、乗法性を使う本体の五つの等号を本文に対応させる。
-/
import Ising2DLambda.KacWard.TerminalMatrix
import Ising2DLambda.KacWard.ReversalMatrixDeterminant
import Ising2DLambda.AlgebraicEigenvalue.QbarPolynomialDeterminantMultiplicativity

namespace Ising2DLambda.KacWard

open scoped BigOperators
open Ising2DLambda.AlgebraicEigenvalue Ising2DLambda.PartitionPolynomial
open Ising2DLambda.AlgebraicEigenvalue.IndependentFiniteOrderedSign

/-- 整数包含と定数多項式への埋め込みの合成。 -/
noncomputable def integerConstantPolynomialHom : ℤ →+* QbarPoly :=
  Polynomial.C.comp (Int.castRingHom Qbar)

/-- 本文の転倒数による符号を使った、行指定の多項式行列式の定義。 -/
theorem qbarPolynomialDeterminant_eq_signedPermutationSum
    {ι : Type} [Fintype ι] [LinearOrder ι] (A : QbarPolynomialMatrix ι) :
    Matrix.det A = ∑ σ : Equiv.Perm ι,
      integerConstantPolynomialHom (finiteOrderedSign σ) *
        ∏ i, A i (σ i) := by
  classical
  calc
    Matrix.det A = Matrix.det A.transpose := (Matrix.det_transpose A).symm
    _ = ∑ σ : Equiv.Perm ι, ((Equiv.Perm.sign σ : ℤ) : QbarPoly) *
        ∏ i, A.transpose (σ i) i := Matrix.det_apply' _
    _ = ∑ σ : Equiv.Perm ι,
        integerConstantPolynomialHom (finiteOrderedSign σ) *
          ∏ i, A i (σ i) := by
      simp only [IntegerMatrix.inversionSignIndependent_eq_mathlibSign, Matrix.transpose_apply,
        integerConstantPolynomialHom, RingHom.coe_comp, Function.comp_apply,
        Int.coe_castRingHom, map_intCast]

/-- 準備の八つの等号。整数行列式の値一は定数多項式へ送っても一になる。 -/
theorem polynomialReversalMatrix_determinant (L : ℕ) :
    Matrix.det (polynomialReversalMatrix L) = 1 := by
  classical
  calc
    Matrix.det (polynomialReversalMatrix L) =
        ∑ σ : Equiv.Perm (OrientedEdge L),
          integerConstantPolynomialHom (finiteOrderedSign σ) *
            ∏ e, polynomialReversalMatrix L e (σ e) :=
      qbarPolynomialDeterminant_eq_signedPermutationSum _
    _ = ∑ σ : Equiv.Perm (OrientedEdge L),
        integerConstantPolynomialHom (finiteOrderedSign σ) *
          ∏ e, integerConstantPolynomialHom (reversalMatrix L e (σ e)) := rfl
    _ = ∑ σ : Equiv.Perm (OrientedEdge L),
        integerConstantPolynomialHom (finiteOrderedSign σ) *
          integerConstantPolynomialHom (∏ e, reversalMatrix L e (σ e)) := by
      simp only [map_prod]
    _ = ∑ σ : Equiv.Perm (OrientedEdge L),
        integerConstantPolynomialHom
          (finiteOrderedSign σ * ∏ e, reversalMatrix L e (σ e)) := by
      simp only [map_mul]
    _ = integerConstantPolynomialHom
        (∑ σ : Equiv.Perm (OrientedEdge L),
          finiteOrderedSign σ * ∏ e, reversalMatrix L e (σ e)) := by
      rw [map_sum]
    _ = integerConstantPolynomialHom (IntegerMatrix.determinant (reversalMatrix L)) := by
      rw [IntegerMatrix.determinant_eq_independentSignedPermutationSum]
    _ = integerConstantPolynomialHom 1 := by rw [reversalMatrix_determinant]
    _ = 1 := map_one _

/-- 端末行列の定義、行列式の乗法性、準備の等式の順に進む本文の五つの等号。 -/
theorem terminalMatrix_determinant (L : ℕ) (z : Qbar) (s : SpinStructure) :
    Matrix.det (terminalMatrix L z s) =
      kacWardDeterminant (kacWardTransitionMatrix L z s) := by
  calc
    Matrix.det (terminalMatrix L z s) =
        Matrix.det (polynomialReversalMatrix L * spinKacWardPolynomialMatrix L z s) := rfl
    _ = Matrix.det (polynomialReversalMatrix L) *
        Matrix.det (spinKacWardPolynomialMatrix L z s) := by
      classical
      -- 本文の L ≥ 1 では非空側。公開定理が含む空添字も定義で処理する。
      cases isEmpty_or_nonempty (OrientedEdge L) with
      | inl h => simp only [Matrix.det_isEmpty, one_mul]
      | inr h => exact qbarPolynomial_det_mul _ _
    _ = 1 * Matrix.det (spinKacWardPolynomialMatrix L z s) := by
      rw [polynomialReversalMatrix_determinant]
    _ = Matrix.det (spinKacWardPolynomialMatrix L z s) := one_mul _
    _ = qbarPolynomialDeterminant (spinKacWardPolynomialMatrix L z s) :=
      (qbarPolynomialDeterminant_eq_mathlib _).symm
    _ = kacWardDeterminant (kacWardTransitionMatrix L z s) := by
      -- 定義「四つの Kac--Ward 行列式」: D は det_x K
      rw [kacWardDeterminant_eq_qbarPolynomialDeterminant]
      rfl

end Ising2DLambda.KacWard
