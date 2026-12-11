import Ising2DLambda.AlgebraicEigenvalue.QbarPolynomialDeterminantMathlibFromNecSuf
import Ising2DLambda.KacWard.FourierModePairIndex
import Ising2DLambda.KacWard.FourierSimilarityPreservesDeterminant
import Ising2DLambda.AlgebraicEigenvalue.BlockDiagonalDeterminantProduct
import Ising2DLambda.NecSuf.KacWard.FourierBlockFiberDeterminantProduct

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue

/- claim_fourier_block_fiber_determinant_product: specialize the same two-step
   argument to the actual Fourier mode map and polynomial matrix. -/
theorem fourier_block_fiber_determinant_product_from_necSuf {L : ℕ} [NeZero L]
    (z : Qbar) (s : SpinStructure)
    (κ : OrientedEdge L ≃ {m // m ∈ fourierModeIndexSet L s}) :
    kacWardDeterminant (kacWardTransitionMatrix L z s) =
      ∏ m : FourierModePair L s,
        qbarPolynomialDeterminant (fun i j :
          {e : OrientedEdge L // fourierModeBlockIndex s κ e = m} =>
            (1 - (Polynomial.X : QbarPoly) •
              (modeBlockMatrix z s κ).map Polynomial.C) i.1 j.1) := by
  classical
  let T : Matrix (OrientedEdge L) (OrientedEdge L) QbarPoly :=
    1 - (Polynomial.X : QbarPoly) •
      (modeBlockMatrix z s κ).map Polynomial.C
  have hD : kacWardDeterminant (kacWardTransitionMatrix L z s) = Matrix.det T :=
    (fourier_similarity_preserves_determinant z s κ).trans (qbarPolynomialDeterminant_eq_mathlib T)
  have hoff : ∀ i j : OrientedEdge L,
      fourierModeBlockIndex s κ i ≠ fourierModeBlockIndex s κ j → T i j = 0 := by
    intro i j hij
    exact fourierModeBlock_off_fiber_zero z s κ i j hij
  simp only [qbarPolynomialDeterminant_eq_mathlib]
  exact NecSuf.KacWard.fourier_block_fiber_determinant_product_necSuf
    (kacWardDeterminant (kacWardTransitionMatrix L z s)) T
    (fourierModeBlockIndex s κ) hD hoff
    (fun h => by
      rw [← qbarPolynomialDeterminant_eq_mathlib T,
        blockDiagonal_det_eq_prod_fiber_dets (fourierModeBlockIndex s κ) T h]
      exact Finset.prod_congr rfl fun k _ => qbarPolynomialDeterminant_eq_mathlib _)

end Ising2DLambda.KacWard
