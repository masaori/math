/- 退避: 本文から参照用ノートへ移した主張の形式化で、どの主定理の具体版の依存にも入らないので退避した（元は Ising2DLambda/KacWard/ReversalRotationPhaseFromNecSuf.lean）。ビルドの対象ではない。 -/
/- 具体版の三つの回転の場合と回転位相を、必要十分版の同じ名前の定義へ送る対応（導出だけが使う）。 -/
import Ising2DLambda.KacWard.Turn
import Ising2DLambda.NecSuf.KacWard.ReversalRotationPhase

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue

/-- 具体版の三つの場合を、必要十分版の三つの場合へ送る写像（導出だけが使う）。 -/
def Turn.toNecSuf : Turn → Ising2DLambda.NecSuf.KacWard.Turn
  | .straight => .straight
  | .left => .left
  | .right => .right

/-- 具体版の回転位相は、場合を送った先の必要十分版の回転位相に等しい。 -/
theorem phaseOfTurn_eq_necSuf (z : Qbar) (turn : Turn) :
    phaseOfTurn z turn = Ising2DLambda.NecSuf.KacWard.phaseOfTurn z turn.toNecSuf := by
  cases turn <;> rfl

end Ising2DLambda.KacWard
