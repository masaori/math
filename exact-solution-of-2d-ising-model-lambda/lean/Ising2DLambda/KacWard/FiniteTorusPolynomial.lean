import Ising2DLambda.KacWard.SignedEvenSubgraphSectorSum

namespace Ising2DLambda.KacWard

open Finset Ising2DLambda.FisherZero Ising2DLambda.PartitionPolynomial

/-- `∑_{a=0}^1 (-1)^{ac} = 2[c=0]`。 -/
theorem sum_neg_one_pow_mul_sector (c : Fin 2) :
    (∑ a : Fin 2, (-1 : Polynomial ℤ) ^ (a.val * c.val)) = if c = 0 then 2 else 0 := by
  rw [Fin.sum_univ_two]
  fin_cases c <;> norm_num

/-- `claim_finite_torus_polynomial` の証明の符号係数の四項和 `∑_{(a,b)} (-1)^{(1+a)c+(1+b)d+cd} = 4[c=0][d=0]`。 -/
theorem coefficient_sum (sector : Fin 2 × Fin 2) :
    (∑ spin : Fin 2 × Fin 2,
      signedEvenSubgraphCoefficient spin.1 spin.2 sector) =
        if sector = (0, 0) then 4 else 0 := by
  rcases sector with ⟨c, d⟩
  have hsplit (a b : Fin 2) : signedEvenSubgraphCoefficient a b (c, d) =
      (-1 : Polynomial ℤ) ^ (c.val + d.val + c.val * d.val) *
        ((-1 : Polynomial ℤ) ^ (a.val * c.val) * (-1 : Polynomial ℤ) ^ (b.val * d.val)) := by
    unfold signedEvenSubgraphCoefficient
    rw [← pow_add, ← pow_add]
    congr 1
    ring
  calc
    (∑ spin : Fin 2 × Fin 2, signedEvenSubgraphCoefficient spin.1 spin.2 (c, d))
        = (-1 : Polynomial ℤ) ^ (c.val + d.val + c.val * d.val) *
            ((∑ a : Fin 2, (-1 : Polynomial ℤ) ^ (a.val * c.val)) *
              (∑ b : Fin 2, (-1 : Polynomial ℤ) ^ (b.val * d.val))) := by
          -- 整数の指数法則と有限和の分配則
          rw [Fintype.sum_prod_type, Finset.sum_mul_sum, Finset.mul_sum]
          refine Finset.sum_congr rfl (fun a _ => ?_)
          rw [Finset.mul_sum]
          exact Finset.sum_congr rfl (fun b _ => hsplit a b)
    _ = (-1 : Polynomial ℤ) ^ (c.val + d.val + c.val * d.val) *
          ((if c = 0 then 2 else 0) * (if d = 0 then 2 else 0)) := by
          -- `∑_a (-1)^{ac} = 2[c=0]`、`∑_b (-1)^{bd} = 2[d=0]`
          rw [sum_neg_one_pow_mul_sector c, sum_neg_one_pow_mul_sector d]
    _ = if (c, d) = (0, 0) then 4 else 0 := by
          -- `[c=0][d=0] ≠ 0` なら `c=d=0` で符号は一
          by_cases hc : c = 0 <;> by_cases hd : d = 0 <;> simp [hc, hd]
          norm_num

/-- Four signed sector polynomials add to twice the partition polynomial. -/
theorem finiteTorusPolynomial (L : ℕ) [NeZero L] :
    (∑ spin : Fin 2 × Fin 2,
      signedEvenSubgraphPolynomial L spin.1 spin.2) =
        2 * partitionPolynomial L := by
  classical
  calc
    (∑ spin : Fin 2 × Fin 2,
        signedEvenSubgraphPolynomial L spin.1 spin.2)
        = ∑ spin : Fin 2 × Fin 2, ∑ sector : Fin 2 × Fin 2,
            signedEvenSubgraphCoefficient spin.1 spin.2 sector *
              sectorGeneratingPolynomial L sector := by
                apply Finset.sum_congr rfl
                intro spin _
                exact signedEvenSubgraphPolynomial_eq_sectorSum L spin.1 spin.2
    _ = ∑ sector : Fin 2 × Fin 2, ∑ spin : Fin 2 × Fin 2,
          signedEvenSubgraphCoefficient spin.1 spin.2 sector *
            sectorGeneratingPolynomial L sector := Finset.sum_comm
    _ = ∑ sector : Fin 2 × Fin 2,
          (∑ spin : Fin 2 × Fin 2,
            signedEvenSubgraphCoefficient spin.1 spin.2 sector) *
              sectorGeneratingPolynomial L sector := by
                apply Finset.sum_congr rfl
                intro sector _
                rw [Finset.sum_mul]
    _ = 4 * sectorGeneratingPolynomial L (0, 0) := by
          simp [coefficient_sum]
    _ = 2 * partitionPolynomial L := by
          rw [partitionPolynomial_eq_two_mul_trivialSectorGeneratingPolynomial]
          ring

end Ising2DLambda.KacWard
