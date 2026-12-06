/- 退避: 本文から参照用ノートへ移した主張の形式化で、どの主定理の具体版の依存にも入らないので退避した（元は Ising2DLambda/AlgebraicEigenvalue/QbarActionLinearFromNecSuf.lean と QbarEigenspaceFromNecSuf.lean）。ビルドの対象ではない。 -/
import Ising2DLambda.AlgebraicEigenvalue.QbarEigenspaceFromNecSuf
import Ising2DLambda.NecSuf.AlgebraicEigenvalue.QbarActionLinear

namespace Ising2DLambda.AlgebraicEigenvalue

open Ising2DLambda.TransferMatrix

/-- 具体版（和）は必要十分版の特殊化である。 -/
theorem qbarAction_add_from_necSuf (L : ℕ) [NeZero L]
    (A : QbarRowMatrix L) (v w : QbarRowVector L) :
    qbarAction L A (qbarVectorAdd L v w)
      = qbarVectorAdd L (qbarAction L A v) (qbarAction L A w) := by
  funext τ
  exact
    NecSuf.AlgebraicEigenvalue.action_add_necSuf
      (ι := RowConfig L) (M := Qbar) A v w τ

/-- 必要十分版の仮定 `hsmul_add` にあたる事実。スカラー倍は和へ配る。
成分ごとに値の側の分配則を当てるだけである。 -/
theorem qbarVectorSmul_add (L : ℕ) (z : Qbar) (v w : QbarRowVector L) :
    qbarVectorSmul L z (qbarVectorAdd L v w)
      = qbarVectorAdd L (qbarVectorSmul L z v) (qbarVectorSmul L z w) := by
  funext τ
  exact mul_add z (v τ) (w τ)

/-- 具体版（和で閉じること）は必要十分版の特殊化である。 -/
theorem qbarEigenspace_add_from_necSuf (L : ℕ) [NeZero L]
    (A : QbarRowMatrix L) (z : Qbar) (v w : QbarRowVector L)
    (hv : v ∈ qbarEigenspace L A z) (hw : w ∈ qbarEigenspace L A z) :
    qbarVectorAdd L v w ∈ qbarEigenspace L A z :=
  NecSuf.AlgebraicEigenvalue.eigenspace_add_necSuf
    (V := QbarRowVector L) (S := Qbar)
    (qbarAction L A) (qbarVectorAdd L) (qbarVectorSmul L)
    (fun v w => qbarAction_add L A v w)
    (fun z v w => qbarVectorSmul_add L z v w)
    z v w hv hw

end Ising2DLambda.AlgebraicEigenvalue
