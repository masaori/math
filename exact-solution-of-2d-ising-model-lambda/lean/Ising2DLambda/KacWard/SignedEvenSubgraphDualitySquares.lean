import Ising2DLambda.KacWard.SignedEvenSubgraphDualityPolynomiality
import Ising2DLambda.KacWard.DispersionKwDuality
import Ising2DLambda.KacWard.DispersionModeProduct
import Ising2DLambda.KacWard.DeterminantSignedEvenSubgraphSquare
import Ising2DLambda.KacWard.TwistedModeCard

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue

/-- The mode pairs have the cardinality used in the third line of the human proof:
`|U_a × W_b| = N`（`claim_twisted_mode_sets_card`）。 -/
theorem fourierModePair_card_eq (L : ℕ) [NeZero L] (s : SpinStructure) :
    Fintype.card (FourierModePair L s) = L ^ 2 := by
  classical
  have hL : 0 < L := Nat.pos_of_ne_zero (NeZero.ne L)
  -- 本文: `claim_twisted_mode_sets_card` による `|U_a| = |W_b| = L`
  obtain ⟨hh0, hh1, hv0, hv1⟩ := twistedModeSets_ncard L hL
  have hUcard : (horizontalTwistedModes L s).ncard = L := by
    rcases s with ⟨a, b⟩
    cases a <;> cases b
    · exact hh0
    · exact hh0
    · exact hh1
    · exact hh1
  have hWcard : (verticalTwistedModes L s).ncard = L := by
    rcases s with ⟨a, b⟩
    cases a <;> cases b
    · exact hv0
    · exact hv1
    · exact hv0
    · exact hv1
  rw [← Nat.card_eq_fintype_card]
  change Nat.card {p : Qbar × Qbar //
    p ∈ horizontalTwistedModes L s ×ˢ verticalTwistedModes L s} = L ^ 2
  rw [Nat.card_coe_set_eq, Set.ncard_prod, hUcard, hWcard]
  ring

/-- `1 + x ≠ 0` in `Qbar(x)`. -/
theorem onePlusX_ratFunc_ne_zero : (1 + RatFunc.X : RatFunc Qbar) ≠ 0 := by
  have h : (1 + Polynomial.X : QbarPoly) ≠ 0 := by
    intro h
    have := congrArg (fun p : QbarPoly => p.coeff 1) h
    simp [Polynomial.coeff_one] at this
  rw [← RatFunc.algebraMap_X, ← map_one (algebraMap QbarPoly (RatFunc Qbar)), ← map_add]
  exact (map_ne_zero_iff _ (RatFunc.algebraMap_injective Qbar)).mpr h

/-- 本文の一つ目の式鎖: 分母を払った多項式を有理関数体 `Qbar(x)` へ送ると `(1+x)^n p(KW(x))` である。 -/
theorem dualityDenominatorCleared_ratFunc (n : ℕ) (p : QbarPoly) (hn : p.natDegree ≤ n) :
    algebraMap QbarPoly (RatFunc Qbar) (dualityDenominatorCleared n p) =
      (1 + RatFunc.X) ^ n *
        p.eval₂ RatFunc.C ((1 - RatFunc.X) / (1 + RatFunc.X) : RatFunc Qbar) := by
  have hX : (1 + RatFunc.X : RatFunc Qbar) ≠ 0 := onePlusX_ratFunc_ne_zero
  rw [dualityDenominatorCleared, map_sum, Polynomial.eval₂_eq_sum_range' RatFunc.C (Nat.lt_succ_of_le hn),
    Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j hj
  have hjle : j ≤ n := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
  have hpow : (1 + RatFunc.X : RatFunc Qbar) ^ n =
      (1 + RatFunc.X) ^ (n - j) * (1 + RatFunc.X) ^ j := by
    rw [← pow_add, Nat.sub_add_cancel hjle]
  simp only [map_mul, map_pow, map_sub, map_add, map_one, RatFunc.algebraMap_X,
    RatFunc.algebraMap_C, Polynomial.smul_eq_C_mul, RatFunc.algebraMap_eq_C]
  rw [hpow, div_pow]
  field_simp

/-- The square identity for the actual signed subgraph polynomial, before
extracting the sign. 本文の式鎖を有理関数体 `Qbar(x)` で辿り、多項式環から有理関数体への
埋め込みの単射性で `Qbar[X]` の等式へ戻す。 -/
theorem signedEvenSubgraphDuality_squares (L : ℕ) [NeZero L]
    (z : Qbar) (hz : z ^ 4 = -1) (s : SpinStructure) :
    (signedEvenSubgraphDualityCleared L (spinComponentFin s.1)
      (spinComponentFin s.2)) ^ 2 =
      (2 ^ (L ^ 2) *
        (signedEvenSubgraphPolynomial L (spinComponentFin s.1)
          (spinComponentFin s.2)).map (Int.castRingHom Qbar)) ^ 2 := by
  classical
  let ι := algebraMap QbarPoly (RatFunc Qbar)
  let KW : RatFunc Qbar := (1 - RatFunc.X) / (1 + RatFunc.X)
  let q : QbarPoly :=
    (signedEvenSubgraphPolynomial L (spinComponentFin s.1)
      (spinComponentFin s.2)).map (Int.castRingHom Qbar)
  let d : QbarPoly := kacWardDeterminant (kacWardTransitionMatrix L z s)
  have hX : (1 + RatFunc.X : RatFunc Qbar) ≠ 0 := onePlusX_ratFunc_ne_zero
  -- 本文: `F_L^{a,b} ∈ Qbar[x]` の式鎖
  have hF : ι (signedEvenSubgraphDualityCleared L (spinComponentFin s.1) (spinComponentFin s.2)) =
      (1 + RatFunc.X) ^ (2 * L ^ 2) * q.eval₂ RatFunc.C KW :=
    dualityDenominatorCleared_ratFunc (2 * L ^ 2) q
      (Polynomial.natDegree_map_le.trans (signedEvenSubgraphPolynomial_natDegree_le L _ _))
  -- `claim_determinant_signed_even_subgraph_square`
  have hsq : d = q ^ 2 := kacWardDeterminant_eq_signedEvenSubgraphPolynomial_sq z hz s
  -- `claim_dispersion_mode_product`
  have hmode : d = ∏ m : FourierModePair L s, dispersionPolynomial m.1.1 m.1.2 :=
    dispersion_mode_product z hz s
  -- `claim_twisted_mode_sets_card`
  have hcard : Fintype.card (FourierModePair L s) = L ^ 2 := fourierModePair_card_eq L s
  -- `claim_dispersion_kw_duality`
  have hfac : ∀ m : FourierModePair L s,
      (1 + RatFunc.X) ^ 4 * (dispersionPolynomial m.1.1 m.1.2).eval₂ RatFunc.C KW =
        4 * ι (dispersionPolynomial m.1.1 m.1.2) := by
    intro m
    have h := dispersion_kw_duality RatFunc.X (RatFunc.C m.1.1) (RatFunc.C m.1.2) hX
    simp only [dispersionPolynomial, map_sub, map_add, map_mul, map_pow, map_one,
      Polynomial.eval₂_sub, Polynomial.eval₂_add, Polynomial.eval₂_mul, Polynomial.eval₂_pow,
      Polynomial.eval₂_one, Polynomial.eval₂_ofNat, Polynomial.eval₂_X, Polynomial.eval₂_C, RatFunc.algebraMap_X, RatFunc.algebraMap_C,
      RatFunc.algebraMap_eq_C, map_inv₀, KW, ι]
    exact h
  apply RatFunc.algebraMap_injective Qbar
  change ι (_ ^ 2) = ι ((2 ^ (L ^ 2) * q) ^ 2)
  calc
    ι (signedEvenSubgraphDualityCleared L (spinComponentFin s.1) (spinComponentFin s.2) ^ 2)
        = ((1 + RatFunc.X) ^ (2 * L ^ 2) * q.eval₂ RatFunc.C KW) ^ 2 := by
          rw [map_pow, hF]
    _ = (1 + RatFunc.X) ^ (4 * L ^ 2) * d.eval₂ RatFunc.C KW := by
          rw [hsq, Polynomial.eval₂_pow]
          ring
    _ = (1 + RatFunc.X) ^ (4 * L ^ 2) *
          ∏ m : FourierModePair L s, (dispersionPolynomial m.1.1 m.1.2).eval₂ RatFunc.C KW := by
          rw [hmode, Polynomial.eval₂_finset_prod]
    _ = ∏ m : FourierModePair L s,
          (1 + RatFunc.X) ^ 4 * (dispersionPolynomial m.1.1 m.1.2).eval₂ RatFunc.C KW := by
          rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, hcard, ← pow_mul,
            mul_comm 4 (L ^ 2)]
    _ = ∏ m : FourierModePair L s, 4 * ι (dispersionPolynomial m.1.1 m.1.2) := by
          exact Finset.prod_congr rfl (fun m _ => hfac m)
    _ = 4 ^ (L ^ 2) * ι d := by
          rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, hcard, hmode, map_prod]
    _ = ι ((2 ^ (L ^ 2) * q) ^ 2) := by
          rw [hsq]
          simp only [map_pow, map_mul, map_ofNat]
          rw [show (4 : RatFunc Qbar) ^ (L ^ 2) = (2 ^ (L ^ 2)) ^ 2 by
            rw [← pow_mul, mul_comm, pow_mul]; norm_num]
          ring

end Ising2DLambda.KacWard
