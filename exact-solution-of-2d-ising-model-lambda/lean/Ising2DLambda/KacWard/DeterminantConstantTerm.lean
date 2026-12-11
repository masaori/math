/-
章「トーラス上の Kac--Ward 行列式」の定義「四つの Kac--Ward 行列式」（`def_kac_ward_determinants`）の具体版。

本文                                          このファイル
Qbar[x] 成分の有限行列                         `QbarPolynomialMatrix`
K(x) = I - x C(M)（成分ごとの定義）            `kacWardPolynomialMatrix`
D(x) = det_x K(x)                            `kacWardDeterminant`

`K(x)` の定義は本文の定義「四つの Kac--Ward 多項式行列」（`def_kac_ward_polynomial_matrices`）で、
その欄 `lean:` の具体版は `TerminalMatrix.lean` の `spinKacWardPolynomialMatrix` である。
ここでは添字集合と M を一般に取った `kacWardPolynomialMatrix` を置き、行列の差とスカラー倍で書く。
その (e, f) 成分は定義により本文の成分 `I_{e,f} - x·C(M_{e,f})` そのものである。
添字集合を向き付き辺に特殊化し、M を四つの遷移行列に取れば本文の四つの行列式を得る。
住処は Qbar と Qbar[x] であり、ℝ / ℂ は現れない。
-/
import Ising2DLambda.AlgebraicEigenvalue.QbarPolyPowerDifferenceFactorization
import Ising2DLambda.AlgebraicEigenvalue.QbarPolynomialDeterminantFunctionExpansion

namespace Ising2DLambda.KacWard

open Matrix Polynomial Ising2DLambda.AlgebraicEigenvalue

/-- 本文の `Mat_J(Qbar[x])`。 -/
abbrev QbarPolynomialMatrix (ι : Type) := Matrix ι ι QbarPoly

/-- 本文の `K(x) = I - x M`（成分ごとの定義）。 -/
noncomputable def kacWardPolynomialMatrix {ι : Type} [DecidableEq ι]
    (M : Matrix ι ι Qbar) : QbarPolynomialMatrix ι :=
  1 - (Polynomial.X : QbarPoly) • M.map Polynomial.C

/-- 本文の `D(x) = det_x K(x)`。行列式は本文の定義 `def_qbar_polynomial_determinant`
（転倒数の符号による行指定の置換和）である。 -/
noncomputable def kacWardDeterminant {ι : Type} [Fintype ι] [LinearOrder ι]
    (M : Matrix ι ι Qbar) : QbarPoly :=
  qbarPolynomialDeterminant (kacWardPolynomialMatrix M)

/-- 本文の `D(x) = det_x K(x)`（定義の展開）。 -/
theorem kacWardDeterminant_eq_qbarPolynomialDeterminant
    {ι : Type} [Fintype ι] [LinearOrder ι] (M : Matrix ι ι Qbar) :
    kacWardDeterminant M = qbarPolynomialDeterminant (kacWardPolynomialMatrix M) := rfl

end Ising2DLambda.KacWard
