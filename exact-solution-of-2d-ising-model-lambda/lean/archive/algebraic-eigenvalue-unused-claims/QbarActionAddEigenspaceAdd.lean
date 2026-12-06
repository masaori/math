/- 退避: 本文から参照用ノートへ移した主張の形式化で、どの主定理の具体版の依存にも入らないので退避した（元は Ising2DLambda/AlgebraicEigenvalue/QbarActionLinear.lean と QbarEigenspace.lean）。ビルドの対象ではない。 -/
import Ising2DLambda.AlgebraicEigenvalue.QbarEigenspace

namespace Ising2DLambda.AlgebraicEigenvalue

open Finset Ising2DLambda.TransferMatrix

variable (L : ℕ)

/-- 人手証明の本体（その 1）。`A·(v ⊕ w) = (A·v) ⊕ (A·w)`（`claim_qbar_action_add`）。 -/
theorem qbarAction_add [NeZero L]
    (A : QbarRowMatrix L) (v w : QbarRowVector L) :
    qbarAction L A (qbarVectorAdd L v w)
      = qbarVectorAdd L (qbarAction L A v) (qbarAction L A w) := by
  funext τ
  calc qbarAction L A (qbarVectorAdd L v w) τ
      = ∑ τ' : RowConfig L, A τ τ' * (qbarVectorAdd L v w) τ' := rfl
        -- 第 1 段。作用の定義。
    _ = ∑ τ' : RowConfig L, A τ τ' * (v τ' + w τ') := rfl
        -- 第 2 段。和の定義。
    _ = ∑ τ' : RowConfig L, (A τ τ' * v τ' + A τ τ' * w τ') :=
        sum_congr rfl fun τ' _ => mul_add _ _ _
        -- 第 3 段。元と 2 元の和の積についての分配則。
    _ = (∑ τ' : RowConfig L, A τ τ' * v τ') + ∑ τ' : RowConfig L, A τ τ' * w τ' :=
        sum_add_distrib
        -- 第 4 段。有限和の項ごとの分割。
    _ = (qbarAction L A v) τ + (qbarAction L A w) τ := rfl
        -- 第 5 段。作用の定義。
    _ = qbarVectorAdd L (qbarAction L A v) (qbarAction L A w) τ := rfl
        -- 第 6 段。和の定義。

variable [NeZero L]

/-- 人手証明の本体（その 1）。固有空間は和で閉じる（`claim_qbar_eigenspace_add`）。 -/
theorem qbarEigenspace_add
    (A : QbarRowMatrix L) (z : Qbar) (v w : QbarRowVector L)
    (hv : v ∈ qbarEigenspace L A z) (hw : w ∈ qbarEigenspace L A z) :
    qbarVectorAdd L v w ∈ qbarEigenspace L A z := by
  simp only [qbarEigenspace, Set.mem_setOf_eq] at hv hw ⊢
  have hv' : qbarAction L A v = qbarVectorSmul L z v := hv
  have hw' : qbarAction L A w = qbarVectorSmul L z w := hw
  show qbarAction L A (qbarVectorAdd L v w)
      = qbarVectorSmul L z (qbarVectorAdd L v w)
  funext τ
  calc qbarAction L A (qbarVectorAdd L v w) τ
      = qbarVectorAdd L (qbarAction L A v) (qbarAction L A w) τ := by
        -- 第 1 段。作用が和を保つこと。
        rw [qbarAction_add L A v w]
    _ = (qbarAction L A v) τ + (qbarAction L A w) τ := rfl
        -- 第 2 段。和の定義。
    _ = (qbarVectorSmul L z v) τ + (qbarVectorSmul L z w) τ := by
        -- 第 3 段。固有空間の条件（v, w ∈ E_A(z)）。
        rw [hv', hw']
    _ = z * v τ + z * w τ := rfl
        -- 第 4 段。スカラー倍の定義。
    _ = z * (v τ + w τ) := (mul_add _ _ _).symm
        -- 第 5 段。元と 2 元の和の積についての分配則。
    _ = z * (qbarVectorAdd L v w) τ := rfl
        -- 第 6 段。和の定義。
    _ = qbarVectorSmul L z (qbarVectorAdd L v w) τ := rfl
        -- 第 7 段。スカラー倍の定義。

end Ising2DLambda.AlgebraicEigenvalue
