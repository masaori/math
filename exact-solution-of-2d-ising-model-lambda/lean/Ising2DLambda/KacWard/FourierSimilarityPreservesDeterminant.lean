/- claim_fourier_similarity_preserves_determinant の具体版。 -/
import Ising2DLambda.KacWard.PolynomialFourierSimilarity
import Ising2DLambda.KacWard.GaugedTerminalMatrixDeterminant

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue

theorem fourier_similarity_preserves_determinant {L : ℕ} [NeZero L]
    (z : Qbar) (s : SpinStructure)
    (κ : OrientedEdge L ≃ {m // m ∈ fourierModeIndexSet L s}) :
    kacWardDeterminant (kacWardTransitionMatrix L z s) =
      qbarPolynomialDeterminant (1 - (Polynomial.X : QbarPoly) •
        (modeBlockMatrix z s κ).map Polynomial.C) := by
  classical
  let F := (twistedFourierMatrix s κ).map Polynomial.C
  let G := (twistedFourierInverseCandidate s κ).map Polynomial.C
  let T : Matrix (OrientedEdge L) (OrientedEdge L) QbarPoly :=
    1 - (Polynomial.X : QbarPoly) • (modeBlockMatrix z s κ).map Polynomial.C
  letI : Nonempty (OrientedEdge L) := by
    change Nonempty (Fin (2 * L ^ 2) × Bool)
    exact ⟨(⟨0, by have := NeZero.pos L; positivity⟩, false)⟩
  let det := fun A : Matrix (OrientedEdge L) (OrientedEdge L) QbarPoly =>
    qbarPolynomialDeterminant A
  have hmul (A B : Matrix (OrientedEdge L) (OrientedEdge L) QbarPoly) :
      det (A * B) = det A * det B :=
    qbarPolynomial_det_mul A B
  have hFG : F * G = 1 := by
    simpa [F, G, Matrix.map_mul] using
      congrArg (fun A : Matrix (OrientedEdge L) (OrientedEdge L) Qbar =>
        A.map Polynomial.C) (twistedFourier_rightInverse s κ)
  -- 本文の det(F) det(G) = det(FG) = det(I) = 1。
  have hdetFG : det F * det G = 1 := by
    calc
      det F * det G = det (F * G) := (hmul F G).symm
      _ = det (1 : Matrix (OrientedEdge L) (OrientedEdge L) QbarPoly) := congrArg det hFG
      _ = 1 := polynomialOrientedIdentity_determinant L
  -- 本文の相似等式、二回の乗法性、行列式の積の相殺。
  calc
    kacWardDeterminant (kacWardTransitionMatrix L z s) = det (F * T * G) := by
      rw [kacWardDeterminant_eq_qbarPolynomialDeterminant]
      exact congrArg det (polynomial_fourier_similarity z s κ)
    _ = det (F * T) * det G := hmul (F * T) G
    _ = (det F * det T) * det G := by rw [hmul F T]
    _ = det F * (det T * det G) := mul_assoc _ _ _
    _ = det F * (det G * det T) := congrArg (det F * ·) (mul_comm _ _)
    _ = (det F * det G) * det T := (mul_assoc _ _ _).symm
    _ = 1 * det T := by rw [hdetFG]
    _ = det T := one_mul _

end Ising2DLambda.KacWard
