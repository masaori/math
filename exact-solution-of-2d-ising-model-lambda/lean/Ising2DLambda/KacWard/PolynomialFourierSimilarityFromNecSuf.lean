/-
具体版が必要十分版の特殊化として得られることの導出。

Kac--Ward の遷移行列・ねじれた Fourier 行列・モードのブロック行列・Fourier 行列の右逆を、
それぞれ定数多項式の行列へ送って必要十分版 `polynomial_fourier_similarity_necSuf` に渡す。
絡み合いの関係と右逆の関係は、定数多項式を与える写像が行列の積を保つことで多項式の行列へ移す。
-/
import Ising2DLambda.KacWard.PolynomialFourierSimilarity
import Ising2DLambda.NecSuf.KacWard.PolynomialFourierSimilarity

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue

/-- `claim_polynomial_fourier_similarity` を必要十分版から導く。 -/
theorem polynomial_fourier_similarity_from_necSuf {L : ℕ} [NeZero L]
    (z : Qbar) (s : SpinStructure)
    (κ : OrientedEdge L ≃ {m // m ∈ fourierModeIndexSet L s}) :
    kacWardPolynomialMatrix (kacWardTransitionMatrix L z s) =
      (twistedFourierMatrix s κ).map Polynomial.C *
        (1 - (Polynomial.X : QbarPoly) • (modeBlockMatrix z s κ).map Polynomial.C) *
          (twistedFourierInverseCandidate s κ).map Polynomial.C := by
  let M := kacWardTransitionMatrix L z s
  let F := twistedFourierMatrix s κ
  let B := modeBlockMatrix z s κ
  let G := twistedFourierInverseCandidate s κ
  have hMF : M * F = F * B := transition_fourier_intertwining z s κ
  have hFG : F * G = 1 := twistedFourier_rightInverse s κ
  have hMFP : M.map Polynomial.C * F.map Polynomial.C =
      F.map Polynomial.C * B.map Polynomial.C := by
    simpa only [Matrix.map_mul] using
      congrArg (fun A : Matrix (OrientedEdge L) (OrientedEdge L) Qbar => A.map Polynomial.C) hMF
  have hFGP : F.map Polynomial.C * G.map Polynomial.C = 1 := by
    simpa [Matrix.map_mul] using
      congrArg (fun A : Matrix (OrientedEdge L) (OrientedEdge L) Qbar => A.map Polynomial.C) hFG
  exact Ising2DLambda.NecSuf.KacWard.polynomial_fourier_similarity_necSuf
    (M.map Polynomial.C) (F.map Polynomial.C) (B.map Polynomial.C) (G.map Polynomial.C)
    (Polynomial.X : QbarPoly) hMFP hFGP

end Ising2DLambda.KacWard
