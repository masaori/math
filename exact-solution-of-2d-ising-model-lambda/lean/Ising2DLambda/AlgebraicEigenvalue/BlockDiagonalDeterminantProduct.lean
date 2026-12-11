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
    qbarPolynomialDeterminant B = ∏ k : K,
      qbarPolynomialDeterminant (fun i j : {v : J // block v = k} => B i.1 j.1) := by
  classical
  let weight (k : K) (τ : Equiv.Perm {v : J // block v = k}) : Polynomial Qbar :=
    Polynomial.C ((qbarPermutationSign τ : ℤ) : Qbar) *
      ∏ i : {v : J // block v = k}, B i.1 (τ i).1
  calc
    qbarPolynomialDeterminant B =
        ∑ parts : (∀ k : K, Equiv.Perm {v : J // block v = k}),
          Polynomial.C ((qbarPermutationSign
            ((blockPreservingPermutationEquiv block).symm parts).1 : ℤ) : Qbar) *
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
    _ = ∏ k : K, qbarPolynomialDeterminant (fun i j : {v : J // block v = k} => B i.1 j.1) := by
      refine Finset.prod_congr rfl ?_
      intro k _
      exact (qbarPolynomial_det_row_expansion
        (fun i j : {v : J // block v = k} => B i.1 j.1)).symm

end Ising2DLambda.AlgebraicEigenvalue
