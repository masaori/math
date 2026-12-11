/-
「格子頂点に接する四辺の通過回数の総和は頂点の通過数の二倍である」の必要十分版。

本文の証明の段を、加法可換群に値をとる点列 `P` と零でない変位の族 `δ` について同じ順に辿る。
格子の座標・四方向という具体は外し、使うのは次の性質だけである。
- 各段の変位が `δ` のいずれかであること（本文の準備: 持ち上げの漸化式と変位の定義）。
- `δ` の各値が零でないこと（本文の準備の第一: `P_{k-1} ≠ P_k`）。
- `δ` が符号の反転で閉じていること（本文の準備の第二: `Q` でない側の端点は `Q` に変位を
  足すか引くかした点。引いた点も `Q` に `δ` の値を足した点でなければ、四辺のどれにも一致しない）。
- `δ` が単射であること（本文の「四つの単位辺は二つずつ相異なる」）。
- 終点が始点に一致すること（本文の端の付け替え）。
-/
import Mathlib

namespace Ising2DLambda.NecSuf.KacWard

open BigOperators

/-- `claim_vertex_incident_edge_traversal_even` の必要十分版。

左辺の `i` の項は、点 `Q` と点 `Q + δ i` を結ぶ辺を向きを問わず通る段の個数である。 -/
theorem vertex_incident_edge_traversal_even_necSuf
    {V ι : Type*} [AddCommGroup V] [DecidableEq V] [Fintype ι] [DecidableEq ι]
    (δ : ι → V) (hδinj : Function.Injective δ) (hδzero : ∀ i, δ i ≠ 0)
    (hδneg : ∀ i, ∃ j, δ j = -δ i)
    (n : ℕ) (P : ℕ → V) (Q : V)
    (hstep : ∀ k < n, ∃ i, P (k + 1) = P k + δ i)
    (hclosed : P n = P 0) :
    (∑ i, ∑ k ∈ Finset.range n,
      if (P k = Q ∧ P (k + 1) = Q + δ i) ∨ (P k = Q + δ i ∧ P (k + 1) = Q) then 1 else 0) =
      2 * ∑ k ∈ Finset.range n, if P k = Q then 1 else 0 := by
  -- 準備の第一: 各段の両端点は相異なる
  have hne : ∀ k < n, P k ≠ P (k + 1) := by
    intro k hk heq
    obtain ⟨i, hi⟩ := hstep k hk
    apply hδzero i
    have h : P k + δ i = P k + 0 := by rw [← hi, ← heq, add_zero]
    exact add_left_cancel h
  -- 準備の第二と分割: `Q` に触れる段は、始点が `Q` か終点が `Q` かのちょうど一方で、
  -- 四辺のちょうど一つに一致する
  have hlocal : ∀ k < n,
      (∑ i, if (P k = Q ∧ P (k + 1) = Q + δ i) ∨ (P k = Q + δ i ∧ P (k + 1) = Q)
        then 1 else 0) =
        (if P k = Q then 1 else 0) + (if P (k + 1) = Q then 1 else 0) := by
    intro k hk
    by_cases h0 : P k = Q
    · have h1 : P (k + 1) ≠ Q := fun h => hne k hk (h0.trans h.symm)
      obtain ⟨i₀, hi₀⟩ := hstep k hk
      have hiff : ∀ i, ((P k = Q ∧ P (k + 1) = Q + δ i) ∨
          (P k = Q + δ i ∧ P (k + 1) = Q)) ↔ i₀ = i := by
        intro i
        constructor
        · rintro (⟨_, h⟩ | ⟨_, h⟩)
          · rw [hi₀, h0] at h
            exact hδinj (add_left_cancel h)
          · exact absurd h h1
        · rintro rfl
          exact Or.inl ⟨h0, by rw [hi₀, h0]⟩
      rw [Finset.sum_congr rfl (fun i _ => by rw [if_congr (hiff i) rfl rfl])]
      simp [h0, h1]
    · by_cases h1 : P (k + 1) = Q
      · obtain ⟨i₀, hi₀⟩ := hstep k hk
        obtain ⟨j, hj⟩ := hδneg i₀
        have hPk : P k = Q + δ j := by
          rw [hj, ← h1, hi₀]
          abel
        have hiff : ∀ i, ((P k = Q ∧ P (k + 1) = Q + δ i) ∨
            (P k = Q + δ i ∧ P (k + 1) = Q)) ↔ j = i := by
          intro i
          constructor
          · rintro (⟨h, _⟩ | ⟨h, _⟩)
            · exact absurd h h0
            · rw [hPk] at h
              exact hδinj (add_left_cancel h)
          · rintro rfl
            exact Or.inr ⟨hPk, h1⟩
        rw [Finset.sum_congr rfl (fun i _ => by rw [if_congr (hiff i) rfl rfl])]
        simp [h0, h1]
      · have hfalse : ∀ i, ¬ ((P k = Q ∧ P (k + 1) = Q + δ i) ∨
            (P k = Q + δ i ∧ P (k + 1) = Q)) := by
          rintro i (⟨h, _⟩ | ⟨_, h⟩)
          · exact h0 h
          · exact h1 h
        rw [Finset.sum_congr rfl (fun i _ => if_neg (hfalse i))]
        simp [h0, h1]
  -- 端の付け替え: 終点が始点に一致するので、終点側の和は始点側の和に等しい
  let f : ℕ → ℕ := fun k => if P k = Q then 1 else 0
  have hshift_all : ∀ m : ℕ,
      f 0 + ∑ k ∈ Finset.range m, f (k + 1) =
        (∑ k ∈ Finset.range m, f k) + f m := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
        rw [Finset.sum_range_succ, Finset.sum_range_succ, ← add_assoc, ih]
  have hend : f n = f 0 := by
    simp only [f, hclosed]
  have hsame : ∑ k ∈ Finset.range n, f (k + 1) = ∑ k ∈ Finset.range n, f k := by
    have h := hshift_all n
    rw [hend] at h
    omega
  rw [Finset.sum_comm]
  calc
    _ = ∑ k ∈ Finset.range n, (f k + f (k + 1)) := by
      apply Finset.sum_congr rfl
      intro k hk
      exact hlocal k (Finset.mem_range.mp hk)
    _ = 2 * ∑ k ∈ Finset.range n, f k := by
      rw [Finset.sum_add_distrib, hsame]
      omega

end Ising2DLambda.NecSuf.KacWard
