import Ising2DLambda.KacWard.HighTemperaturePartitionBounds
import Ising2DLambda.NecSuf.KacWard.HighTemperaturePartitionBounds

/-!
具体版 `highTemperaturePartitionBounds`（`claim_high_temperature_partition_bounds`）を、必要十分版から得る導出版。

`K = ℚ`、`E = Qbar`、`φ` は有理数から代数的数への単射、`ι = SpinStructure`（`|𝒮| = 4` は `spinStructures_card`）、
`Q = Q^{·}_L`、`Zf = Z_L`、`t = KW(q)`、`N = 2L²`、`M = L²`、`G^{c,d} = G^{c,d}_L(t)` に特殊化する。
自己双対性は多項式の等式 `signedEvenSubgraphDuality_up_to_sign` を各点で読んだもの（`x = q` での評価と
ℚ → Qbar の単射で戻す段は必要十分版の中で示す）、`Q(t)` の正値性と低温側の下界は
`signedEvenSubgraphPolynomial_rational_sign`・`lowTemperaturePartitionBounds` を任意の `u` へ適用したもので供給する。
-/

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue
open Ising2DLambda.FisherZero
open Ising2DLambda.PartitionPolynomial

theorem highTemperaturePartitionBounds_from_necSuf (data : RealClosedSubfieldData) {L : ℕ}
    [NeZero L] (z : Qbar) (hz4 : z ^ 4 = -1) (q : ℚ) (hq0 : 0 < q) (hq1 : q < 1)
    (hc : 0 < q ^ 2 + 2 * q - 1) :
    signedEvenSubgraphAbsMax L q / 4 ≤ partitionValue L q ∧
      partitionValue L q ≤ 2 * signedEvenSubgraphAbsMax L q := by
  have hqI : q ∈ unitIntervalRationals := ⟨hq0, hq1⟩
  -- claim_kw_dual_preserves_unit_interval
  obtain ⟨⟨ht0, ht1⟩, -⟩ := kwDualTransform_preservesUnitInterval hqI
  set t := kwDualRational q with htdef
  have ht : t = (1 - q) / (1 + q) := by
    rw [htdef, kwDualRational, div_eq_mul_inv]
  -- claim_partition_value_dual_factorization
  have hfac : 2 ^ (L ^ 2) * partitionValue L q =
      (1 + q) ^ (2 * L ^ 2) *
        (intPolynomialEval t (sectorGeneratingPolynomial L (0, 0)) +
          intPolynomialEval t (sectorGeneratingPolynomial L (0, 1)) +
          intPolynomialEval t (sectorGeneratingPolynomial L (1, 0)) +
          intPolynomialEval t (sectorGeneratingPolynomial L (1, 1))) := by
    rw [partitionValue_eq_eval₂]
    exact partitionValueDualFactorization L hqI
  -- claim_low_temperature_trivial_sector_expression
  have htriv : partitionValue L t =
      2 * intPolynomialEval t (sectorGeneratingPolynomial L (0, 0)) := by
    rw [partitionValue_eq_eval₂, ← intPolynomialEval_eq_eval₂,
      partitionPolynomial_eq_two_mul_trivialSectorGeneratingPolynomial]
    simp [intPolynomialEval]
  -- 係数を Qbar へ送った多項式の値
  let QE : Qbar → SpinStructure → Qbar := fun x s =>
    ((signedEvenSubgraphPolynomial L (spinComponentFin s.1) (spinComponentFin s.2)).map
      (Int.castRingHom Qbar)).eval x
  have hQE : ∀ (r : ℚ) (s : SpinStructure),
      QE (Rat.castHom Qbar r) s = Rat.castHom Qbar (signedEvenSubgraphValue L r s) :=
    fun r s => signedEvenSubgraphPolynomial_qbar_eval_rat L s r
  -- claim_signed_even_subgraph_duality_up_to_sign（多項式の等式を各点で読む）
  have hdualE : ∀ s : SpinStructure,
      (∀ x : Qbar, 1 + x ≠ 0 →
        (1 + x) ^ (2 * L ^ 2) * QE ((1 - x) / (1 + x)) s = 2 ^ (L ^ 2) * QE x s) ∨
      (∀ x : Qbar, 1 + x ≠ 0 →
        (1 + x) ^ (2 * L ^ 2) * QE ((1 - x) / (1 + x)) s = -(2 ^ (L ^ 2) * QE x s)) := by
    intro s
    rcases signedEvenSubgraphDuality_up_to_sign L z hz4 s with h | h
    · left
      intro x hx
      have h' := congrArg (fun P : QbarPoly => P.eval x) h
      simp only [Polynomial.eval_mul, Polynomial.eval_pow, Polynomial.eval_ofNat] at h'
      rw [signedEvenSubgraphDualityCleared_eval L _ _ x hx] at h'
      exact h'
    · right
      intro x hx
      have h' := congrArg (fun P : QbarPoly => P.eval x) h
      simp only [Polynomial.eval_neg, Polynomial.eval_mul, Polynomial.eval_pow,
        Polynomial.eval_ofNat] at h'
      rw [signedEvenSubgraphDualityCleared_eval L _ _ x hx] at h'
      exact h'
  exact Ising2DLambda.NecSuf.KacWard.high_temperature_partition_bounds_necSuf
    spinStructure_univ_nonempty spinStructures_card (Rat.castHom Qbar)
    (signedEvenSubgraphValue L) QE (partitionValue L) (2 * L ^ 2) (L ^ 2)
    q t _ _ _ _ hq0 hq1 hc ht ⟨ht0, ht1⟩
    -- claim_signed_even_subgraph_rational_sign
    (fun u hu0 hu1 huc s => (signedEvenSubgraphPolynomial_rational_sign data z hz4 s u hu0 hu1).1 huc)
    -- claim_low_temperature_partition_bounds
    (fun u hu0 hu1 huc => (lowTemperaturePartitionBounds data z hz4 u hu0 hu1 huc).1)
    hfac
    (sectorGeneratingPolynomial_eval_nonneg L _ ht0.le)
    (sectorGeneratingPolynomial_eval_nonneg L _ ht0.le)
    (sectorGeneratingPolynomial_eval_nonneg L _ ht0.le) htriv
    -- claim_finite_torus_polynomial
    (finiteTorusPolynomial_eval_rat L q)
    hQE hdualE

end Ising2DLambda.KacWard
