/-
# 対角行列の指数関数（具体版の主張を必要十分版から導く）

人手のラベルは `exp_of_diagonal_matrix`。具体版は `ClaimExpOfDiagonalMatrix.lean` の `matrixExp_diagonal`、
必要十分版は `Ising2D/NecSuf/ExpDiagonal.lean` の `NecSuf.map_exp_of_continuous`（連続な環準同型は `exp` と可換）である。

具体版と同じ型の主張 `matrixExp_diagonal_of_necSuf` を、次の 2 つから得る。

1. `diagonal` が `exp` と可換であること（mathlib の `Matrix.exp_diagonal`）。
2. 直積 `ι → ℂ` の `exp` が成分ごとであること（`exp_pi_apply_of_necSuf`）。これは必要十分版を
   連続な環準同型 `Pi.evalRingHom`（第 `I` 成分を取る写像）へ特殊化したものである。

1 も原理的には同じ必要十分版（`diagonal` が連続な環準同型 `Matrix.diagonalRingHom` であること）から出る。
mathlib の `NormedSpace.map_exp` は、行列にノルム（Frobenius ノルム `Matrix.frobeniusNormedRing`・`Matrix.frobeniusNormedAlgebra` など）を
入れれば `Matrix.diagonalRingHom ι ℂ` にそのまま当たる。しかし必要十分版 `NecSuf.map_exp_of_continuous` は終域 `𝔹` に
`NormedAlgebra ℚ 𝔹` を仮定し（mathlib の `map_exp` が終域に要るのは `Algebra ℚ 𝔹` だけ）、終域 `Matrix ι ι ℂ` にはそのインスタンスが
無いので（試すと `failed to synthesize NormedAlgebra ℚ (Matrix ι ι ℂ)` になる）、1 は mathlib の `Matrix.exp_diagonal` で受ける。
-/
import Ising2D.NecSuf.ExpDiagonal
import Mathlib.Analysis.Normed.Algebra.MatrixExponential
import Mathlib.Analysis.SpecialFunctions.Exponential

namespace Ising2D

open NormedSpace

variable {ι : Type*} [Fintype ι]

/-- 有限直積 `ι → ℂ` の指数関数は成分ごと（`Complex.exp`）。`NecSuf.map_exp_of_continuous` の `Pi.evalRingHom` への特殊化。 -/
theorem exp_pi_apply_of_necSuf (d : ι → ℂ) (I : ι) :
    (exp d : ι → ℂ) I = Complex.exp (d I) := by
  rw [Complex.exp_eq_exp_ℂ]
  exact NecSuf.map_exp_of_continuous (Pi.evalRingHom (fun _ : ι => ℂ) I)
    (continuous_apply I) d

/-- 具体版 `matrixExp_diagonal` と同じ主張を、`Matrix.exp_diagonal` と必要十分版の特殊化 `exp_pi_apply_of_necSuf` から得る。 -/
theorem matrixExp_diagonal_of_necSuf [DecidableEq ι] (d : ι → ℂ) :
    exp (Matrix.diagonal d) = Matrix.diagonal (fun I => Complex.exp (d I)) := by
  rw [Matrix.exp_diagonal]
  congr 1
  funext I
  exact exp_pi_apply_of_necSuf d I

end Ising2D
