/-
# 行列の積の結合律（具体版を必要十分版から導く）

具体版 `ClaimMatMultAssociative.lean` の主張を、必要十分版 `Ising2D/NecSuf/MatMulAssoc.lean` の係数 `R := ℂ`、
添字 `Fin m`・`Fin n`・`Fin p`・`Fin q` の特殊化として得る。人手のラベルは `mat_mult_associative`。

`TensorPow M`（添字 `Conf M`）の具体版 `ClaimTensorPowMatMultAssociative.lean` の主張も、同じ必要十分版の添字 `Conf M` の特殊化として得る。
-/
import Ising2D.NecSuf.MatMulAssoc
import Ising2D.Basic
import Mathlib.Data.Complex.Basic

namespace Ising2D

/-- `mat_mult_associative` を `NecSuf.mat_mult_associative'`（係数 `ℂ`）の特殊化として得る。 -/
theorem mat_mult_associative_of_necSuf {m n p q : ℕ} (A : Matrix (Fin m) (Fin n) ℂ)
    (B : Matrix (Fin n) (Fin p) ℂ) (C : Matrix (Fin p) (Fin q) ℂ) :
    (A * B) * C = A * (B * C) :=
  NecSuf.mat_mult_associative' A B C

/-- 具体版 `mat_mult_associative_tensorPow`（`mat_mult_associative` の `TensorPow M` での具体版）を
`NecSuf.mat_mult_associative'` の添字 `Conf M` の特殊化として得る。 -/
theorem mat_mult_associative_tensorPow_of_necSuf {M : ℕ} (A B C : TensorPow M) : A * B * C = A * (B * C) :=
  NecSuf.mat_mult_associative' A B C

end Ising2D
