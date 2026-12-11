import Ising2DLambda.AlgebraicEigenvalue.BlockDiagonalDeterminantProduct

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue

/-- 有限の塊の写像、異なる塊の間の成分が零であること、行列式の同定だけを使う。
各塊の添字集合の線型順序は、全体の順序の制限である。 -/
theorem fourier_block_fiber_determinant_bridge
    {J K : Type*} [Fintype J] [LinearOrder J] [Fintype K] [LinearOrder K]
    (D : Polynomial Qbar) (T : Matrix J J (Polynomial Qbar)) (block : J → K)
    (hD : D = qbarPolynomialDeterminant T)
    (hoff : ∀ i j, block i ≠ block j → T i j = 0) :
    D = ∏ k : K,
      qbarPolynomialDeterminant (fun i j : {v : J // block v = k} => T i.1 j.1) := by
  calc
    D = qbarPolynomialDeterminant T := hD
    _ = ∏ k : K,
        qbarPolynomialDeterminant (fun i j : {v : J // block v = k} => T i.1 j.1) :=
      blockDiagonal_det_eq_prod_fiber_dets block T hoff

end Ising2DLambda.KacWard
