import Ising2DLambda.KacWard.AdmissibleDirectionPermutations
import Ising2DLambda.AlgebraicEigenvalue.PermutationSignFiniteOrderedSetIndependent

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue.IndependentFiniteOrderedSign

/-- 方向番号の線型順序 `0 < 1 < 2 < 3`（代表 `0, 1, 2, 3` の大小）。 -/
instance directionLinearOrder : LinearOrder (ZMod 4) :=
  inferInstanceAs (LinearOrder (Fin 4))

/-- Inversions of the displayed four directions, in the order 0, 1, 2, 3. -/
noncomputable def directionInversionCount (σ : Equiv.Perm (ZMod 4)) : ℕ :=
  (Finset.univ.filter (fun p : ZMod 4 × ZMod 4 =>
    p.1.val < p.2.val ∧ (σ p.2).val < (σ p.1).val)).card

noncomputable def directionPermSign (σ : Equiv.Perm (ZMod 4)) : ℤ :=
  (-1) ^ directionInversionCount σ

/-- 表示した方向番号の転倒数は、順序 `0 < 1 < 2 < 3` についての本文の転倒数
（`def_permutation_sign` を有限線型順序集合について書いたもの）である。 -/
theorem directionInversionCount_eq_finiteOrderedInversionCount (σ : Equiv.Perm (ZMod 4)) :
    directionInversionCount σ = finiteOrderedInversionCount σ := by
  unfold directionInversionCount finiteOrderedInversionCount finiteOrderedPairs
  rw [Finset.filter_filter]
  exact congrArg Finset.card (Finset.filter_congr fun _ _ => Iff.rfl)

/-- 行列式の置換の符号（本文の転倒数による符号）は、表示した方向番号の転倒数の符号である。 -/
theorem directionPermSign_eq_sign :
    ∀ σ : Equiv.Perm (ZMod 4), directionPermSign σ = finiteOrderedSign σ := by
  intro σ
  unfold directionPermSign finiteOrderedSign
  rw [directionInversionCount_eq_finiteOrderedInversionCount]

/-- `claim_admissible_direction_permutation_signs`: compare the six ordered
position pairs for every admissible permutation. -/
theorem admissibleDirectionPermutationInversionCounts :
    ∀ σ : Equiv.Perm (ZMod 4),
      (∀ i : ZMod 4, σ i ≠ i + 2) →
        directionInversionCount σ =
          (if σ 0 = 0 ∧ σ 1 = 1 ∧ σ 2 = 2 ∧ σ 3 = 3 then 0
          else if (σ 0 = 0 ∧ σ 1 = 1 ∧ σ 2 = 3 ∧ σ 3 = 2) ∨
                  (σ 0 = 0 ∧ σ 1 = 2 ∧ σ 2 = 1 ∧ σ 3 = 3) ∨
                  (σ 0 = 1 ∧ σ 1 = 0 ∧ σ 2 = 2 ∧ σ 3 = 3) then 1
          else if σ 0 = 1 ∧ σ 1 = 0 ∧ σ 2 = 3 ∧ σ 3 = 2 then 2
          else if (σ 0 = 1 ∧ σ 1 = 2 ∧ σ 2 = 3 ∧ σ 3 = 0) ∨
                  (σ 0 = 3 ∧ σ 1 = 0 ∧ σ 2 = 1 ∧ σ 3 = 2) then 3
          else if σ 0 = 3 ∧ σ 1 = 1 ∧ σ 2 = 2 ∧ σ 3 = 0 then 5
          else 6) := by
  intro σ hσ
  -- 六つの位置対の比較（本文の右欄）。
  have hpairs : ∀ τ : Equiv.Perm (ZMod 4), directionInversionCount τ =
      (if (τ 1).val < (τ 0).val then 1 else 0) +
      (if (τ 2).val < (τ 0).val then 1 else 0) +
      (if (τ 3).val < (τ 0).val then 1 else 0) +
      (if (τ 2).val < (τ 1).val then 1 else 0) +
      (if (τ 3).val < (τ 1).val then 1 else 0) +
      (if (τ 3).val < (τ 2).val then 1 else 0) := by
    decide
  rw [hpairs σ]
  -- 列挙の完全性は `claim_admissible_direction_permutations`。
  rcases (admissibleDirectionPermutations σ).1 hσ with
    h | h | h | h | h | h | h | h | h <;>
    obtain ⟨h0, h1, h2, h3⟩ := h <;>
    simp only [h0, h1, h2, h3] <;> decide

/-- The same inversion counts give three positive signs and six negative signs. -/
theorem admissibleDirectionPermutationSigns :
    ∀ σ : Equiv.Perm (ZMod 4),
      (∀ i : ZMod 4, σ i ≠ i + 2) →
        directionPermSign σ = (if (σ 0 = 0 ∧ σ 1 = 1 ∧ σ 2 = 2 ∧ σ 3 = 3) ∨
          (σ 0 = 1 ∧ σ 1 = 0 ∧ σ 2 = 3 ∧ σ 3 = 2) ∨
          (σ 0 = 3 ∧ σ 1 = 2 ∧ σ 2 = 1 ∧ σ 3 = 0) then 1 else -1) := by
  intro σ hσ
  -- `def_permutation_sign` の等式 sgn(σ) = (-1)^inv(σ) へ、上の転倒数の表を代入する。
  unfold directionPermSign
  rw [admissibleDirectionPermutationInversionCounts σ hσ]
  -- 列挙の完全性は `claim_admissible_direction_permutations`。
  rcases (admissibleDirectionPermutations σ).1 hσ with
    h | h | h | h | h | h | h | h | h <;>
    obtain ⟨h0, h1, h2, h3⟩ := h <;>
    simp only [h0, h1, h2, h3] <;> decide

end Ising2DLambda.KacWard
