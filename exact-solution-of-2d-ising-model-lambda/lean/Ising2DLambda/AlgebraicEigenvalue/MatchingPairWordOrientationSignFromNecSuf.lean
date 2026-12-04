/- `Ising2DLambda.AlgebraicEigenvalue.MatchingPairSignComposition` の
`matchingPairWordOrientationSign_forEnumeration`（本文「向き付き端点列の符号は向きの積とマッチングの符号の積である」の具体版）が
必要十分版の特殊化として得られること。 -/
import Ising2DLambda.AlgebraicEigenvalue.MatchingPairSignComposition
import Ising2DLambda.NecSuf.AlgebraicEigenvalue.MatchingPairWordOrientationSign

namespace Ising2DLambda.AlgebraicEigenvalue

open scoped Classical

variable {J : Type*} [Fintype J] [LinearOrder J]

/-- 必要十分版を、任意の昇順対の列挙の端点列と、本文の完全列挙の符号に適用する。 -/
theorem matchingPairWordOrientationSign_from_necSuf
    (D : PerfectMatching J) (l : List (J × J))
    (hl : IsMatchingEnumeration D l) (S : Set J) :
    matchingWordSign (l.flatMap (fun p =>
      if p.1 ∈ S then [p.1, p.2] else [p.2, p.1])) =
      orientationSign l S * perfectMatchingSign D := by
  rw [← perfectMatchingSign_enumeration_independent D l hl]
  apply NecSuf.AlgebraicEigenvalue.matchingPairWordOrientationSign matchingWordSign
  · intro u a b v h
    exact matchingWordSign_swap u a b v h
  · exact matchingEnumeration_complete D l hl

end Ising2DLambda.AlgebraicEigenvalue
