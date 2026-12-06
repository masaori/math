import Ising2DLambda.ThermodynamicLimit.RationalLogOrderGroupLinearOrder

namespace Ising2DLambda.ThermodynamicLimit

open FreeEntropy

/-- 準備（反対称律で使う）: 同じ `N ≥ 1` の証人が一致すれば元も一致する。
`N·λ = ι(λ_N) = ι(μ_N) = N·μ` を `N⁻¹` 倍で戻す。 -/
theorem eq_of_commonDenominator_witness_eq (N : ℕ) (hN : 1 ≤ N) (l m : RationalLogOrderGroup)
    (w : LogOrderGroup) (hl : IsCommonDenominator N l w) (hm : IsCommonDenominator N m w) :
    l = m := by
  unfold IsCommonDenominator at hl hm
  have hNq : (N : ℚ) ≠ 0 := by exact_mod_cast (Nat.one_le_iff_ne_zero.mp hN)
  calc
    l = ((N : ℚ)⁻¹ * (N : ℚ)) • l := by rw [inv_mul_cancel₀ hNq, one_smul]
    _ = (N : ℚ)⁻¹ • ((N : ℚ) • l) := (smul_smul _ _ _).symm      -- 有理数倍の結合則
    _ = (N : ℚ)⁻¹ • toRational w := by rw [hl]                     -- N は λ の共通分母、証人 w
    _ = (N : ℚ)⁻¹ • ((N : ℚ) • m) := by rw [hm]                    -- N は μ の共通分母、証人 w
    _ = ((N : ℚ)⁻¹ * (N : ℚ)) • m := smul_smul _ _ _              -- 有理数倍の結合則
    _ = m := by rw [inv_mul_cancel₀ hNq, one_smul]

/-- 反射律。準備の共通の共通分母 `N` の証人を `Λ` の反射律で比べる。 -/
theorem rationalLogOrderLE_refl (l : RationalLogOrderGroup) : rationalLogOrderLE l l := by
  obtain ⟨N, lN, _, _, hN, hl, _, _⟩ := commonDenominator_three_exists l l l
  exact ⟨N, lN, lN, hN, hl, hl, logOrderLE_refl _⟩

/-- 反対称律。`Λ` の反対称律で `λ_N = μ_N` を得てから、`N⁻¹` 倍で `Λ_ℚ` の等号へ戻す。 -/
theorem rationalLogOrderLE_antisymm {l m : RationalLogOrderGroup}
    (h1 : rationalLogOrderLE l m) (h2 : rationalLogOrderLE m l) : l = m := by
  obtain ⟨N, lN, mN, _, hN, hl, hm, _⟩ := commonDenominator_three_exists l m m
  have e1 : logOrderLE lN mN := (rationalLogOrderLE_iff_forall l m).mp h1 N lN mN hN hl hm
  have e2 : logOrderLE mN lN := (rationalLogOrderLE_iff_forall m l).mp h2 N mN lN hN hm hl
  have hw : lN = mN := logOrderLE_antisymm e1 e2
  rw [hw] at hl
  exact eq_of_commonDenominator_witness_eq N hN l m mN hl hm

end Ising2DLambda.ThermodynamicLimit
