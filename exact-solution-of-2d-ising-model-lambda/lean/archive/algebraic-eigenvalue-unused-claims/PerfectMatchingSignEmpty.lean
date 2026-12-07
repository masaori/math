/- 退避: 本文から参照用ノートへ移した「空集合の唯一の完全マッチングの符号は 1 である」の形式化で、どの主定理の具体版の依存にも入らないので退避した（元は Ising2DLambda/AlgebraicEigenvalue/PerfectMatchingSign.lean）。ビルドの対象ではない。 -/
import Ising2DLambda.AlgebraicEigenvalue.PerfectMatchingSign

namespace Ising2DLambda.AlgebraicEigenvalue

/-- 空集合では唯一の置換が恒等置換であり、符号は 1。 -/
theorem perfectMatchingSign_empty [IsEmpty J] (D : PerfectMatching J) :
    perfectMatchingSign D = 1 := by
  have hp : matchingWordPermutation _
      (matchingEnumeration_complete D _ (matchingCanonicalEnumeration_spec D)) =
        (1 : Equiv.Perm J) := Subsingleton.elim _ _
  calc
    perfectMatchingSign D = finiteOrderedSign (1 : Equiv.Perm J) := by
      rw [perfectMatchingSign, matchingWordSign_eq _
        (matchingEnumeration_complete D _ (matchingCanonicalEnumeration_spec D)), hp]
    _ = (-1 : ℤ) ^ 0 := by
      apply congrArg (fun k : ℕ => (-1 : ℤ) ^ k)
      simp [finiteOrderedInversionCount, finiteOrderedPairs]
    _ = 1 := pow_zero _

end Ising2DLambda.AlgebraicEigenvalue
