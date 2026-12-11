import Mathlib.Tactic

/-!
「境界頂点の局所回転数の和は $v_3-v_1$ である」段の必要十分版。

具体版 `cellBoundary_turn_sum` の三段（各境界頂点の局所回転数を接続数の表で書く、
和を接続数一と三の個数の差に分ける、境界頂点の接続数一・三の類を全頂点の接続数一・三の類と
同一視する）をそのまま担う。使うのは、局所回転数の表、境界頂点が接続数一から三の頂点であること、
接続数が正の頂点はセルの頂点であることだけである。
-/

namespace Ising2DLambda.NecSuf.KacWard

/-- 境界頂点の局所回転数の和は、接続数三の頂点数から接続数一の頂点数を引いたものである。 -/
theorem boundary_turn_sum {V : Type*} [DecidableEq V]
    (A B : Finset V) (n : V → ℕ) (turn : V → ℤ)
    (hlocal : ∀ v ∈ B,
      turn v = -(if n v = 1 then (1 : ℤ) else 0) +
        (if n v = 3 then (1 : ℤ) else 0))
    (hB : ∀ v, v ∈ B ↔ n v = 1 ∨ n v = 2 ∨ n v = 3)
    (hA : ∀ v, 0 < n v → v ∈ A) :
    (∑ v ∈ B, turn v) =
      ((A.filter fun v => n v = 3).card : ℤ) -
        (A.filter fun v => n v = 1).card := by
  have hclass (k : ℕ) (hk : k = 1 ∨ k = 3) :
      B.filter (fun v => n v = k) = A.filter (fun v => n v = k) := by
    ext v
    simp only [Finset.mem_filter]
    constructor
    · intro h
      exact ⟨hA v (by omega), h.2⟩
    · intro h
      refine ⟨(hB v).mpr ?_, h.2⟩
      rcases hk with rfl | rfl
      · exact Or.inl h.2
      · exact Or.inr (Or.inr h.2)
  calc
    (∑ v ∈ B, turn v) =
        ∑ v ∈ B, (-(if n v = 1 then (1 : ℤ) else 0) +
          (if n v = 3 then (1 : ℤ) else 0)) := by
            apply Finset.sum_congr rfl
            exact hlocal
    _ = ((B.filter fun v => n v = 3).card : ℤ) -
        (B.filter fun v => n v = 1).card := by
          simp [Finset.sum_add_distrib, sub_eq_add_neg]
          abel
    _ = ((A.filter fun v => n v = 3).card : ℤ) -
        (A.filter fun v => n v = 1).card := by
          rw [hclass 3 (Or.inr rfl), hclass 1 (Or.inl rfl)]

end Ising2DLambda.NecSuf.KacWard
