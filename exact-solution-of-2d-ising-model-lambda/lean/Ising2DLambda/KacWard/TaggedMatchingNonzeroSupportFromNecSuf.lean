/-
「標識付き完全マッチングの非零項には許される対だけが現れる」の具体版が必要十分版の特殊化として
得られることの導出。C = 定数多項式、x = 多項式の変数、長い条件 = 反転対、短い条件 = 同じ始点の相異なる対、
a = 重み、b = 重みとねじれ符号と回転位相の積と取る。
-/
import Ising2DLambda.KacWard.TaggedMatchingNonzeroSupport
import Ising2DLambda.NecSuf.KacWard.TaggedMatchingNonzeroSupport

namespace Ising2DLambda.KacWard

open Finset Ising2DLambda.AlgebraicEigenvalue

theorem taggedMatching_nonzero_support_from_necSuf {L : ℕ} (z : Qbar)
    (s : SpinStructure) (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (hterm :
      (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p) ≠ 0) :
    (∀ p ∈ matchingOrientedPairs D \ t, p.2 = reversal p.1) ∧
      (∀ p ∈ t, orientedSource p.2 = orientedSource p.1 ∧ p.2 ≠ p.1) :=
  Ising2DLambda.NecSuf.KacWard.taggedProduct_nonzero_support (Polynomial.C : Qbar →+* _)
    Polynomial.X (matchingOrientedPairs D) t
    (fun p => p.2 = reversal p.1)
    (fun p => orientedSource p.2 = orientedSource p.1 ∧ p.2 ≠ p.1)
    (fun p => gaugePairWeight z s p.1 p.2)
    (fun p => gaugePairWeight z s p.1 p.2 *
      ((twistSign s p.2 : Qbar) * rotationPhase z (reversal p.1) p.2)) hterm

theorem taggedMatching_nonzero_term_support_from_necSuf {L : ℕ} (z : Qbar) (s : SpinStructure)
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0) :
    (∀ p ∈ matchingOrientedPairs D \ t, p.2 = reversal p.1) ∧
      (∀ p ∈ t, orientedSource p.2 = orientedSource p.1 ∧ p.2 ≠ p.1) :=
  Ising2DLambda.NecSuf.KacWard.taggedTerm_nonzero_support (Polynomial.C : Qbar →+* _)
    Polynomial.X (matchingSignPolynomial D) ((-1 : Polynomial Qbar) ^ t.card)
    (matchingOrientedPairs D) t
    (fun p => p.2 = reversal p.1)
    (fun p => orientedSource p.2 = orientedSource p.1 ∧ p.2 ≠ p.1)
    (fun p => gaugePairWeight z s p.1 p.2)
    (fun p => gaugePairWeight z s p.1 p.2 *
      ((twistSign s p.2 : Qbar) * rotationPhase z (reversal p.1) p.2)) hterm

end Ising2DLambda.KacWard
