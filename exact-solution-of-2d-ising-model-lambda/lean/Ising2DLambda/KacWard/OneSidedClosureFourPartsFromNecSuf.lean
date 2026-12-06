/-
四部分の有限列の具体版（`KacWard/OneSidedClosureFourParts.lean`）が、必要十分版の同名の定義を
値の型 `ℤ × ℤ` に特殊化したものに一致することの記録。導出（`*_from_necSuf`）だけが使う。
-/
import Ising2DLambda.KacWard.OneSidedClosureFourParts
import Ising2DLambda.NecSuf.KacWard.OneSidedPeriodicLiftClosure

namespace Ising2DLambda.KacWard

theorem oneSidedFourSegmentPath_eq_necSuf (first second third fourth : ℕ → ℤ × ℤ)
    (a b c : ℕ) :
    oneSidedFourSegmentPath first second third fourth a b c =
      Ising2DLambda.NecSuf.KacWard.oneSidedFourSegmentPath first second third fourth a b c :=
  rfl

end Ising2DLambda.KacWard
