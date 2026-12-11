import Ising2DLambda.KacWard.AdmissibleDirectionPermutations
import Ising2DLambda.AlgebraicEigenvalue.PermutationSignFiniteOrderedSetIndependent

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue.IndependentFiniteOrderedSign

/-- 方向番号の線型順序 `0 < 1 < 2 < 3`（代表 `0, 1, 2, 3` の大小）。 -/
instance directionLinearOrder : LinearOrder (ZMod 4) :=
  inferInstanceAs (LinearOrder (Fin 4))

/-- 四桁表示の方向番号の転倒数（位置の順序 `0 < 1 < 2 < 3`）。 -/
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

/-- `claim_admissible_direction_permutation_signs` の表の転倒数の行。本文の証明の、
四桁の列の六つの位置対の比較に当たる。 -/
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
  -- `def_inversion_count` に従い、転倒数を六つの位置対の比較の和に書く。
  have hpairs : ∀ τ : Equiv.Perm (ZMod 4), directionInversionCount τ =
      (if (τ 1).val < (τ 0).val then 1 else 0) +
      (if (τ 2).val < (τ 0).val then 1 else 0) +
      (if (τ 3).val < (τ 0).val then 1 else 0) +
      (if (τ 2).val < (τ 1).val then 1 else 0) +
      (if (τ 3).val < (τ 1).val then 1 else 0) +
      (if (τ 3).val < (τ 2).val then 1 else 0) := by
    intro τ
    -- 位置の順序 `0 < 1 < 2 < 3` で前にある位置の対は、六つの対である。
    have hpos : (Finset.univ.filter fun p : ZMod 4 × ZMod 4 => p.1.val < p.2.val) =
        {(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)} := by
      decide
    -- 転倒数は、その六つの対のうち値の順序が逆になるものの個数である。
    have hsplit : directionInversionCount τ =
        ((Finset.univ.filter fun p : ZMod 4 × ZMod 4 => p.1.val < p.2.val).filter
          fun p => (τ p.2).val < (τ p.1).val).card := by
      unfold directionInversionCount
      rw [Finset.filter_filter]
    -- 個数を、六つの対ごとの比較の和に書く。
    rw [hsplit, hpos, Finset.card_filter]
    rw [Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_insert (by decide),
      Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_singleton]
    ring
  rw [hpairs σ]
  -- 列挙の完全性は `claim_admissible_direction_permutations`。各列で六つの比較を評価して、
  -- 本文の右欄の位置対の個数を得る。
  rcases (admissibleDirectionPermutations σ).1 hσ with
    h | h | h | h | h | h | h | h | h <;>
    obtain ⟨h0, h1, h2, h3⟩ := h <;>
    simp only [h0, h1, h2, h3] <;> decide

/-- 同じ表の符号の行。三つが `+1`、六つが `-1` である。 -/
theorem admissibleDirectionPermutationSigns :
    ∀ σ : Equiv.Perm (ZMod 4),
      (∀ i : ZMod 4, σ i ≠ i + 2) →
        directionPermSign σ = (if (σ 0 = 0 ∧ σ 1 = 1 ∧ σ 2 = 2 ∧ σ 3 = 3) ∨
          (σ 0 = 1 ∧ σ 1 = 0 ∧ σ 2 = 3 ∧ σ 3 = 2) ∨
          (σ 0 = 3 ∧ σ 1 = 2 ∧ σ 2 = 1 ∧ σ 3 = 0) then 1 else -1) := by
  intro σ hσ
  -- 符号 `directionPermSign σ = (-1)^inv(σ)`（`directionPermSign_eq_sign` により
  -- `def_permutation_sign` の符号と一致する）へ、上の転倒数の表を代入する。
  unfold directionPermSign
  rw [admissibleDirectionPermutationInversionCounts σ hσ]
  -- 列挙の完全性は `claim_admissible_direction_permutations`。
  rcases (admissibleDirectionPermutations σ).1 hσ with
    h | h | h | h | h | h | h | h | h <;>
    obtain ⟨h0, h1, h2, h3⟩ := h <;>
    simp only [h0, h1, h2, h3] <;> decide

end Ising2DLambda.KacWard
