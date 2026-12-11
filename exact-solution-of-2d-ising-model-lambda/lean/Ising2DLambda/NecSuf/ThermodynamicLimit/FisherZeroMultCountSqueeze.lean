/-
「個数は重複度付きの個数を超えない」（`claim_fisher_zero_count_le_mult_count`）と、
主定理「重複度付きの個数は 2L^2 を超えない（零点密度の挟み込み）」
（`claim_fisher_zero_mult_count_le_edge_bound`）の必要十分版。

個数の側: 零点も代数的数も重複度も本質でない。効いているのは
「有限集合上の自然数の族が各点で 1 以上なら、その和は集合の元の個数以上である」
という有限和の単調性だけである（順序付き半環すら要らず、`ℕ` で足りる）。

挟み込みの側は、具体版と同じ手順で進む:
  第 1・第 2 の仮定: p ≠ zero（仮定 `hp`）と係数の上界 Bound n p（仮定 `hbound`）。
    具体版では `claim_partition_polynomial_qbar_lift_nonzero_coeff_bound`。
  重複度の和の上界（仮定 `sumBound`。具体版では `claim_qbar_finite_root_multiplicity_sum_le_coeff_bound`）を当てて
    Σ_{a∈s} mult_a ≤ n。
  個数の側（上の `card_le_sum_of_one_le_necSuf`。具体版では `claim_fisher_zero_count_le_mult_count`）と合わせて
    |s| ≤ Σ_{a∈s} mult_a ≤ n。
多項式・根・重複度は、零元・上界の述語・重複度の関数として受け取る。重複度が零でない対象にだけ定まることは、
関数の引数に零でない証明を取ることで表す（具体版の重複度がそうなっている）。
-/
import Mathlib.Algebra.Order.BigOperators.Group.Finset

namespace Ising2DLambda.NecSuf.ThermodynamicLimit

theorem card_le_sum_of_one_le_necSuf {α : Type*} (s : Finset α) (f : α → ℕ)
    (hf : ∀ a ∈ s, 1 ≤ f a) : s.card ≤ ∑ a ∈ s, f a := by
  calc s.card = ∑ _a ∈ s, 1 := Finset.card_eq_sum_ones s
    _ ≤ ∑ a ∈ s, f a := Finset.sum_le_sum hf

/-- 必要十分版: 零でない対象 `p` が上界 `n` を満たし、有限集合 `s` の各点の重複度が 1 以上なら、
`|s| ≤ Σ_{a∈s} mult_a ≤ n`。 -/
theorem card_le_multiplicity_sum_le_bound_necSuf {P α : Type*}
    (zero : P) (Bound : ℕ → P → Prop) (mult : (p : P) → p ≠ zero → α → ℕ)
    (sumBound : ∀ (p : P) (hp : p ≠ zero) (s : Finset α) (n : ℕ),
      Bound n p → ∑ a ∈ s, mult p hp a ≤ n)
    (p : P) (hp : p ≠ zero) (n : ℕ) (hbound : Bound n p)
    (s : Finset α) (hone : ∀ a ∈ s, 1 ≤ mult p hp a) :
    s.card ≤ ∑ a ∈ s, mult p hp a ∧ ∑ a ∈ s, mult p hp a ≤ n := by
  -- 重複度の和の上界を当てる。
  have hmult : ∑ a ∈ s, mult p hp a ≤ n := sumBound p hp s n hbound
  -- 個数の側と合わせる。
  exact ⟨card_le_sum_of_one_le_necSuf s (mult p hp) hone, hmult⟩

end Ising2DLambda.NecSuf.ThermodynamicLimit
