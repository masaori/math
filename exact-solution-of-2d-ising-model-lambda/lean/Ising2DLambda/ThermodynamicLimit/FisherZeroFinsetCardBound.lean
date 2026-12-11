/-
章「熱力学極限」の「有限格子の Fisher 零点の有限部分集合の個数は 2L^2 を超えない」
（`claim_fisher_zero_finset_card_bound`）の具体版。

前半の三つの定理は、本文で前に置いた主張「持ち上げた分配多項式は零でなく、係数は 2L^2 より上の番号で零である」
（`claim_partition_polynomial_qbar_lift_nonzero_coeff_bound`）の具体版で、本文の主張と同じくこのファイルの主張が引く。

  人手証明                                                          このファイル
  （前の主張）ac_k(Ẑ_L^F) = Ω_L(k) (k ≤ 2L^2) / 0 (2L^2 < k)        `integerPolynomialQbarLift_partitionPolynomial_coeff`
  （前の主張）Ẑ_L^F ≠ 0（零なら Ω_L(m) = 0、総和 2^{L^2} = 0 で矛盾）  `integerPolynomialQbarLift_partitionPolynomial_ne_zero`
  （前の主張）2L^2 < k なら ac_k(Ẑ_L^F) = 0                         `integerPolynomialQbarLift_partitionPolynomial_coeff_eq_zero_of_lt`
  第 1・第 2 の仮定: Ẑ_L^F ≠ 0 と 2L^2 < k なら ac_k(Ẑ_L^F) = 0      前の主張の 2 つめと 3 つめの定理
  第 3 の仮定: w ∈ S ⊂ F_L なら aev_w(Ẑ_L^F) = Ev^F_w(Z_L) = 0        `fisherZeroSet_finset_card_le` の中の `hroot`
  `claim_qbar_distinct_roots_card_bound` を当てる                     `qbarDistinctRootsCardLe`

住処: Qbar。実数体・複素数体は現れない。
-/
import Ising2DLambda.ThermodynamicLimit.IntegerPolynomialQbarLiftEvaluation
import Ising2DLambda.AlgebraicEigenvalue.QbarDistinctRootsCardBound
import Ising2DLambda.PartitionPolynomial.CoefficientRepresentation
import Ising2DLambda.PartitionPolynomial.CoefficientSum

namespace Ising2DLambda.ThermodynamicLimit

open Ising2DLambda.AlgebraicEigenvalue Ising2DLambda.FisherZero Ising2DLambda.PartitionPolynomial

variable (L : ℕ) [NeZero L]

/-- 前の主張の 1 つめ: `ac_k(Ẑ_L^F) = Ω_L(k)`（`k ≤ 2L^2`）、`0`（`2L^2 < k`）。
人手証明の一続きの二段（係数表示、持ち上げの定義を `n = 2L^2`、`a_m = Ω_L(m)` として読む）。 -/
theorem integerPolynomialQbarLift_partitionPolynomial_coeff (k : ℕ) :
    (integerPolynomialQbarLift (partitionPolynomial L)).coeff k
      = if k ≤ 2 * L ^ 2 then (((PartitionPolynomial.multiplicity L k : ℕ) : ℤ) : Qbar) else 0 := by
  calc (integerPolynomialQbarLift (partitionPolynomial L)).coeff k
      -- 第 1 の等号（`claim_coefficient_representation`）。
      = (integerPolynomialQbarLift
          (∑ m ∈ Finset.range (2 * L ^ 2 + 1),
            Polynomial.C (PartitionPolynomial.multiplicity L m : ℤ) * Polynomial.X ^ m)).coeff k := by
        rw [partitionPolynomial_eq_sum_multiplicity]
    -- 第 2 の等号（`def_integer_polynomial_qbar_lift` を n = 2L^2、a_m = Ω_L(m) として読む）。
    _ = if k ≤ 2 * L ^ 2 then (((PartitionPolynomial.multiplicity L k : ℕ) : ℤ) : Qbar) else 0 :=
        integerPolynomialQbarLift_coeff_of_sum (2 * L ^ 2)
          (fun m => (PartitionPolynomial.multiplicity L m : ℤ)) k

/-- 前の主張の 2 つめ: `Ẑ_L^F ≠ 0`。零なら `m ≤ 2L^2` で `Ω_L(m) = 0`、総和 `2^{L^2} = 0` となって矛盾。 -/
theorem integerPolynomialQbarLift_partitionPolynomial_ne_zero :
    integerPolynomialQbarLift (partitionPolynomial L) ≠ 0 := by
  intro hzero
  -- 第 1 の鎖: Ω_L(m) = ac_m(Ẑ_L^F) = ac_m(0) = 0（m ≤ 2L^2）。
  have hmult : ∀ m ∈ Finset.range (2 * L ^ 2 + 1), PartitionPolynomial.multiplicity L m = 0 := by
    intro m hm
    have hle : m ≤ 2 * L ^ 2 := Nat.lt_succ_iff.mp (Finset.mem_range.mp hm)
    have hchain : (((PartitionPolynomial.multiplicity L m : ℕ) : ℤ) : Qbar) = 0 := by
      calc (((PartitionPolynomial.multiplicity L m : ℕ) : ℤ) : Qbar)
          -- 上の 1 つめの上の場合（m ≤ 2L^2）。
          = (integerPolynomialQbarLift (partitionPolynomial L)).coeff m := by
            rw [integerPolynomialQbarLift_partitionPolynomial_coeff, if_pos hle]
        -- Ẑ_L^F = 0。
        _ = (0 : QbarPoly).coeff m := by rw [hzero]
        -- 零元はすべての係数が零の族（`def_qbar_polynomial_ring`）。
        _ = 0 := Polynomial.coeff_zero m
    exact_mod_cast hchain
  -- 第 2 の鎖: 2^{L^2} = Σ Ω_L(m) = Σ 0 = 0。
  have hsum : (2 : ℕ) ^ L ^ 2 = 0 := by
    calc (2 : ℕ) ^ L ^ 2
        = ∑ m ∈ Finset.range (2 * L ^ 2 + 1), PartitionPolynomial.multiplicity L m :=
          (multiplicity_sum_eq_two_pow L).symm
      _ = ∑ m ∈ Finset.range (2 * L ^ 2 + 1), (0 : ℕ) :=
          Finset.sum_congr rfl hmult
      _ = 0 := Finset.sum_const_zero
  exact (pow_ne_zero _ (by norm_num : (2 : ℕ) ≠ 0)) hsum

/-- 前の主張の 3 つめ: `2L^2 < k` なら `ac_k(Ẑ_L^F) = 0`（1 つめの下の場合）。 -/
theorem integerPolynomialQbarLift_partitionPolynomial_coeff_eq_zero_of_lt (k : ℕ)
    (hk : 2 * L ^ 2 < k) :
    (integerPolynomialQbarLift (partitionPolynomial L)).coeff k = 0 := by
  rw [integerPolynomialQbarLift_partitionPolynomial_coeff, if_neg (not_le.mpr hk)]

/-- 主張そのもの: `F_L` の有限部分集合 `S` について `|S| ≤ 2L^2`。 -/
theorem fisherZeroSet_finset_card_le (S : Finset Qbar) (hS : ∀ w ∈ S, w ∈ FisherZeroSet L) :
    S.card ≤ 2 * L ^ 2 := by
  -- 第 3 の仮定: w ∈ S なら aev_w(Ẑ_L^F) = Ev^F_w(Z_L) = 0。
  have hroot : ∀ w ∈ S, qbarPolyEval w (integerPolynomialQbarLift (partitionPolynomial L)) = 0 := by
    intro w hw
    calc qbarPolyEval w (integerPolynomialQbarLift (partitionPolynomial L))
        = qbarPolynomialEval w (partitionPolynomial L) :=
          qbarPolyEval_integerPolynomialQbarLift w (partitionPolynomial L)
      _ = 0 := (mem_fisherZero).mp (hS w hw)
  exact qbarDistinctRootsCardLe (integerPolynomialQbarLift (partitionPolynomial L)) S (2 * L ^ 2)
    (integerPolynomialQbarLift_partitionPolynomial_ne_zero L)
    (fun k hk => integerPolynomialQbarLift_partitionPolynomial_coeff_eq_zero_of_lt L k hk)
    hroot

end Ising2DLambda.ThermodynamicLimit
