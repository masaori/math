/- 整数行列式と、転倒数の符号を使う行指定の置換展開。

符号・転倒数は本文の定義 `def_permutation_sign` をそのまま書いた具体版の定義を使う。
mathlib の置換符号との一致は、導出だけが使うので `DeterminantMathlibSignFromNecSuf` に置く。 -/
import Ising2DLambda.IntegerMatrix.Basic
import Ising2DLambda.AlgebraicEigenvalue.PermutationSignFiniteOrderedSet
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Fintype.Sort
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise

namespace Ising2DLambda.IntegerMatrix

open scoped BigOperators
open Ising2DLambda.AlgebraicEigenvalue.IndependentFiniteOrderedSign
open Finset

/-- 本文の定義どおり、転倒数の符号による行指定の有限和。 -/
noncomputable def determinant {ι : Type*} [Fintype ι] [LinearOrder ι]
    (A : Square ι) : ℤ :=
  ∑ σ : Equiv.Perm ι, finiteOrderedSign σ * ∏ i, A i (σ i)

/-- 本文の定義の展開。 -/
theorem determinant_eq_independentSignedPermutationSum {ι : Type*} [Fintype ι] [LinearOrder ι]
    (A : Square ι) :
    determinant A = ∑ σ : Equiv.Perm ι,
      finiteOrderedSign σ * ∏ i, A i (σ i) := rfl

end Ising2DLambda.IntegerMatrix
