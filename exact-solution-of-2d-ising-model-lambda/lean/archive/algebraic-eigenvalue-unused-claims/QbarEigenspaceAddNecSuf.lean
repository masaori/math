/- 退避: 本文から参照用ノートへ移した主張の形式化で、どの主定理の具体版の依存にも入らないので退避した（元は Ising2DLambda/NecSuf/AlgebraicEigenvalue/QbarEigenspace.lean）。ビルドの対象ではない。 -/
import Mathlib.Logic.Basic

namespace Ising2DLambda.NecSuf.AlgebraicEigenvalue

/-- 必要十分版（その 1）。作用が和を保ち、スカラー倍が和へ配るならば、
固有空間の条件は和で閉じる。 -/
theorem eigenspace_add_necSuf
    {V S : Type*} (act : V → V) (add : V → V → V) (smul : S → V → V)
    (hact_add : ∀ v w : V, act (add v w) = add (act v) (act w))
    (hsmul_add : ∀ (z : S) (v w : V), smul z (add v w) = add (smul z v) (smul z w))
    (z : S) (v w : V)
    (hv : act v = smul z v) (hw : act w = smul z w) :
    act (add v w) = smul z (add v w) :=
  calc act (add v w)
      = add (act v) (act w) := hact_add v w
        -- 第 1 段。作用が和を保つこと。
    _ = add (smul z v) (smul z w) := by
        -- 第 3 段。固有空間の条件（v, w ∈ E_A(z)）。
        rw [hv, hw]
    _ = smul z (add v w) := (hsmul_add z v w).symm
        -- 第 5 段。スカラー倍が和へ配ること。

end Ising2DLambda.NecSuf.AlgebraicEigenvalue
