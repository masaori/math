/-
主張「ブロック対角行列の行列式は小行列式の積である」（`claim_block_diagonal_determinant_product`）の具体版。

本文の三行目は `claim_polynomial_product_of_sums` を選択集合 `Perm(𝒥_k)` で使う。その具体版
`polynomial_prod_sum_fibers` を引く。必要十分版の定義・定理は使わない。住処は Qbar。
-/
import Ising2DLambda.AlgebraicEigenvalue.BlockDiagonalTermFactorization
import Ising2DLambda.AlgebraicEigenvalue.QbarPolynomialProductSum

namespace Ising2DLambda.AlgebraicEigenvalue

open Finset


/-- A block diagonal polynomial matrix has the product of the determinants
    of its restrictions to all fibers, including empty fibers. -/
theorem blockDiagonal_det_eq_prod_fiber_dets
    {J K : Type*} [Fintype J] [LinearOrder J] [Fintype K] [LinearOrder K]
    (block : J → K) (B : Matrix J J (Polynomial Qbar))
    (hoff : ∀ i j, block i ≠ block j → B i j = 0) :
    Matrix.det B = ∏ k : K,
      Matrix.det (fun i j : {v : J // block v = k} => B i.1 j.1) := by
  classical
  let weight (k : K) (τ : Equiv.Perm {v : J // block v = k}) : Polynomial Qbar :=
    Polynomial.C (((Equiv.Perm.sign τ : ℤ) : Qbar)) *
      ∏ i : {v : J // block v = k}, B i.1 (τ i).1
  calc
    Matrix.det B =
        ∑ parts : (∀ k : K, Equiv.Perm {v : J // block v = k}),
          Polynomial.C (((Equiv.Perm.sign
            ((blockPreservingPermutationEquiv block).symm parts).1 : ℤ) : Qbar)) *
            ∏ i : J, B i (((blockPreservingPermutationEquiv block).symm parts).1 i) :=
      blockDiagonal_det_eq_sum_fiber_permutation_families block B hoff
    _ = ∑ parts : (∀ k : K, Equiv.Perm {v : J // block v = k}),
          ∏ k : K, weight k (parts k) := by
      refine Finset.sum_congr rfl ?_
      intro parts _
      simpa only [weight] using
        blockDiagonal_term_eq_prod_fiber_terms block B parts
    _ = ∏ k : K, ∑ τ : Equiv.Perm {v : J // block v = k}, weight k τ :=
      (polynomial_prod_sum_fibers weight).symm
    _ = ∏ k : K, Matrix.det (fun i j : {v : J // block v = k} => B i.1 j.1) := by
      refine Finset.prod_congr rfl ?_
      intro k _
      calc
        (∑ τ : Equiv.Perm {v : J // block v = k}, weight k τ) =
            ∑ τ : Equiv.Perm {v : J // block v = k},
              ((Equiv.Perm.sign τ : ℤ) : Polynomial Qbar) *
                ∏ i : {v : J // block v = k}, B i.1 (τ i).1 := by
          simp only [weight, map_intCast]
        _ = Matrix.det (Matrix.transpose
              (fun i j : {v : J // block v = k} => B i.1 j.1)) := by
          simpa only [Matrix.transpose_apply] using
            (Matrix.det_apply' (Matrix.transpose
              (fun i j : {v : J // block v = k} => B i.1 j.1))).symm
        _ = Matrix.det (fun i j : {v : J // block v = k} => B i.1 j.1) :=
          Matrix.det_transpose _

end Ising2DLambda.AlgebraicEigenvalue
