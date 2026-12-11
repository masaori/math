import Mathlib.Tactic

namespace Ising2DLambda.NecSuf.KacWard

/-- 辺 `e` の両側の二つのセル `side₀ e`・`side₁ e` のちょうど一方がセル集合 `cells` に属し、
`e` がそのセルの辺であること（本文の有限セル集合の境界辺の定義 `def_plane_cell_boundary_edge_set`）。
`e` がセル集合の辺であることは、両側のどちらかが `cells` に属することで表す。 -/
def cellSetBoundaryEdgeNecSuf {C E : Type*} (side₀ side₁ : E → C) (cells : Set C) (e : E) :
    Prop :=
  (side₀ e ∈ cells ∨ side₁ e ∈ cells) ∧
    ((side₀ e ∈ cells ∧ side₁ e ∉ cells) ∨ (side₀ e ∉ cells ∧ side₁ e ∈ cells))

/-- `claim_vertical_walk_edge_odd_boundary` の必要十分版。

本文の証明の段を同じ順に辿る。
1. 交差数の分解（`hsum`、本文が引く `claim_adjacent_cells_ray_crossing_difference`）と
   通過回数が奇数であることから、二つの隣接セルの交差数の偶奇は異なる。
2. 交差数が奇数のセルだけがセル集合に属する（`hcell`、`def_odd_ray_interior_cells`）ので、
   二つの隣接セルのちょうど一方が属する。
3. 境界辺の定義を満たす。
格子・半直線は使わない。使うのは、辺の両側のセルへの写像と、セル集合の所属が交差数の奇数で
決まることだけである。 -/
theorem odd_traversal_edge_cell_boundary_necSuf {C E : Type*}
    (side₀ side₁ : E → C) (cells : Set C) (N : C → ℕ) (e : E) (traversals : ℕ)
    (hcell : ∀ x, x ∈ cells ↔ Odd (N x))
    (hsum : N (side₁ e) = N (side₀ e) + traversals) (hodd : Odd traversals) :
    cellSetBoundaryEdgeNecSuf side₀ side₁ cells e := by
  -- 段 1: 二つの隣接セルの交差数の偶奇は異なる
  have hparity : N (side₁ e) % 2 ≠ N (side₀ e) % 2 := by
    have hv := Nat.odd_iff.mp hodd
    omega
  -- 段 2: ちょうど一方がセル集合に属する
  have hdiff : (side₀ e ∈ cells ∧ side₁ e ∉ cells) ∨ (side₀ e ∉ cells ∧ side₁ e ∈ cells) := by
    rw [hcell (side₀ e), hcell (side₁ e)]
    simp only [Nat.odd_iff]
    omega
  -- 段 3: 境界辺の定義
  refine ⟨?_, hdiff⟩
  rcases hdiff with h | h
  · exact Or.inl h.1
  · exact Or.inr h.2

/-- `claim_walk_step_edge_interior_boundary` の必要十分版。

加法可換群に値をとる点列 `P` と変位の族 `δ` について、本文の証明の段を同じ順に辿る。
左辺の `count i` は、点 `P j` と点 `P j + δ i` を結ぶ辺を向きを問わず通る段の個数である。
1. 段 `j` の変位は `δ` のいずれか `δ i₀` なので、段 `j` の辺は `P j` と `P j + δ i₀` を結ぶ辺である
   （`hstep`、本文の持ち上げの漸化式と変位の定義）。
2. その辺は段 `j` で通過されるので、通過回数は一以上である。
3. その辺は `P j` に接する辺なので、通過回数は一以下である（`hle`、本文が引く
   `claim_lifted_walk_vertex_incident_edges_traversed_at_most_once`）。
4. ゆえに通過回数は一で奇数である。
5. 奇数回通る辺は境界辺である（`hboundary`、本文が引く縦辺と横辺の二つの主張を向きごとに束ねたもの）。
変位の単射性・反転での閉性は使わない。 -/
theorem walk_step_edge_boundary_necSuf {V ι : Type*} [AddCommGroup V] [DecidableEq V]
    (δ : ι → V) (n : ℕ) (P : ℕ → V) (j : ℕ) (hj : j < n)
    (hstep : ∃ i, P (j + 1) = P j + δ i)
    (B : ι → Prop)
    (hle : ∀ i, (∑ k ∈ Finset.range n,
      if (P k = P j ∧ P (k + 1) = P j + δ i) ∨ (P k = P j + δ i ∧ P (k + 1) = P j)
      then 1 else 0) ≤ 1)
    (hboundary : ∀ i, Odd (∑ k ∈ Finset.range n,
      if (P k = P j ∧ P (k + 1) = P j + δ i) ∨ (P k = P j + δ i ∧ P (k + 1) = P j)
      then 1 else 0) → B i) :
    ∃ i, P (j + 1) = P j + δ i ∧ B i := by
  -- 段 1: 段 `j` の辺
  obtain ⟨i₀, hi₀⟩ := hstep
  refine ⟨i₀, hi₀, hboundary i₀ ?_⟩
  -- 段 2: 段 `j` の寄与により通過回数は一以上
  have hpos : 1 ≤ ∑ k ∈ Finset.range n,
      if (P k = P j ∧ P (k + 1) = P j + δ i₀) ∨ (P k = P j + δ i₀ ∧ P (k + 1) = P j)
      then 1 else 0 := by
    have hterm : (if (P j = P j ∧ P (j + 1) = P j + δ i₀) ∨
        (P j = P j + δ i₀ ∧ P (j + 1) = P j) then 1 else 0) = 1 :=
      if_pos (Or.inl ⟨rfl, hi₀⟩)
    calc
      1 = _ := hterm.symm
      _ ≤ _ := Finset.single_le_sum
        (f := fun k => if (P k = P j ∧ P (k + 1) = P j + δ i₀) ∨
          (P k = P j + δ i₀ ∧ P (k + 1) = P j) then 1 else 0)
        (fun k _ => Nat.zero_le _) (Finset.mem_range.mpr hj)
  -- 段 3 と段 4: 一以下なので一、ゆえに奇数
  have hone := le_antisymm (hle i₀) hpos
  rw [hone]
  exact odd_one

end Ising2DLambda.NecSuf.KacWard
