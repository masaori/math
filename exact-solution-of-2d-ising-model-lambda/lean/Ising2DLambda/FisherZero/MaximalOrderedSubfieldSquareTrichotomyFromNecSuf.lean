import Ising2DLambda.FisherZero.MaximalOrderedSubfieldSquareTrichotomy
import Ising2DLambda.FisherZero.MaximalOrderedSubfieldPositiveIsSquareFromNecSuf
import Ising2DLambda.NecSuf.FisherZero.MaximalOrderedSubfieldSquareTrichotomy

namespace Ising2DLambda.FisherZero

open Ising2DLambda.AlgebraicEigenvalue

/-- 必要十分版を代数的数の正錐付き部分体へ特殊化する（部分体は任意）。 -/
theorem maximalOrderedSubfield_squareTrichotomy_generic_necSuf
    (R : Subfield Qbar) (C : Set Qbar) (hC : IsSubfieldPositiveCone R C)
    (hmax : ∀ (E : Subfield Qbar) (D : Set Qbar),
      ExtendsPositiveCone R E C D → E = R)
    (z : Qbar) (hz : z ∈ R) :
    ExactlyOneOfThree (z = 0)
      (∃ w : Qbar, w ∈ R ∧ w ≠ 0 ∧ z = w * w)
      (∃ w : Qbar, w ∈ R ∧ w ≠ 0 ∧ -z = w * w) := by
  have hsquareCone : ∀ w : Qbar, w ∈ R → w ≠ 0 → w * w ∈ C := by
    intro w hwR hw
    rcases (hC.trichotomy w hwR).1 with hzero | hpositive | hnegative
    · exact False.elim (hw hzero)
    · exact hC.mul_mem w w hpositive hpositive
    · simpa only [neg_mul_neg] using hC.mul_mem (-w) (-w) hnegative hnegative
  exact Ising2DLambda.NecSuf.FisherZero.maximalOrderedSubfield_squareTrichotomy
    (R : Set Qbar) C hC.trichotomy hsquareCone
    (fun a ha => maximalOrderedSubfield_positive_isSquare_generic_necSuf R C hC hmax a ha)
    z hz

/-- 具体版 `maximalOrderedSubfield_squareTrichotomy` を、列挙で作った極大な組への必要十分版の特殊化として導く。 -/
theorem maximalOrderedSubfield_squareTrichotomy_from_necSuf
    (s : Qbar) (hs : s * s = algebraMap ℚ Qbar 2)
    (hC : IsSubfieldPositiveCone (enumeratedMaximalSubfield s hs) (enumeratedMaximalCone s hs))
    (z : Qbar) (hz : z ∈ enumeratedMaximalSubfield s hs) :
    ExactlyOneOfThree (z = 0)
      (∃ w : Qbar, w ∈ enumeratedMaximalSubfield s hs ∧ w ≠ 0 ∧ z = w * w)
      (∃ w : Qbar, w ∈ enumeratedMaximalSubfield s hs ∧ w ≠ 0 ∧ -z = w * w) :=
  maximalOrderedSubfield_squareTrichotomy_generic_necSuf _ _ hC
    (Classical.choose_spec (Classical.choose_spec (enumeratedOrderedSubfield_isMaximal s hs))).2
    z hz

end Ising2DLambda.FisherZero
