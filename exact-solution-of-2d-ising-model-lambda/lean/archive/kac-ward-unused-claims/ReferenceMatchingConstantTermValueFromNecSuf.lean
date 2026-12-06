import Ising2DLambda.KacWard.ReferenceMatchingConstantTermFromNecSuf

namespace Ising2DLambda.KacWard

theorem referenceMatching_constantTerm_from_necSuf {L : ℕ} (z : Qbar) (hz : z ^ (4 : ℕ) = -1)
    (s : SpinStructure) :
    matchingSignPolynomial (referenceLongMatching L) *
        ((-1 : Polynomial Qbar) ^ (∅ : Finset (OrientedEdge L × OrientedEdge L)).card *
          (∏ p ∈ matchingOrientedPairs (referenceLongMatching L) \ ∅,
            gaugedLongContribution z s p) *
          (∏ p ∈ (∅ : Finset (OrientedEdge L × OrientedEdge L)),
            gaugedShortContribution z s p)) = 1 :=
  Ising2DLambda.NecSuf.KacWard.reference_term_necSuf Polynomial.C
    (perfectMatchingSign (referenceLongMatching L)) (referenceLongMatching_sign_from_necSuf L)
    _ referenceLongPair (referenceLongPair_injective L) (referenceLongMatching_orientedPairs L)
    (fun p => p.2 = reversal p.1) (fun p => gaugePairWeight z s p.1 p.2)
    (gaugedShortContribution z s) (fun _ => rfl)
    (fun e => referenceLong_gaugePairWeight_from_necSuf z hz s e)

end Ising2DLambda.KacWard
