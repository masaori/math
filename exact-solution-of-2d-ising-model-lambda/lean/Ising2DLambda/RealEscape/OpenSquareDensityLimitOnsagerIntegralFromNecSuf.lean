import Ising2DLambda.RealEscape.OpenSquareDensityLimitOnsagerIntegral
import Ising2DLambda.RealEscape.ShiftedModeRiemannSumsFromNecSuf
import Ising2DLambda.ThermodynamicLimit.OpenSquareDensitySequenceCauchy
import Ising2DLambda.ThermodynamicLimit.OpenSquareMultipleSideSubsquareDensityErrorBound
import Ising2DLambda.ThermodynamicLimit.RationalLogOrderGroupScalarCompareNonneg

/-!
具体版 `tendsto_openSquareDensitySequence_dispersionIntegral`（開境界正方形の密度の熱力学極限）を、
必要十分版 `tendsto_of_limit_eq_sup_signedBounds_modeLimits_necSuf` から得る導出版。

特殊化は `PeriodicDensityOnsagerOfModeLimitsFromNecSuf.lean` の周期境界の密度と同じで、加えて
`y_L = Ψ^op_L(q)` とする。`hρadd`・`hρ0` は実現写像の加法性と `ρ_ℝ(0) = 0`、`hsmall` は `ℓ_2` の正の有理数倍、
`hcauchy` は `isCauchyRationalLogOrder_openSquareDensitySequence_of_le_one`、`hxy` は
`periodicRealizedLowerSet_eq_openSquare_of_le_one` から取る。
-/

namespace Ising2DLambda.RealEscape

open Ising2DLambda.ThermodynamicLimit Ising2DLambda.FreeEntropy Ising2DLambda.KacWard
open Ising2DLambda.FisherZero Ising2DLambda.AlgebraicEigenvalue
open Filter Topology

/-- 実現写像は加法を保つ。 -/
theorem realizeRational_add (a b : RationalLogOrderGroup) :
    realizeRational (a + b) = realizeRational a + realizeRational b := by
  unfold realizeRational
  apply Finsupp.sum_add_index'
  · intro p
    simp
  · intro p x y
    push_cast
    ring

/-- 任意の `δ > 0` に、`0 ≤ ε`・`ε ≠ 0`・`ρ_ℝ(ε) < δ` を満たす `ε`（`ℓ_2` の正の有理数倍）がある。 -/
theorem realizeRational_small (δ : ℝ) (hδ : 0 < δ) :
    ∃ ε : RationalLogOrderGroup, rationalLogOrderLE 0 ε ∧ ε ≠ 0 ∧ realizeRational ε < δ := by
  let e : RationalLogOrderGroup := toRational (FreeEntropy.generator ⟨2, Nat.prime_two⟩)
  let c : ℝ := realizeRational e
  have hc : 0 < c := realizeRational_generatorTwo_pos
  obtain ⟨r, hr0, hrδ⟩ : ∃ r : ℚ, (0 : ℝ) < r ∧ (r : ℝ) < δ / c :=
    exists_rat_btwn (div_pos hδ hc)
  have hr0q : (0 : ℚ) ≤ r := le_of_lt (Rat.cast_pos.mp hr0)
  have he0 : rationalLogOrderLE 0 e := rationalLogOrderLE_zero_toRational_generator_two
  have hη0 : rationalLogOrderLE 0 (r • e) := by
    have h := rationalLogOrderLE_ratSmul_le_ratSmul_of_le hr0q he0
    simpa only [zero_smul] using h
  have hηreal : realizeRational (r • e) = (r : ℝ) * c := realizeRational_smul r e
  have hηpos : 0 < realizeRational (r • e) := by
    rw [hηreal]
    exact mul_pos hr0 hc
  have hηne : r • e ≠ 0 := by
    intro h
    rw [h, realizeRational_zero] at hηpos
    exact (not_lt.mpr le_rfl) hηpos
  refine ⟨r • e, hη0, hηne, ?_⟩
  rw [hηreal]
  exact (lt_div_iff₀ hc).mp hrδ

theorem tendsto_openSquareDensitySequence_dispersionIntegral_from_necSuf
    (data : RealClosedSubfieldData) (z : Qbar) (hz4 : z ^ 4 = -1)
    (q : ℚ) (hq0 : 0 < q) (hq1 : q < 1) :
    Tendsto (fun L => realizeRational (openSquareDensitySequence q L)) atTop
      (𝓝 (dispersionIntegral q hq0 hq1)) := by
  refine Ising2DLambda.NecSuf.RealEscape.tendsto_of_limit_eq_sup_signedBounds_modeLimits_necSuf
    spinStructure_univ_nonempty noRationalSquareTwo
    logOrderLE rationalLogOrderLE logRat rationalOfLog (fun a => Real.log ((a : ℚ) : ℝ))
    (fun L l => if L = 0 then 0 else ((1 : ℚ) / ((L : ℚ) ^ 2)) • toRational l) realizeRational
    (fun L : ℕ => 1 / ((L : ℝ) ^ 2))
    (fun l => sSup (realizeRational '' rationalLogOrderSequenceLowerSet l))
    (fun ha hb h => (logRat_le_iff ha hb).1 h) (fun ha hb => logRat_mul ha hb)
    (fun h n => logOrderLE_add_right h n) (fun ha => rationalOfLog_logRat ha)
    (fun ha hb => by
      rw [Rat.cast_mul]
      exact Real.log_mul (ne_of_gt (Rat.cast_pos.mpr ha)) (ne_of_gt (Rat.cast_pos.mpr hb)))
    (fun ha hab => Real.log_le_log (Rat.cast_pos.mpr ha) (Rat.cast_le.mpr hab))
    (fun L hL x y h => by
      haveI : NeZero L := ⟨by omega⟩
      simp only [if_neg (NeZero.ne L)]
      exact (rationalLogOrderLE_scaled_toRational_iff L x y).2 h)
    (fun h => realizeRational_le_of_rationalLogOrderLE _ _ h)
    (fun L hL l => by
      haveI : NeZero L := ⟨by omega⟩
      simp only [if_neg (NeZero.ne L)]
      exact realizeRational_scaled_toRational L l)
    tendsto_inv_sq_nat (fun L _ => by positivity)
    (fun l J h => (sequence_lowerSet_sup_eq_realLimit l J h).2.2)
    realizeRational_add realizeRational_zero realizeRational_small
    q (partitionValueSequence q) (signedModeValue q) (freeEntropySequence q)
    (periodicDensitySequence q) _ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ (openSquareDensitySequence q) ?_ ?_
    (signedModeValue_tendsto data q _ (fun s => shiftedModeRiemannSums_tendsto_from_necSuf data z hz4 q hq0 hq1 s))
  · -- Z_L(q) > 0
    intro L hL
    haveI : NeZero L := ⟨by omega⟩
    rw [partitionValueSequence_of_ne_zero]
    exact partitionValue_pos L hq0
  · -- Φ_L(q) = log Z_L(q)
    intro L hL
    haveI : NeZero L := ⟨by omega⟩
    rw [freeEntropySequence_of_ne_zero, partitionValueSequence_of_ne_zero]
    exact freeEntropy_eq_logRat_partitionValue L q
  · -- Q^{s}_L(q) ≠ 0
    intro L hL s
    haveI : NeZero L := ⟨by omega⟩
    rw [signedModeValue_of_ne_zero]
    exact signedEvenSubgraphValue_ne_zero data z hz4 q hq0 hq1 s
  · -- 低温側: 四つの値は正
    intro L hL hc s
    haveI : NeZero L := ⟨by omega⟩
    rw [signedModeValue_of_ne_zero]
    exact (signedEvenSubgraphPolynomial_rational_sign data z hz4 s q hq0 hq1).1 hc
  · -- 低温側の下界
    intro L hL hc
    haveI : NeZero L := ⟨by omega⟩
    rw [signedModeValue_of_ne_zero, partitionValueSequence_of_ne_zero]
    exact (lowTemperaturePartitionBounds (L := L) data z hz4 q hq0 hq1 hc).1
  · -- 低温側の上界
    intro L hL hc
    haveI : NeZero L := ⟨by omega⟩
    rw [signedModeValue_of_ne_zero, partitionValueSequence_of_ne_zero]
    exact (lowTemperaturePartitionBounds (L := L) data z hz4 q hq0 hq1 hc).2
  · -- 高温側
    intro L hL hc
    haveI : NeZero L := ⟨by omega⟩
    rw [signedModeValue_of_ne_zero, partitionValueSequence_of_ne_zero]
    exact highTemperaturePartitionBounds (L := L) data z hz4 q hq0 hq1 hc
  · -- x_L = emb_L(Φ_L)
    intro L hL
    haveI : NeZero L := ⟨by omega⟩
    simp only [if_neg (NeZero.ne L), freeEntropySequence_of_ne_zero]
    rw [periodicDensitySequence_of_ne_zero]
    rfl
  · -- 開境界正方形の密度の列は Cauchy（claim_open_square_density_sequence_cauchy）
    intro ε hε0 hεne
    obtain ⟨N, _, hN⟩ :=
      isCauchyRationalLogOrder_openSquareDensitySequence_of_le_one hq0 (le_of_lt hq1) ε hε0 hεne
    exact ⟨N, fun m hm n hn => hN m n hm hn⟩
  · -- 下組の一致（claim_periodic_density_lower_set_eq_open_square_le_one）
    show sSup (realizeRational '' periodicDensityLowerSet q) =
      sSup (realizeRational '' openSquareDensityLowerSet q)
    exact congrArg sSup (periodicRealizedLowerSet_eq_openSquare_of_le_one hq0 (le_of_lt hq1))

end Ising2DLambda.RealEscape
