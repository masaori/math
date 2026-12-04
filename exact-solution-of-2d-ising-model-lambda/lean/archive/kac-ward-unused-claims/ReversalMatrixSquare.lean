/- 退避: 本文から参照用ノート「反転置換行列の二乗」へ移した主張の具体版と、それだけが使っていた
整数行列の積と単位行列の定義（元は Ising2DLambda/IntegerMatrix/Basic.lean と
Ising2DLambda/KacWard/ReversalMatrix.lean）。ビルドの対象ではない。 -/
import Ising2DLambda.IntegerMatrix.Basic
import Ising2DLambda.KacWard.ReversalMatrix

namespace Ising2DLambda.IntegerMatrix

def product {α : Type*} [Fintype α] (A B : Square α) : Square α :=
  A * B

def identity (α : Type*) [DecidableEq α] : Square α :=
  1

end Ising2DLambda.IntegerMatrix

namespace Ising2DLambda.KacWard

open scoped BigOperators

theorem reversalMatrix_mul_self (L : ℕ) :
    IntegerMatrix.product (reversalMatrix L) (reversalMatrix L) =
      IntegerMatrix.identity (OrientedEdge L) := by
  apply Matrix.ext
  intro e f
  -- 本文の準備: 反転辺でない添字の項は零になる。
  have hzero (g : OrientedEdge L) (hg : g ≠ reversal e) :
      reversalMatrix L e g * reversalMatrix L g f = 0 := by
    calc
      reversalMatrix L e g * reversalMatrix L g f =
          0 * reversalMatrix L g f := by
        rw [show reversalMatrix L e g = 0 from if_neg hg]
      _ = 0 := zero_mul _
  calc
    IntegerMatrix.product (reversalMatrix L) (reversalMatrix L) e f =
        ∑ g, reversalMatrix L e g * reversalMatrix L g f := rfl
    _ = reversalMatrix L e (reversal e) * reversalMatrix L (reversal e) f :=
      Fintype.sum_eq_single (reversal e) hzero
    _ = 1 * reversalMatrix L (reversal e) f := by
      rw [show reversalMatrix L e (reversal e) = 1 from if_pos rfl]
    _ = reversalMatrix L (reversal e) f := one_mul _
    _ = (if f = reversal (reversal e) then 1 else 0) := rfl
    _ = (if f = e then 1 else 0) := by rw [reversal_involutive]
    _ = (if e = f then 1 else 0) := by simp only [@eq_comm _ f e]
    _ = IntegerMatrix.identity (OrientedEdge L) e f := rfl

end Ising2DLambda.KacWard
