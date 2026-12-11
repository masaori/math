/-
具体版が必要十分版の特殊化として得られることの導出。

`claim_local_pairing_matching_term_nonzero` を、必要十分版 `labelled_term_ne_zero` を
C = 定数多項式・x = 変数・局所対のマッチングの昇順対・短い印の対・完全マッチングの符号・
二つの寄与の重みへ適用して得る。標識ごとの条件、重みと短い対の係数が零でないこと、符号が ±1 であることは
本文が引く主張の具体版が与える。
-/
import Ising2DLambda.KacWard.TaggedMatchingTermNonzero
import Ising2DLambda.NecSuf.KacWard.TaggedMatchingTermNonzero

namespace Ising2DLambda.KacWard

open Finset Polynomial Ising2DLambda.AlgebraicEigenvalue
open Ising2DLambda.PartitionPolynomial

theorem localPairingMatching_term_nonzero_from_necSuf {L : ℕ} [NeZero L]
    (z : Qbar) (hz : z ^ (4 : ℕ) = -1) (s : SpinStructure)
    (P : Finset (Edge L)) (κ : OrientedEdge L → OrientedEdge L)
    (hlocalSelected : ∀ h, h.1 ∈ P → (κ h).1 ∈ P)
    (hlocalInvolutive : ∀ h, h.1 ∈ P → κ (κ h) = h)
    (hlocalNe : ∀ h, h.1 ∈ P → κ h ≠ h)
    (hlocalSource : ∀ h, h.1 ∈ P → orientedSource (κ h) = orientedSource h) :
    let D := localPairingMatching P κ hlocalSelected hlocalInvolutive hlocalNe
    let t := localPairingMatchingShortPairs P D
    matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0 := by
  classical
  dsimp only
  let D := localPairingMatching P κ hlocalSelected hlocalInvolutive hlocalNe
  let t := localPairingMatchingShortPairs P D
  obtain ⟨_, hshort, hlong⟩ :=
    localPairingMatching_label_support P κ hlocalSelected hlocalInvolutive
      hlocalNe hlocalSource
  exact Ising2DLambda.NecSuf.KacWard.labelled_term_ne_zero (Polynomial.C : Qbar →+* _)
    Polynomial.C_injective Polynomial.X X_ne_zero (matchingOrientedPairs D) t
    (fun p => p.2 = reversal p.1)
    (fun p => orientedSource p.2 = orientedSource p.1 ∧ p.2 ≠ p.1)
    (fun p => gaugePairWeight z s p.1 p.2)
    (fun p => gaugePairWeight z s p.1 p.2 *
      ((twistSign s p.2 : Qbar) * rotationPhase z (reversal p.1) p.2))
    (perfectMatchingSign D)
    (fun p hp => (hlong p hp).1)
    (fun p hp => ⟨(hshort p hp).2.2.1, (hshort p hp).2.2.2⟩)
    (fun p => gaugePairWeight_ne_zero z hz s p.1 p.2)
    (fun p hp => by
      simpa only [mul_assoc] using
        shortPairCoefficient_ne_zero z hz s p.1 p.2 hp.1.symm hp.2.symm)
    (perfectMatchingSign_eq_one_or_neg_one D)

end Ising2DLambda.KacWard
