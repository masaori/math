/-
「隣接セルの交差奇偶と共有辺の通過奇偶」の必要十分版。

横方向の等式に必要なのは、整数位置が `c` より右にあるという条件を
`c + 1` にある場合と、さらに右にある場合へ分ける有限和の分割だけである。
上下方向の合同式は、本文の証明の二段（半直線の指示値列の閉性と水準横断数の恒等式から境界を横切る
項の総数が偶数であること、単位格子歩からその総数が下側・上側・共有辺の三つの個数の和へ分割されること）を
この必要十分版の中で示す。
-/
import Ising2DLambda.NecSuf.KacWard.OddRayInteriorCellsBounded

namespace Ising2DLambda.NecSuf.KacWard

open BigOperators

/-- 整数位置の右側条件を、次の位置とそのさらに右へ分割する。 -/
theorem integer_tail_sum_split_necSuf
    (n : ℕ) (active : ℕ → Prop) [DecidablePred active]
    (position : ℕ → ℤ) (c : ℤ) :
    (∑ k ∈ Finset.range n, if active k ∧ c < position k then 1 else 0) =
      (∑ k ∈ Finset.range n, if active k ∧ position k = c + 1 then 1 else 0) +
      (∑ k ∈ Finset.range n, if active k ∧ c + 1 < position k then 1 else 0) := by
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro k _
  by_cases ha : active k <;> by_cases heq : position k = c + 1 <;>
    by_cases hlt : c + 1 < position k <;> simp [ha, heq, hlt] <;> omega

/-- 第 `k` 項が列水準 `c` と `c+1` を結ぶこと。 -/
def joinsColLevels (col : ℕ → ℤ) (c : ℤ) (k : ℕ) : Prop :=
  (col k = c ∧ col (k + 1) = c + 1) ∨ (col k = c + 1 ∧ col (k + 1) = c)

instance joinsColLevelsDecidable (col : ℕ → ℤ) (c : ℤ) (k : ℕ) :
    Decidable (joinsColLevels col c k) := by
  unfold joinsColLevels
  infer_instance

/-- 行 `i` の半直線 `{(i,j) | c < j}` に属することの指示値列 `s`。 -/
def rayIndicator (row col : ℕ → ℤ) (i c : ℤ) (k : ℕ) : ℤ :=
  if row k = i ∧ c < col k then 1 else 0

/-- `claim_vertically_adjacent_cells_boundary_parity` の必要十分版。

本文の証明の二段を辿る。
1. 指示値列 `s` の隣接差は `{-1,0,1}` に属し、`s` は閉じているので、水準横断数の恒等式
   （`claim_integer_sequence_level_crossing`）から `X = U_0(s) + D_0(s) = 2 D_0(s)` は偶数。
2. 各歩は縦または横の単位辺なので、ちょうど一端だけが半直線に属する項は、下側の縦辺・上側の縦辺・
   共有横辺の互いに素な三種類に尽き、`X = N_{r,c} + N_{r+1,c} + H_{r+1,c}`。

仮定は、三つの数の定義式（`hNlow`・`hNup`・`hH`）、引用する水準横断数の恒等式（`hlevel`）、
持ち上げの終点が始点に一致すること（`hclosedRow`・`hclosedCol`、本文は持ち上げの終点の主張から得る）、
各歩が単位格子辺であること（`hunit`、持ち上げの定義）だけである。 -/
theorem vertically_adjacent_cells_boundary_parity_necSuf
    (n : ℕ) (row col : ℕ → ℤ) (r c : ℤ) (Nlow Nup H : ℕ)
    (hNlow : Nlow = ∑ k ∈ Finset.range n,
      if joinsRowLevels row r k ∧ c < col k then 1 else 0)
    (hNup : Nup = ∑ k ∈ Finset.range n,
      if joinsRowLevels row (r + 1) k ∧ c < col k then 1 else 0)
    (hH : H = ∑ k ∈ Finset.range n,
      if joinsColLevels col c k ∧ row k = r + 1 then 1 else 0)
    (hlevel : ∀ (a : ℕ → ℤ) (v : ℤ),
      (∀ k < n, a (k + 1) - a k = -1 ∨ a (k + 1) - a k = 0 ∨ a (k + 1) - a k = 1) →
      ((levelUpCount n a v : ℕ) : ℤ) - (levelDownCount n a v : ℤ) =
        levelEndpointValue v (a 0) (a n))
    (hclosedRow : row n = row 0) (hclosedCol : col n = col 0)
    (hunit : ∀ k < n,
      (row (k + 1) = row k + 1 ∧ col (k + 1) = col k) ∨
      (row (k + 1) = row k - 1 ∧ col (k + 1) = col k) ∨
      (row (k + 1) = row k ∧ col (k + 1) = col k + 1) ∨
      (row (k + 1) = row k ∧ col (k + 1) = col k - 1)) :
    (Nlow + Nup) % 2 = H % 2 := by
  -- 段 1: 指示値列の隣接差と閉性から X は偶数
  have hstep : ∀ k < n,
      rayIndicator row col (r + 1) c (k + 1) - rayIndicator row col (r + 1) c k = -1 ∨
      rayIndicator row col (r + 1) c (k + 1) - rayIndicator row col (r + 1) c k = 0 ∨
      rayIndicator row col (r + 1) c (k + 1) - rayIndicator row col (r + 1) c k = 1 := by
    intro k _
    unfold rayIndicator
    split_ifs <;> omega
  have hsclosed : rayIndicator row col (r + 1) c n = rayIndicator row col (r + 1) c 0 := by
    simp only [rayIndicator, hclosedRow, hclosedCol]
  have hud : levelUpCount n (rayIndicator row col (r + 1) c) 0 =
      levelDownCount n (rayIndicator row col (r + 1) c) 0 :=
    closed_level_up_eq_down_necSuf n _ 0 (hlevel _ 0 hstep) hsclosed
  -- 段 2: 境界を横切る項の三種類への分割
  have hpartition : levelUpCount n (rayIndicator row col (r + 1) c) 0 +
      levelDownCount n (rayIndicator row col (r + 1) c) 0 = Nlow + Nup + H := by
    rw [hNlow, hNup, hH]
    unfold levelUpCount levelDownCount
    rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro k hk
    have hklt := Finset.mem_range.mp hk
    have hk1 := hunit k hklt
    clear hNlow hNup hH hlevel hclosedRow hclosedCol hunit hstep hsclosed hud hk
    rcases hk1 with h | h | h | h <;>
      simp only [rayIndicator, joinsRowLevels, joinsColLevels] <;>
      split_ifs <;> omega
  omega

/-- An odd shared-edge count makes exactly one adjacent cell parity odd. -/
theorem odd_shared_edge_separates_cells_necSuf
    (lower upper shared : ℕ)
    (hparity : (lower + upper) % 2 = shared % 2)
    (hodd : Odd shared) :
    (Odd lower ∧ ¬ Odd upper) ∨ (¬ Odd lower ∧ Odd upper) := by
  simp only [Nat.odd_iff]
  have hshared := Nat.odd_iff.mp hodd
  omega

end Ising2DLambda.NecSuf.KacWard
