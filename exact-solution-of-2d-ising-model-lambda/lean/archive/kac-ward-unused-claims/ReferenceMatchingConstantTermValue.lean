import Ising2DLambda.KacWard.ReferenceMatchingConstantTerm

namespace Ising2DLambda.KacWard

/-- 本文の主張。`gaugedPfaffian_taggedMatchingExpansion` の (𝒟₀, ∅) の項は一である。 -/
theorem referenceMatching_constantTerm {L : ℕ} (z : Qbar) (hz : z ^ (4 : ℕ) = -1)
    (s : SpinStructure) :
    matchingSignPolynomial (referenceLongMatching L) *
        ((-1 : Polynomial Qbar) ^ (∅ : Finset (OrientedEdge L × OrientedEdge L)).card *
          (∏ p ∈ matchingOrientedPairs (referenceLongMatching L) \ ∅,
            gaugedLongContribution z s p) *
          (∏ p ∈ (∅ : Finset (OrientedEdge L × OrientedEdge L)),
            gaugedShortContribution z s p)) = 1 := by
  calc
    matchingSignPolynomial (referenceLongMatching L) *
        ((-1 : Polynomial Qbar) ^ (∅ : Finset (OrientedEdge L × OrientedEdge L)).card *
          (∏ p ∈ matchingOrientedPairs (referenceLongMatching L) \ ∅,
            gaugedLongContribution z s p) *
          (∏ p ∈ (∅ : Finset (OrientedEdge L × OrientedEdge L)),
            gaugedShortContribution z s p)) =
        Polynomial.C ((perfectMatchingSign (referenceLongMatching L) : ℤ) : Qbar) *
          ∏ e : Edge L, gaugedLongContribution z s (referenceLongPair e) := by
      rw [card_empty, pow_zero, sdiff_empty, prod_empty, one_mul, mul_one,
        referenceLongMatching_orientedPairs,
        prod_image (fun a _ b _ h => referenceLongPair_injective L h)]
      rfl
    _ = Polynomial.C (((1 : ℤ) : Qbar)) * ∏ _e : Edge L, (1 : Polynomial Qbar) := by
      rw [referenceLongMatching_sign]
      congr 1
      exact Finset.prod_congr rfl fun e _ => referenceLong_longContribution z hz s e
    _ = 1 := by simp

end Ising2DLambda.KacWard
