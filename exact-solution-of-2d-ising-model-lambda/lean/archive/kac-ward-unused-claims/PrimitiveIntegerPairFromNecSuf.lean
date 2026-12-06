/- 退避: 本文から参照用ノートへ移した主張の形式化で、どの主定理の具体版の依存にも入らないので退避した（元は Ising2DLambda/KacWard/PrimitiveIntegerPairFromNecSuf.lean）。ビルドの対象ではない。 -/
/- 具体版が必要十分版の特殊化として得られることの導出。 -/
import Ising2DLambda.KacWard.PrimitiveIntegerPair
import Ising2DLambda.NecSuf.KacWard.PrimitiveIntegerPair

namespace Ising2DLambda.KacWard

theorem primitiveIntegerPair_from_necSuf (a b : ℤ) :
    primitiveIntegerPair a b ↔
      Ising2DLambda.NecSuf.KacWard.primitivePair Int.gcd a b := Iff.rfl

end Ising2DLambda.KacWard
