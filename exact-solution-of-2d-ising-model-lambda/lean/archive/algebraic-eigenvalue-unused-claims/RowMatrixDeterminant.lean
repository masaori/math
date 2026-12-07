/- 退避: 本文から参照用ノートへ移した定義「整係数多項式を成分とする行列の行列式」の形式化で、どの主定理の具体版の依存にも入らないので退避した（元は Ising2DLambda/AlgebraicEigenvalue/Determinant.lean）。ビルドの対象ではない。 -/
import Ising2DLambda.AlgebraicEigenvalue.Determinant

namespace Ising2DLambda.AlgebraicEigenvalue

open Finset TransferMatrix

variable (L : ℕ) [NeZero L]

/-- 人手証明の `det A = Σ_φ κ(sgn φ) · Π_τ A_{τ,φ(τ)}`。 -/
noncomputable def determinant (A : RowMatrix L) : Polynomial ℤ :=
  ∑ φ : Equiv.Perm (RowConfig L), constPoly (permSign L φ) * ∏ τ : RowConfig L, A τ (φ τ)

end Ising2DLambda.AlgebraicEigenvalue
