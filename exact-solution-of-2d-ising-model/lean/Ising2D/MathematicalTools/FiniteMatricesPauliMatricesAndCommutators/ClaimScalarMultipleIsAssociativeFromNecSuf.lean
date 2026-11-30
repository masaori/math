/-
# スカラー倍を続けて施すことは積のスカラー倍に等しい（具体版を必要十分版から導く）

具体版 `ClaimScalarMultipleIsAssociative.lean` の主張を、必要十分版 `Ising2D/NecSuf/SmulSmulMatrix.lean` の
係数・スカラー `ℂ`、添字 `Fin m`・`Fin n` の特殊化として得る。`hm` には `ℂ` の積の結合律（人手の `complex_numbers_form_a_field`）を渡す。
人手のラベルは `scalar_multiple_is_associative`。

`TensorPow M`（添字 `Conf M`）の具体版 `ClaimTensorPowScalarMultipleIsAssociative.lean` の主張 `scalar_multiple_is_associative_tensorPow` も、
同じ必要十分版の添字 `Conf M` の特殊化として得る（`scalar_multiple_is_associative_tensorPow_of_necSuf`）。
-/
import Ising2D.NecSuf.SmulSmulMatrix
import Ising2D.Basic
import Mathlib.Data.Complex.Basic

namespace Ising2D

/-- `scalar_multiple_is_associative` を `NecSuf.smul_smul_matrix'`（係数 `ℂ`）の特殊化として得る。 -/
theorem scalar_multiple_is_associative_of_necSuf {m n : ℕ} (a b : ℂ) (A : Matrix (Fin m) (Fin n) ℂ) :
    a • (b • A) = (a * b) • A :=
  NecSuf.smul_smul_matrix' (fun x y z : ℂ => (mul_assoc x y z).symm) a b A

/-- 具体版 `scalar_multiple_is_associative_tensorPow`（`scalar_multiple_is_associative` の `TensorPow M` での具体版）を
`NecSuf.smul_smul_matrix'` の添字 `Conf M` の特殊化として得る。 -/
theorem scalar_multiple_is_associative_tensorPow_of_necSuf {M : ℕ} (a b : ℂ) (A : TensorPow M) :
    a • (b • A) = (a * b) • A :=
  NecSuf.smul_smul_matrix' (fun x y z : ℂ => (mul_assoc x y z).symm) a b A

end Ising2D
