/-
「持ち上げ点が相異なる閉路の内側セル集合の補集合は辺連結である」（`claim_exterior_cell_set_edge_connected`）の
必要十分版。

本文の証明の段を同じ順に辿る。
1. 外接長方形の外側 `U` は、内側セルの有界性（引用する主張）により補集合 `S` に含まれる。
2. `U` は辺連結である（左右の列と上下の行に沿う有限列で基準セル `(r_min-1, c_min-1)` へ動く）。
3. 歩道沿いの外側帯 `O` は辺連結（引用する主張）で、列座標が最大の持ち上げ点 `P_j=(a,c_max)` について
   セル `(a,c_max)` は `U` と `O` の両方に属する。ゆえに `U ∪ O` は空でなく辺連結。
4. `S` の任意のセル `(r,c)` は、`U` に属さなければ `c < c_max` で、`J_x` が空なら `(r,c_max) ∈ U` まで、
   空でなければその最小元 `g` について `(r,g-1) ∈ O` まで、隣接差の主張
   （`claim_adjacent_cells_ray_crossing_difference`）で外側にとどまる行の列で届く。
5. 二セルから `U ∪ O` への列をつなぐ。

仮定は、補集合・通過回数・外側帯の定義式（`hS`・`hV`・`hO`）、内側セルの有界性（`hbounded`）、
外側帯の辺連結性（`hOconnected`）、隣接差の主張（`hadjacent`）、列座標の最大値を取る添字の存在
（`hcolMax`、有限集合の最大値）だけである。
-/
import Ising2DLambda.NecSuf.KacWard.InteriorCellSetEdgeConnected

namespace Ising2DLambda.NecSuf.KacWard

open BigOperators

/-- 同じ列で行座標 `r` から `s` までのセルが全て `S` に属すれば、それらは `S` の中の辺隣接の列をなす。 -/
theorem gridCell_col_path_necSuf (S : Set (ℤ × ℤ)) (c r s : ℤ) (hrs : r ≤ s)
    (hcol : ∀ i, r ≤ i → i ≤ s → (i, c) ∈ S) :
    Relation.ReflTransGen (fun a b => a ∈ S ∧ b ∈ S ∧ gridCellAdjacent a b) (r, c) (s, c) := by
  induction s, hrs using Int.leInduction with
  | base => exact Relation.ReflTransGen.refl
  | succ s hrs ih =>
      exact (ih fun i hri his => hcol i hri (by omega)).tail
        ⟨hcol s hrs (by omega), hcol (s + 1) (by omega) le_rfl, Or.inr ⟨rfl, Or.inr rfl⟩⟩

/-- 行・列のどちら向きでも、端点の大小によらず `S` の中の列が得られる。 -/
theorem gridCell_row_path_any_necSuf (S : Set (ℤ × ℤ)) (r c d : ℤ)
    (hrow : ∀ j, (r, j) ∈ S) :
    Relation.ReflTransGen (fun a b => a ∈ S ∧ b ∈ S ∧ gridCellAdjacent a b) (r, c) (r, d) := by
  rcases le_total c d with hcd | hdc
  · exact gridCell_row_path_necSuf S r c d hcd (fun j _ _ => hrow j)
  · exact gridCell_path_reverse_necSuf S
      (gridCell_row_path_necSuf S r d c hdc (fun j _ _ => hrow j))

theorem gridCell_col_path_any_necSuf (S : Set (ℤ × ℤ)) (c r s : ℤ)
    (hcol : ∀ i, (i, c) ∈ S) :
    Relation.ReflTransGen (fun a b => a ∈ S ∧ b ∈ S ∧ gridCellAdjacent a b) (r, c) (s, c) := by
  rcases le_total r s with hrs | hsr
  · exact gridCell_col_path_necSuf S c r s hrs (fun i _ _ => hcol i)
  · exact gridCell_path_reverse_necSuf S
      (gridCell_col_path_necSuf S c s r hsr (fun i _ _ => hcol i))

/-- 本文の段 2: 外接長方形の外側は辺連結である。 -/
theorem outside_rectangle_connected_necSuf (rMin rMax cMin cMax : ℤ) :
    ConnectedBy gridCellAdjacent
      {p : ℤ × ℤ | p.1 < rMin ∨ rMax ≤ p.1 ∨ p.2 < cMin ∨ cMax ≤ p.2} := by
  let U : Set (ℤ × ℤ) := {p | p.1 < rMin ∨ rMax ≤ p.1 ∨ p.2 < cMin ∨ cMax ≤ p.2}
  let base : ℤ × ℤ := (rMin - 1, cMin - 1)
  have hleftCol : ∀ i, (i, cMin - 1) ∈ U := fun i => Or.inr (Or.inr (Or.inl (by omega)))
  have hbottomRow : ∀ j, (rMin - 1, j) ∈ U := fun j => Or.inl (by omega)
  have hreach : ∀ p ∈ U,
      Relation.ReflTransGen (fun a b => a ∈ U ∧ b ∈ U ∧ gridCellAdjacent a b) p base := by
    rintro ⟨r, c⟩ hp
    rcases hp with hr | hr | hc | hc
    · -- 下側: 同じ行で列 `c_min-1` へ、その列で行 `r_min-1` へ
      exact (gridCell_row_path_any_necSuf U r c (cMin - 1) (fun j => Or.inl hr)).trans
        (gridCell_col_path_any_necSuf U (cMin - 1) r (rMin - 1) hleftCol)
    · -- 上側: 同じ行で列 `c_min-1` へ、その列で行 `r_min-1` へ
      exact (gridCell_row_path_any_necSuf U r c (cMin - 1) (fun j => Or.inr (Or.inl hr))).trans
        (gridCell_col_path_any_necSuf U (cMin - 1) r (rMin - 1) hleftCol)
    · -- 左側: 同じ列で行 `r_min-1` へ、その行で列 `c_min-1` へ
      exact (gridCell_col_path_any_necSuf U c r (rMin - 1)
          (fun i => Or.inr (Or.inr (Or.inl hc)))).trans
        (gridCell_row_path_any_necSuf U (rMin - 1) c (cMin - 1) hbottomRow)
    · -- 右側: 同じ列で行 `r_min-1` へ、その行で列 `c_min-1` へ
      exact (gridCell_col_path_any_necSuf U c r (rMin - 1)
          (fun i => Or.inr (Or.inr (Or.inr hc)))).trans
        (gridCell_row_path_any_necSuf U (rMin - 1) c (cMin - 1) hbottomRow)
  intro x hx y hy
  exact (hreach x hx).trans (gridCell_path_reverse_necSuf U (hreach y hy))

/-- 本文の段 4 の奇偶の保存: 隣接差の主張により、間の縦辺の通過回数が全て偶数なら、
行の上で交差数の偶数性は保たれる。 -/
theorem even_crossing_row_preserved_necSuf
    (S : Set (ℤ × ℤ)) (N V : ℤ → ℤ → ℕ)
    (hS : ∀ p, p ∈ S ↔ ¬ Odd (N p.1 p.2))
    (hadjacent : ∀ r c, N r c = N r (c + 1) + V r (c + 1))
    (r c d : ℤ) (hstart : (r, c) ∈ S)
    (heven : ∀ j, c < j → j ≤ d → Even (V r j)) :
    ∀ j, c ≤ j → j ≤ d → (r, j) ∈ S := by
  intro j hcj
  induction j, hcj using Int.leInduction with
  | base => exact fun _ => hstart
  | succ j hcj ih =>
      intro hjd
      have hprev : Even (N r j) := Nat.not_odd_iff_even.mp ((hS (r, j)).mp (ih (by omega)))
      have hcross := heven (j + 1) (by omega) hjd
      have hsplit := hadjacent r j
      refine (hS (r, j + 1)).mpr (Nat.not_odd_iff_even.mpr ?_)
      show Even (N r (j + 1))
      rcases hprev with ⟨q, hq⟩
      rcases hcross with ⟨t, ht⟩
      exact ⟨q - t, by omega⟩

/-- `claim_exterior_cell_set_edge_connected` の必要十分版。 -/
theorem exterior_cell_set_edge_connected_necSuf
    (n : ℕ) (row col : ℕ → ℤ) (S O : Set (ℤ × ℤ)) (N V : ℤ → ℤ → ℕ)
    (rMin rMax cMin cMax : ℤ)
    (hS : ∀ p, p ∈ S ↔ ¬ Odd (N p.1 p.2))
    (hV : ∀ r g, V r g = ∑ k ∈ Finset.range n,
      if joinsRowLevels row r k ∧ col k = g then 1 else 0)
    (hO : ∀ p, p ∈ O ↔ p ∈ S ∧ ∃ k < n,
      p = (row k - 1, col k - 1) ∨ p = (row k - 1, col k) ∨
      p = (row k, col k) ∨ p = (row k, col k - 1))
    (hOconnected : ConnectedBy gridCellAdjacent O)
    (hbounded : ∀ r c, Odd (N r c) → (rMin ≤ r ∧ r < rMax) ∧ (cMin ≤ c ∧ c < cMax))
    (hcolMax : ∃ k < n, col k = cMax)
    (hadjacent : ∀ r c, N r c = N r (c + 1) + V r (c + 1)) :
    S.Nonempty ∧ ConnectedBy gridCellAdjacent S := by
  let U : Set (ℤ × ℤ) := {p | p.1 < rMin ∨ rMax ≤ p.1 ∨ p.2 < cMin ∨ cMax ≤ p.2}
  let step := fun a b => a ∈ S ∧ b ∈ S ∧ gridCellAdjacent a b
  -- 段 1
  have hUS : U ⊆ S := by
    rintro ⟨r, c⟩ hU
    refine (hS (r, c)).mpr fun hodd => ?_
    have hrect := hbounded r c hodd
    change r < rMin ∨ rMax ≤ r ∨ c < cMin ∨ cMax ≤ c at hU
    omega
  have hOS : O ⊆ S := fun p hp => ((hO p).mp hp).1
  -- 段 2
  have hUconnected := outside_rectangle_connected_necSuf rMin rMax cMin cMax
  -- 段 3
  obtain ⟨j, hj, hcolj⟩ := hcolMax
  have hbridgeU : (row j, cMax) ∈ U := Or.inr (Or.inr (Or.inr le_rfl))
  have hbridgeO : (row j, cMax) ∈ O :=
    (hO _).mpr ⟨hUS hbridgeU, j, hj, Or.inr (Or.inr (Or.inl (by rw [hcolj])))⟩
  have hliftU : (fun a b => a ∈ U ∧ b ∈ U ∧ gridCellAdjacent a b) ≤ step :=
    fun _ _ h => ⟨hUS h.1, hUS h.2.1, h.2.2⟩
  have hliftO : (fun a b => a ∈ O ∧ b ∈ O ∧ gridCellAdjacent a b) ≤ step :=
    fun _ _ h => ⟨hOS h.1, hOS h.2.1, h.2.2⟩
  have htoBridge : ∀ b, b ∈ U ∨ b ∈ O → Relation.ReflTransGen step b (row j, cMax) := by
    rintro b (hb | hb)
    · exact (Relation.ReflTransGen.mono hliftU b _) (hUconnected hb hbridgeU)
    · exact (Relation.ReflTransGen.mono hliftO b _) (hOconnected hb hbridgeO)
  refine ⟨⟨(row j, cMax), hUS hbridgeU⟩, ?_⟩
  -- 段 4
  have htoCore : ∀ x ∈ S, ∃ b, (b ∈ U ∨ b ∈ O) ∧ Relation.ReflTransGen step x b := by
    rintro ⟨r, c⟩ hx
    by_cases hxU : (r, c) ∈ U
    · exact ⟨(r, c), Or.inl hxU, Relation.ReflTransGen.refl⟩
    have hc : c < cMax := by
      change ¬ (r < rMin ∨ rMax ≤ r ∨ c < cMin ∨ cMax ≤ c) at hxU
      omega
    let J : ℤ → Prop := fun g => c < g ∧ g ≤ cMax ∧ Odd (V r g)
    by_cases hJ : ∃ g, J g
    · have hbdd : ∃ b : ℤ, ∀ g, J g → b ≤ g := ⟨c + 1, fun g hg => by have := hg.1; omega⟩
      obtain ⟨g, hg, hmin⟩ := Int.exists_least_of_bdd hbdd hJ
      have heven : ∀ i, c < i → i ≤ g - 1 → Even (V r i) := by
        intro i hci hig
        refine Nat.not_odd_iff_even.mp fun hodd => ?_
        have := hmin i ⟨hci, by have := hg.2.1; omega, hodd⟩
        omega
      have hrow := even_crossing_row_preserved_necSuf S N V hS hadjacent r c (g - 1) hx heven
      have hpos : 0 < V r g := by
        rcases hg.2.2 with ⟨q, hq⟩
        omega
      have hlast : (r, g - 1) ∈ S := hrow (g - 1) (by have := hg.1; omega) le_rfl
      refine ⟨(r, g - 1), Or.inr
        (left_cell_of_traversed_vertical_edge_mem_band_necSuf n row col S O V hV hO r g hpos hlast),
        ?_⟩
      exact gridCell_row_path_necSuf S r c (g - 1) (by have := hg.1; omega)
        (fun i hci hig => hrow i hci hig)
    · have heven : ∀ i, c < i → i ≤ cMax → Even (V r i) := fun i hci hic =>
        Nat.not_odd_iff_even.mp fun hodd => hJ ⟨i, hci, hic, hodd⟩
      have hrow := even_crossing_row_preserved_necSuf S N V hS hadjacent r c cMax hx heven
      exact ⟨(r, cMax), Or.inl (Or.inr (Or.inr (Or.inr le_rfl))),
        gridCell_row_path_necSuf S r c cMax hc.le (fun i hci hic => hrow i hci hic)⟩
  -- 段 5
  intro x hx y hy
  obtain ⟨bx, hbx, hxbx⟩ := htoCore x hx
  obtain ⟨b_y, hby, hyby⟩ := htoCore y hy
  exact hxbx.trans ((htoBridge bx hbx).trans
    (gridCell_path_reverse_necSuf S ((hyby).trans (htoBridge b_y hby))))

end Ising2DLambda.NecSuf.KacWard
