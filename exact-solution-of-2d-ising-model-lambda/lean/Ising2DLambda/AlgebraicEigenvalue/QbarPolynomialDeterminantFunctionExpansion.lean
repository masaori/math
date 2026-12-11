/-
多項式行列積の行列式を添字写像ごとの和へ開く具体版。
本文の十等号を Polynomial Qbar 上で独立に辿る。行列式は本文の定義（転倒数の符号による
行指定の置換和）であり、mathlib の行列式と符号は一致の補題一本だけが使う。
-/
import Ising2DLambda.IntegerMatrix.Determinant
import Ising2DLambda.AlgebraicEigenvalue.QbarPolynomialProductSum

namespace Ising2DLambda.AlgebraicEigenvalue

open Finset

/-- 行指定の置換展開に使う、転倒対の個数から定めた具体的な符号。 -/
noncomputable def qbarPermutationSign {J : Type*} [Fintype J] [LinearOrder J]
    (σ : Equiv.Perm J) : ℤ :=
  IndependentFiniteOrderedSign.finiteOrderedSign σ

/-- 本文の定義どおり、転倒数の符号による行指定の有限和。 -/
noncomputable def qbarPolynomialDeterminant {J : Type*} [Fintype J] [LinearOrder J]
    (A : Matrix J J (Polynomial Qbar)) : Polynomial Qbar :=
  ∑ σ : Equiv.Perm J,
    Polynomial.C ((qbarPermutationSign σ : ℤ) : Qbar) * ∏ i : J, A i (σ i)

theorem qbarPolynomialDeterminant_eq_signedPermutationSum
    {J : Type*} [Fintype J] [LinearOrder J]
    (A : Matrix J J (Polynomial Qbar)) :
    qbarPolynomialDeterminant A = ∑ σ : Equiv.Perm J,
      Polynomial.C ((qbarPermutationSign σ : ℤ) : Qbar) *
        ∏ i : J, A i (σ i) := rfl

/-- mathlib の行列式との一致（本文の行列式の定義と mathlib の `Matrix.det` を結ぶ唯一の補題）。
mathlib の列指定展開を転置で行指定へ直し、符号は転倒数の符号と mathlib の符号の一致で結ぶ。
具体版の証明はこれを使わない。 -/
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

theorem qbarPolynomial_det_row_expansion {J : Type*} [Fintype J] [LinearOrder J]
    (A : Matrix J J (Polynomial Qbar)) :
    qbarPolynomialDeterminant A = ∑ σ : Equiv.Perm J,
      Polynomial.C ((qbarPermutationSign σ : ℤ) : Qbar) *
        ∏ i : J, A i (σ i) :=
  qbarPolynomialDeterminant_eq_signedPermutationSum A

/-- 本文の十等号。非空性は本文の対象に合わせた仮定で、有限和・有限積の展開は
空添字でも成り立つ。減法、除法、代数閉性、次数は使わない。 -/
theorem qbarPolynomial_det_mul_function_expansion
    {J : Type*} [Fintype J] [LinearOrder J] [Nonempty J]
    (A B : Matrix J J (Polynomial Qbar)) :
    qbarPolynomialDeterminant (A * B) = ∑ f : J → J, (∏ i : J, A i (f i)) *
      (∑ σ : Equiv.Perm J,
        Polynomial.C ((qbarPermutationSign σ : ℤ) : Qbar) *
          ∏ i : J, B (f i) (σ i)) := by
  classical
  let c : Equiv.Perm J → Polynomial Qbar := fun σ =>
    Polynomial.C ((qbarPermutationSign σ : ℤ) : Qbar)
  calc
    qbarPolynomialDeterminant (A * B) = ∑ σ : Equiv.Perm J, c σ * ∏ i : J, (A * B) i (σ i) :=
      qbarPolynomial_det_row_expansion (A * B)
    _ = ∑ σ : Equiv.Perm J, c σ * ∏ i : J, ∑ j : J, A i j * B j (σ i) := by
      simp only [Matrix.mul_apply]
    _ = ∑ σ : Equiv.Perm J, c σ * ∑ f : J → J, ∏ i : J, A i (f i) * B (f i) (σ i) := by
      refine Finset.sum_congr rfl ?_
      intro σ _
      exact congrArg (c σ * ·) (qbarPolynomial_prod_sum_eq_sum_prod_pi (fun i j => A i j * B j (σ i)))
    _ = ∑ σ : Equiv.Perm J, ∑ f : J → J, c σ * ∏ i : J, A i (f i) * B (f i) (σ i) := by
      refine Finset.sum_congr rfl ?_
      intro σ _
      exact Finset.mul_sum _ _ _
    _ = ∑ f : J → J, ∑ σ : Equiv.Perm J, c σ * ∏ i : J, A i (f i) * B (f i) (σ i) :=
      Finset.sum_comm
    _ = ∑ f : J → J, ∑ σ : Equiv.Perm J, c σ * ((∏ i : J, A i (f i)) * (∏ i : J, B (f i) (σ i))) := by
      refine Finset.sum_congr rfl ?_
      intro f _
      refine Finset.sum_congr rfl ?_
      intro σ _
      exact congrArg (c σ * ·) (Finset.prod_mul_distrib)
    _ = ∑ f : J → J, ∑ σ : Equiv.Perm J, (c σ * (∏ i : J, A i (f i))) * (∏ i : J, B (f i) (σ i)) := by
      refine Finset.sum_congr rfl ?_
      intro f _
      refine Finset.sum_congr rfl ?_
      intro σ _
      exact (mul_assoc _ _ _).symm
    _ = ∑ f : J → J, ∑ σ : Equiv.Perm J, ((∏ i : J, A i (f i)) * c σ) * (∏ i : J, B (f i) (σ i)) := by
      refine Finset.sum_congr rfl ?_
      intro f _
      refine Finset.sum_congr rfl ?_
      intro σ _
      exact congrArg (· * (∏ i : J, B (f i) (σ i))) (mul_comm (c σ) (∏ i : J, A i (f i)))
    _ = ∑ f : J → J, ∑ σ : Equiv.Perm J, (∏ i : J, A i (f i)) * (c σ * (∏ i : J, B (f i) (σ i))) := by
      refine Finset.sum_congr rfl ?_
      intro f _
      refine Finset.sum_congr rfl ?_
      intro σ _
      exact mul_assoc _ _ _
    _ = ∑ f : J → J, (∏ i : J, A i (f i)) * (∑ σ : Equiv.Perm J, c σ * (∏ i : J, B (f i) (σ i))) := by
      refine Finset.sum_congr rfl ?_
      intro f _
      exact (Finset.mul_sum _ _ _).symm

end Ising2DLambda.AlgebraicEigenvalue
