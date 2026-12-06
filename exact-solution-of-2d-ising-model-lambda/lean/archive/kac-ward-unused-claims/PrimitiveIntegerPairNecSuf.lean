/- 退避: 本文から参照用ノートへ移した主張の形式化で、どの主定理の具体版の依存にも入らないので退避した（元は Ising2DLambda/NecSuf/KacWard/PrimitiveIntegerPair.lean）。ビルドの対象ではない。 -/
import Mathlib.Data.Int.GCD

namespace Ising2DLambda.NecSuf.KacWard

/-- A nonzero pair is primitive when its two entries have unit gcd. -/
def primitivePair {A : Type*} [Zero A] (gcd : A → A → ℕ) (a b : A) : Prop :=
  (a, b) ≠ (0, 0) ∧ gcd a b = 1

end Ising2DLambda.NecSuf.KacWard
