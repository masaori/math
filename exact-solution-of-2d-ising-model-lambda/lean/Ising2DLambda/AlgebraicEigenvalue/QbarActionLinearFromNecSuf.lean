/-
具体版が必要十分版の特殊化として得られることの導出。

具体版は必要十分版を次のように取ったものである。

  ι := RowConfig L（行配位の全体）      M := Qbar
  A := 行列の成分                        v, w := 列ベクトルの成分      z := 代数的数

すなわち、スカラー倍を保つことは、添字の型が有限であることと値の側の**積の可換性**を要求する。値が代数的数であることも、添字が行配位であることも使っていない。

住処: ここに ℝ / ℂ は現れない。
-/
import Ising2DLambda.AlgebraicEigenvalue.QbarActionLinear
import Ising2DLambda.NecSuf.AlgebraicEigenvalue.QbarActionLinear

namespace Ising2DLambda.AlgebraicEigenvalue

open Ising2DLambda.TransferMatrix

/-- 具体版（スカラー倍）は必要十分版の特殊化である。 -/
theorem qbarAction_smul_from_necSuf (L : ℕ) [NeZero L]
    (A : QbarRowMatrix L) (z : Qbar) (v : QbarRowVector L) :
    qbarAction L A (qbarVectorSmul L z v)
      = qbarVectorSmul L z (qbarAction L A v) := by
  funext τ
  exact
    NecSuf.AlgebraicEigenvalue.action_smul_necSuf
      (ι := RowConfig L) (M := Qbar) A z v τ

end Ising2DLambda.AlgebraicEigenvalue
