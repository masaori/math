/-
章「トーラス上の Kac--Ward 行列式」の定義「四つの Kac--Ward 行列式」（`def_kac_ward_determinants`）の具体版。

本文                                          このファイル
Qbar[x] 成分の有限行列                         `QbarPolynomialMatrix`
K(x) = I - x C(M)（成分ごとの定義）            `kacWardPolynomialMatrix`
D(x) = det_x K(x)                            `kacWardDeterminant`

添字集合を向き付き辺に特殊化し、M を四つの遷移行列に取れば本文の四つの行列式を得る。
住処は Qbar と Qbar[x] であり、ℝ / ℂ は現れない。
-/
import Ising2DLambda.AlgebraicEigenvalue.QbarPolyPowerDifferenceFactorization
import Ising2DLambda.AlgebraicEigenvalue.QbarPolynomialDeterminantFunctionExpansion
import Mathlib.LinearAlgebra.Matrix.Polynomial

namespace Ising2DLambda.KacWard

open Matrix Polynomial Equiv Ising2DLambda.AlgebraicEigenvalue

/-- 本文の `Mat_J(Qbar[x])`。 -/
abbrev QbarPolynomialMatrix (ι : Type) := Matrix ι ι QbarPoly

/-- 本文の `K(x) = I - x M`（成分ごとの定義）。 -/
noncomputable def kacWardPolynomialMatrix {ι : Type} [DecidableEq ι]
    (M : Matrix ι ι Qbar) : QbarPolynomialMatrix ι :=
  1 - (Polynomial.X : QbarPoly) • M.map Polynomial.C

/-- 本文の行指定の置換和。線型順序がある場合は転倒数で定めた符号と一致する。 -/
noncomputable def kacWardDeterminant {ι : Type} [Fintype ι] [DecidableEq ι]
    (M : Matrix ι ι Qbar) : QbarPoly :=
  ∑ σ : Equiv.Perm ι,
    Polynomial.C ((Equiv.Perm.sign σ : ℤ) : Qbar) *
      ∏ i : ι, kacWardPolynomialMatrix M i (σ i)

/-- 本文の転倒数による行指定の定義との一致。 -/
theorem kacWardDeterminant_eq_qbarPolynomialDeterminant
    {ι : Type} [Fintype ι] [LinearOrder ι] (M : Matrix ι ι Qbar) :
    kacWardDeterminant M = qbarPolynomialDeterminant (kacWardPolynomialMatrix M) := by
  classical
  simp only [kacWardDeterminant, qbarPolynomialDeterminant,
    qbarPermutationSign_eq_mathlibSign]

/-- mathlib の行列式との定義橋。 -/
theorem kacWardDeterminant_eq_mathlib
    {ι : Type} [Fintype ι] [DecidableEq ι] (M : Matrix ι ι Qbar) :
    kacWardDeterminant M = Matrix.det (kacWardPolynomialMatrix M) := by
  classical
  rw [kacWardDeterminant, ← Matrix.det_transpose]
  simp only [Matrix.det_apply', Matrix.transpose_apply, map_intCast]

end Ising2DLambda.KacWard
