/-
「持ち上げ点が相異なる閉路の内側セル集合は辺連結である」（`claim_interior_cell_set_edge_connected`）の
必要十分版。

本文の証明の段を同じ順に辿る。
1. 歩道沿いの内側帯 `B` は空でなく辺連結（引用する主張）で、定義により `B ⊆ S` なので `S` は空でない。
2. 任意の内側セル `(r,c)` について、引用する主張（`claim_interior_cells_reach_odd_vertical_edge`）が与える
   `g` に対し、`(r,c),…,(r,g-1)` は内側セルで隣り合う二つは辺隣接。縦辺 `{(r,g),(r+1,g)}` の通過回数が
   正なので通過する番号 `k` があり（通過回数の定義）、その両端の一方を四隅に持つ `(r,g-1)` は帯に属する
   （帯の定義）。
3. 二セルから帯への列と、帯の中の列を、逆順を含めてつなぐ。

仮定は、通過回数の定義式（`hV`）、帯の定義式（`hB`）、帯が空でなく辺連結であること（`hBconnected`、
引用する主張）、内側セルが行に沿って通過される縦辺まで届くこと（`hreach`、引用する主張）だけである。
辺隣接は本文の定義（`def_cell_edge_adjacency`）の式 `gridCellAdjacent` で書く。
-/
import Ising2DLambda.NecSuf.KacWard.WalkSideInteriorBandConnected
import Ising2DLambda.NecSuf.KacWard.OddRayInteriorCellsBounded

namespace Ising2DLambda.NecSuf.KacWard

open BigOperators

/-- 整数格子セルの辺隣接（`def_cell_edge_adjacency` の定義式）。 -/
def gridCellAdjacent (p q : ℤ × ℤ) : Prop :=
  (q.1 = p.1 ∧ (q.2 = p.2 - 1 ∨ q.2 = p.2 + 1)) ∨
  (q.2 = p.2 ∧ (q.1 = p.1 - 1 ∨ q.1 = p.1 + 1))

/-- 辺隣接は対称である（定義式から）。 -/
theorem gridCellAdjacent_symm ⦃p q : ℤ × ℤ⦄ (h : gridCellAdjacent p q) :
    gridCellAdjacent q p := by
  rcases h with ⟨hr, hc⟩ | ⟨hc, hr⟩
  · exact Or.inl ⟨hr.symm, hc.elim (fun _ => Or.inr (by omega)) (fun _ => Or.inl (by omega))⟩
  · exact Or.inr ⟨hc.symm, hr.elim (fun _ => Or.inr (by omega)) (fun _ => Or.inl (by omega))⟩

/-- 集合 `S` の中の辺隣接の列は逆向きにたどれる。 -/
theorem gridCell_path_reverse_necSuf (S : Set (ℤ × ℤ)) {x y : ℤ × ℤ}
    (h : Relation.ReflTransGen (fun a b => a ∈ S ∧ b ∈ S ∧ gridCellAdjacent a b) x y) :
    Relation.ReflTransGen (fun a b => a ∈ S ∧ b ∈ S ∧ gridCellAdjacent a b) y x := by
  let step := fun a b => a ∈ S ∧ b ∈ S ∧ gridCellAdjacent a b
  have hswap : Function.swap step ≤ step := fun a b hab =>
    ⟨hab.2.1, hab.1, gridCellAdjacent_symm hab.2.2⟩
  exact (Relation.ReflTransGen.mono (r := Function.swap step) hswap y x)
    ((Relation.ReflTransGen.swap (r := step) y x) h)

/-- 同じ行で列座標 `c` から `d` までのセルが全て `S` に属すれば、それらは `S` の中の辺隣接の列をなす。 -/
theorem gridCell_row_path_necSuf (S : Set (ℤ × ℤ)) (r c d : ℤ) (hcd : c ≤ d)
    (hrow : ∀ j, c ≤ j → j ≤ d → (r, j) ∈ S) :
    Relation.ReflTransGen (fun a b => a ∈ S ∧ b ∈ S ∧ gridCellAdjacent a b) (r, c) (r, d) := by
  induction d, hcd using Int.leInduction with
  | base => exact Relation.ReflTransGen.refl
  | succ d hcd ih =>
      exact (ih fun j hcj hjd => hrow j hcj (by omega)).tail
        ⟨hrow d hcd (by omega), hrow (d + 1) (by omega) le_rfl, Or.inl ⟨rfl, Or.inr rfl⟩⟩

/-- 本文の段 2 の後半: 通過回数が正の縦辺 `{(r,g),(r+1,g)}` の左のセル `(r,g-1)` は、
`S` に属するなら帯に属する。 -/
theorem left_cell_of_traversed_vertical_edge_mem_band_necSuf
    (n : ℕ) (row col : ℕ → ℤ) (S B : Set (ℤ × ℤ)) (V : ℤ → ℤ → ℕ)
    (hV : ∀ r g, V r g = ∑ k ∈ Finset.range n,
      if joinsRowLevels row r k ∧ col k = g then 1 else 0)
    (hB : ∀ p, p ∈ B ↔ p ∈ S ∧ ∃ k < n,
      p = (row k - 1, col k - 1) ∨ p = (row k - 1, col k) ∨
      p = (row k, col k) ∨ p = (row k, col k - 1))
    (r g : ℤ) (hpos : 0 < V r g) (hS : (r, g - 1) ∈ S) :
    (r, g - 1) ∈ B := by
  rw [hV] at hpos
  obtain ⟨k, hk, hterm⟩ := Finset.sum_pos_iff.mp hpos
  have hcross : joinsRowLevels row r k ∧ col k = g := by
    by_contra h
    simp [h] at hterm
  obtain ⟨hjoin, hcol⟩ := hcross
  refine (hB _).mpr ⟨hS, k, Finset.mem_range.mp hk, ?_⟩
  rcases hjoin with ⟨hr, -⟩ | ⟨hr, -⟩
  · exact Or.inr (Or.inr (Or.inr (by simp [hr, hcol])))
  · exact Or.inl (by simp [hr, hcol])

/-- `claim_interior_cell_set_edge_connected` の必要十分版。 -/
theorem interior_cell_set_edge_connected_necSuf
    (n : ℕ) (row col : ℕ → ℤ) (S B : Set (ℤ × ℤ)) (V : ℤ → ℤ → ℕ)
    (hV : ∀ r g, V r g = ∑ k ∈ Finset.range n,
      if joinsRowLevels row r k ∧ col k = g then 1 else 0)
    (hB : ∀ p, p ∈ B ↔ p ∈ S ∧ ∃ k < n,
      p = (row k - 1, col k - 1) ∨ p = (row k - 1, col k) ∨
      p = (row k, col k) ∨ p = (row k, col k - 1))
    (hBconnected : B.Nonempty ∧ ConnectedBy gridCellAdjacent B)
    (hreach : ∀ r c, (r, c) ∈ S → ∃ g, c < g ∧
      (∀ j, c ≤ j → j < g → (r, j) ∈ S) ∧ 0 < V r g) :
    S.Nonempty ∧ ConnectedBy gridCellAdjacent S := by
  let step := fun a b => a ∈ S ∧ b ∈ S ∧ gridCellAdjacent a b
  have hBS : B ⊆ S := fun p hp => ((hB p).mp hp).1
  -- 段 1
  obtain ⟨base, hbase⟩ := hBconnected.1
  refine ⟨⟨base, hBS hbase⟩, ?_⟩
  -- 段 2
  have htoBand : ∀ x ∈ S, ∃ b ∈ B, Relation.ReflTransGen step x b := by
    rintro ⟨r, c⟩ hx
    obtain ⟨g, hcg, hrow, hpos⟩ := hreach r c hx
    refine ⟨(r, g - 1),
      left_cell_of_traversed_vertical_edge_mem_band_necSuf n row col S B V hV hB r g hpos
        (hrow (g - 1) (by omega) (by omega)), ?_⟩
    exact gridCell_row_path_necSuf S r c (g - 1) (by omega)
      (fun j hcj hjg => hrow j hcj (by omega))
  -- 段 3
  intro x hx y hy
  obtain ⟨bx, hbx, hxbx⟩ := htoBand x hx
  obtain ⟨b_y, hby, hyby⟩ := htoBand y hy
  have hband : Relation.ReflTransGen step bx b_y :=
    (Relation.ReflTransGen.mono (r := fun a b => a ∈ B ∧ b ∈ B ∧ gridCellAdjacent a b)
      (fun _ _ h => ⟨hBS h.1, hBS h.2.1, h.2.2⟩) bx b_y) (hBconnected.2 hbx hby)
  exact hxbx.trans (hband.trans (gridCell_path_reverse_necSuf S hyby))

end Ising2DLambda.NecSuf.KacWard
