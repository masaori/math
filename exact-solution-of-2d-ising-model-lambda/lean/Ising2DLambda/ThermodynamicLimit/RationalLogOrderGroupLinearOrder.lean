/-
人手証明「有理係数の対数順序群の順序の推移律」（`claim_rational_log_order_group_order_transitive`）と
「有理係数の対数順序群の順序の比較可能性」（`claim_rational_log_order_group_order_total`）の具体版。

推移律は、`λ, μ, ν` の三つに共通の共通分母 `N`（`claim_rational_log_order_group_three_common_denominator` =
`commonDenominator_three_exists`）を取り、順序を「すべての両方の共通分母で」の形
（`claim_rational_log_order_group_order_some_iff_all` = `rationalLogOrderLE_iff_forall`）で読んで
`Λ` の順序の推移律（`claim_log_order_group_linear_order`）へ落とす。
比較可能性は、二元に共通の共通分母 `N_λ N_μ`（`claim_common_common_denominator_exists` =
`commonCommonDenominator_exists`。`N_λ, N_μ ≥ 1` は `claim_common_denominator_exists` = `denominatorProduct_pos`）を取り、
その証人の `Λ` の順序の比較可能性へ落とす。
住処は ℕ・ℤ・ℚ・Λ・Λ_ℚ のみで、ℝ / ℂ は現れない。
-/
import Ising2DLambda.ThermodynamicLimit.RationalLogOrderGroupOrder

namespace Ising2DLambda.ThermodynamicLimit

open FreeEntropy

/-- `claim_rational_log_order_group_three_common_denominator`。三元 `λ, μ, ν` には共通の共通分母
`N_λ N_μ N_ν` がある（`claim_common_denominator_multiple` を各元について一度ずつ）。 -/
theorem commonDenominator_three_exists (l m n : RationalLogOrderGroup) :
    ∃ (N : ℕ) (lN mN nN : LogOrderGroup),
      1 ≤ N ∧ IsCommonDenominator N l lN ∧ IsCommonDenominator N m mN ∧
        IsCommonDenominator N n nN := by
  refine ⟨denominatorProduct l * denominatorProduct m * denominatorProduct n,
    ((denominatorProduct m * denominatorProduct n : ℕ) : ℤ) • commonDenominatorWitness l,
    ((denominatorProduct l * denominatorProduct n : ℕ) : ℤ) • commonDenominatorWitness m,
    ((denominatorProduct l * denominatorProduct m : ℕ) : ℤ) • commonDenominatorWitness n,
    ?_, ?_, ?_, ?_⟩
  · -- N ≥ 1: 1 以上の三数の積
    exact Nat.one_le_iff_ne_zero.mpr
      (Nat.mul_ne_zero
        (Nat.mul_ne_zero (Nat.one_le_iff_ne_zero.mp (denominatorProduct_pos l))
          (Nat.one_le_iff_ne_zero.mp (denominatorProduct_pos m)))
        (Nat.one_le_iff_ne_zero.mp (denominatorProduct_pos n)))
  · -- λ: (N_μ N_ν)·N_λ、ℕ の積の可換性と結合則で N_λ N_μ N_ν
    have h := commonDenominator_mul (denominatorProduct m * denominatorProduct n)
      (denominatorProduct l) l (commonDenominatorWitness l) (commonDenominator_exists l) |>.1
    rw [Nat.mul_comm, ← Nat.mul_assoc] at h
    exact h
  · -- μ: (N_λ N_ν)·N_μ
    have h := commonDenominator_mul (denominatorProduct l * denominatorProduct n)
      (denominatorProduct m) m (commonDenominatorWitness m) (commonDenominator_exists m) |>.1
    rw [Nat.mul_assoc, Nat.mul_comm (denominatorProduct n), ← Nat.mul_assoc] at h
    exact h
  · -- ν: (N_λ N_μ)·N_ν
    exact (commonDenominator_mul (denominatorProduct l * denominatorProduct m)
      (denominatorProduct n) n (commonDenominatorWitness n) (commonDenominator_exists n)).1

/-- 推移律。三元の共通の共通分母 `N` で ∀ 形に読み、`Λ` の推移律へ落とす。 -/
theorem rationalLogOrderLE_trans {l m n : RationalLogOrderGroup}
    (h1 : rationalLogOrderLE l m) (h2 : rationalLogOrderLE m n) : rationalLogOrderLE l n := by
  obtain ⟨N, lN, mN, nN, hN, hl, hm, hn⟩ := commonDenominator_three_exists l m n
  have e1 : logOrderLE lN mN := (rationalLogOrderLE_iff_forall l m).mp h1 N lN mN hN hl hm
  have e2 : logOrderLE mN nN := (rationalLogOrderLE_iff_forall m n).mp h2 N mN nN hN hm hn
  exact ⟨N, lN, nN, hN, hl, hn, logOrderLE_trans e1 e2⟩

/-- 比較可能性。二元の共通の共通分母 `N_λ N_μ` の証人で `Λ` の比較可能性へ落とす。 -/
theorem rationalLogOrderLE_total (l m : RationalLogOrderGroup) :
    rationalLogOrderLE l m ∨ rationalLogOrderLE m l := by
  obtain ⟨hl, hm⟩ := commonCommonDenominator_exists l m
  have hN : 1 ≤ denominatorProduct l * denominatorProduct m :=
    Nat.one_le_iff_ne_zero.mpr
      (Nat.mul_ne_zero (Nat.one_le_iff_ne_zero.mp (denominatorProduct_pos l))
        (Nat.one_le_iff_ne_zero.mp (denominatorProduct_pos m)))
  rcases logOrderLE_total (((denominatorProduct m : ℤ)) • commonDenominatorWitness l)
      (((denominatorProduct l : ℤ)) • commonDenominatorWitness m) with h | h
  · exact Or.inl ⟨_, _, _, hN, hl, hm, h⟩
  · exact Or.inr ⟨_, _, _, hN, hm, hl, h⟩

end Ising2DLambda.ThermodynamicLimit
