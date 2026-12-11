/-
「境界頂点はどれも一周期の持ち上げ点である」の必要十分版（平面単純多角形の循環総回転数の証明の段）。

格子から切り離し、本文の段をそのまま運ぶ。点の列 `point`、歩 `k` が辺 `e` を通るという関係 `T`、
辺の端点の有限集合 `endpoints` を置く。各境界辺の通過回数が奇数であること（隣接二セルの交差数の差と
上下に隣接する二セルの境界の偶奇）は、引用する結論として受け取る。
使う性質は、歩 `k` が通る辺の端点に `point k` と `point (k+1)` が入ること、辺の端点がちょうど二つであること、
歩の両端が異なること、閉じていること（`point n = point 0`）である。
-/
import Mathlib

namespace Ising2DLambda.NecSuf.KacWard

/-- 境界辺の端点はどれも一周期の点である。奇数は零でないので境界辺を通る歩があり、その辺の端点は
その歩の両端に等しく、終点が `point n` なら閉性で `point 0` に読み替える。 -/
theorem boundary_vertices_covered {E V : Type*} [DecidableEq V]
    (n : ℕ) (point : ℕ → V) (T : ℕ → E → Prop) [∀ k e, Decidable (T k e)]
    (edges : Finset E) (endpoints : E → Finset V)
    (hodd : ∀ e ∈ edges, Odd (∑ k ∈ Finset.range n, if T k e then 1 else 0))
    (hT : ∀ k < n, ∀ e, T k e → point k ∈ endpoints e ∧ point (k + 1) ∈ endpoints e)
    (hcard : ∀ e ∈ edges, (endpoints e).card = 2)
    (hne : ∀ k < n, point k ≠ point (k + 1))
    (hclosed : point n = point 0)
    (v : V) (hv : v ∈ edges.biUnion endpoints) :
    ∃ k < n, point k = v := by
  obtain ⟨e, he, hve⟩ := Finset.mem_biUnion.mp hv
  -- 奇数は零でないので、`e` を通る歩 `k` がある。
  have hstep : ∃ k < n, T k e := by
    by_contra h
    push_neg at h
    have hzero : (∑ k ∈ Finset.range n, if T k e then 1 else 0) = 0 :=
      Finset.sum_eq_zero (fun k hk => by simp [h k (Finset.mem_range.mp hk)])
    have := hodd e he
    rw [hzero] at this
    exact Nat.not_odd_zero this
  obtain ⟨k, hk, hTk⟩ := hstep
  -- `e` の端点はちょうど `point k` と `point (k+1)` である。
  obtain ⟨hp, hq⟩ := hT k hk e hTk
  have hsubset : ({point k, point (k + 1)} : Finset V) ⊆ endpoints e := by
    intro x hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl
    · exact hp
    · exact hq
  have hpair : ({point k, point (k + 1)} : Finset V).card = 2 := by simp [hne k hk]
  have hendpoints : endpoints e = {point k, point (k + 1)} :=
    (Finset.eq_of_subset_of_card_le hsubset (by rw [hcard e he, hpair])).symm
  rw [hendpoints] at hve
  simp only [Finset.mem_insert, Finset.mem_singleton] at hve
  rcases hve with rfl | rfl
  · exact ⟨k, hk, rfl⟩
  · by_cases hkn : k + 1 < n
    · exact ⟨k + 1, hkn, rfl⟩
    · refine ⟨0, by omega, ?_⟩
      rw [show k + 1 = n by omega, hclosed]

end Ising2DLambda.NecSuf.KacWard
