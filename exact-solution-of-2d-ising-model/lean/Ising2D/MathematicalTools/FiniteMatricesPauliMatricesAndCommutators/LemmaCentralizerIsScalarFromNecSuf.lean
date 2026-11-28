/-
# 全行列と可換な行列はスカラー（具体版を必要十分版から導く）

具体版 `LemmaCentralizerIsScalar.lean` の主張（人手 `centralizer_is_scalar`）と、その Step 2 の具体版
`Representation.lean` の `E_mul_E`・`one_eq_sum_E` を、必要十分版の特殊化として得る。

* `centralizer_is_scalar`: `NecSuf/ScalarCentral.lean` の `NecSuf.centralizer_is_scalar_commSemiring` を
  係数 `α := ℂ`、添字 `n := Conf M` へ特殊化する（一般の添字の `Matrix n n ℂ` の版も置く）。
* `E_mul_E`・`one_eq_sum_E`: `NecSuf/MatrixUnits.lean` の `NecSuf.single_mul_single_eq_ite`・
  `NecSuf.one_eq_sum_single` を係数 `ℂ`、添字 `Conf M` へ特殊化する。
-/
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.LemmaCentralizerIsScalar
import Ising2D.NecSuf.ScalarCentral
import Ising2D.NecSuf.MatrixUnits

namespace Ising2D

/-- 一般の行列環版: `Matrix n n ℂ` の中で全元と可換な元はスカラー行列
（`NecSuf.centralizer_is_scalar_commSemiring` の `α := ℂ`）。 -/
theorem matrix_centralizer_is_scalar_of_necSuf {n : Type*} [Fintype n] [DecidableEq n]
    (W : Matrix n n ℂ) (h : ∀ x : Matrix n n ℂ, W * x = x * W) :
    ∃ c : ℂ, W = c • (1 : Matrix n n ℂ) :=
  NecSuf.centralizer_is_scalar_commSemiring W h

/-- `centralizer_is_scalar` を必要十分版の `n := Conf M` への特殊化として得る。 -/
theorem centralizer_is_scalar_of_necSuf {M : ℕ} (W : TensorPow M)
    (h : ∀ x : TensorPow M, W * x = x * W) :
    ∃ c : ℂ, W = c • (1 : TensorPow M) :=
  matrix_centralizer_is_scalar_of_necSuf W h

/-- `E_mul_E` を `NecSuf.single_mul_single_eq_ite` の特殊化として得る。 -/
theorem E_mul_E_of_necSuf {M : ℕ} (I J K L : Conf M) :
    E I J * E K L = if J = K then E I L else 0 :=
  NecSuf.single_mul_single_eq_ite I J K L

/-- `one_eq_sum_E` を `NecSuf.one_eq_sum_single` の特殊化として得る。 -/
theorem one_eq_sum_E_of_necSuf {M : ℕ} : (1 : TensorPow M) = ∑ P : Conf M, E P P :=
  NecSuf.one_eq_sum_single

end Ising2D
