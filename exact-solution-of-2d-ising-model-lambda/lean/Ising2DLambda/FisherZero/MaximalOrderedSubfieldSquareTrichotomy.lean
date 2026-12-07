import Ising2DLambda.FisherZero.MaximalOrderedSubfieldPositiveIsSquare

namespace Ising2DLambda.FisherZero

open Ising2DLambda.AlgebraicEigenvalue

/-- `claim_maximal_ordered_subfield_square_trichotomy` の具体版。
`claim_enumerated_ordered_subfield_is_maximal` の極大な正錐付き部分体 `(R, C_R)` について、
正錐の三分法と正の元の平方根から、部分体の平方の三分法を得る。`hC` は `C_R` が `R` の正錐であること。 -/
theorem maximalOrderedSubfield_squareTrichotomy
    (s : Qbar) (hs : s * s = algebraMap ℚ Qbar 2)
    (hC : IsSubfieldPositiveCone (enumeratedMaximalSubfield s hs) (enumeratedMaximalCone s hs))
    (z : Qbar) (hz : z ∈ enumeratedMaximalSubfield s hs) :
    ExactlyOneOfThree (z = 0)
      (∃ w : Qbar, w ∈ enumeratedMaximalSubfield s hs ∧ w ≠ 0 ∧ z = w * w)
      (∃ w : Qbar, w ∈ enumeratedMaximalSubfield s hs ∧ w ≠ 0 ∧ -z = w * w) := by
  set R := enumeratedMaximalSubfield s hs
  set C := enumeratedMaximalCone s hs
  have hsquareCone (w : Qbar) (hw : w ≠ 0) (hwR : w ∈ R) : w * w ∈ C := by
    rcases (hC.trichotomy w hwR).1 with hzero | hpositive | hnegative
    · exact False.elim (hw hzero)
    · exact hC.mul_mem w w hpositive hpositive
    · have hmul := hC.mul_mem (-w) (-w) hnegative hnegative
      simpa only [neg_mul_neg] using hmul
  have htri := hC.trichotomy z hz
  rcases htri with ⟨hcases, hzeroPositive, hzeroNegative, hpositiveNegative⟩
  constructor
  · rcases hcases with hzero | hpositive | hnegative
    · exact Or.inl hzero
    · obtain ⟨w, hwR, hw0, hsq⟩ :=
        (maximalOrderedSubfield_positive_isSquare s hs).1 z hpositive
      exact Or.inr (Or.inl ⟨w, hwR, hw0, hsq.symm⟩)
    · obtain ⟨w, hwR, hw0, hsq⟩ :=
        (maximalOrderedSubfield_positive_isSquare s hs).1 (-z) hnegative
      exact Or.inr (Or.inr ⟨w, hwR, hw0, hsq.symm⟩)
  constructor
  · rintro ⟨hzero, w, hwR, hw0, hsq⟩
    exact hzeroPositive ⟨hzero, hsq ▸ hsquareCone w hw0 hwR⟩
  constructor
  · rintro ⟨hzero, w, hwR, hw0, hsq⟩
    exact hzeroNegative ⟨hzero, hsq ▸ hsquareCone w hw0 hwR⟩
  · rintro ⟨⟨w, hwR, hw0, hsq⟩, ⟨v, hvR, hv0, hsq'⟩⟩
    exact hpositiveNegative ⟨hsq ▸ hsquareCone w hw0 hwR,
      hsq' ▸ hsquareCone v hv0 hvR⟩

end Ising2DLambda.FisherZero
