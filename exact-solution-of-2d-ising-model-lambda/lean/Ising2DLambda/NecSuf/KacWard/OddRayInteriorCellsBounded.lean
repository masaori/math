/-
「右半直線との交差奇偶で定めた内側セルは有限個である」（`claim_odd_ray_interior_cells_bounded`）の必要十分版。

本文の証明の段を同じ順に辿る。
1. 行座標の列は閉じていて隣接差が `{-1,0,1}` に属するので、水準横断数の恒等式
   （`claim_integer_sequence_level_crossing`）から `U_r = D_r`。
2. `c < c_min` なら交差数は `U_r + D_r` に等しい（交差数の定義）ので偶数。
3. `c_max ≤ c` なら交差数は零（交差数の定義）。
4. `r < r_min` または `r_max ≤ r` なら交差数は零（交差数の定義）。
5. 交差数が奇数のセルは長方形に入り、長方形は有限集合。

仮定は次だけである。
- `hN`: 交差数の定義式（`def_right_ray_vertical_crossing_count`）。
- `hlevel`: 引用する水準横断数の恒等式の結論。上横断・下横断の数と端点の値は下の定義で書く。
- `hclosed`・`hstep`: 行座標の列が閉じていることと隣接差（本文が持ち上げの終点の主張と
  持ち上げの定義から得る）。
- `hrow`・`hcol`: 四端が座標の最小・最大以下・以上であること（四端の定義）。
格子・辺列・持ち上げの形は使わない。
-/
import Mathlib

namespace Ising2DLambda.NecSuf.KacWard

open BigOperators

/-- 整数列 `a` が水準 `c` を上向きに横断する項の数。 -/
def levelUpCount (n : ℕ) (a : ℕ → ℤ) (c : ℤ) : ℕ :=
  ∑ k ∈ Finset.range n, if a k = c ∧ a (k + 1) = c + 1 then 1 else 0

/-- 整数列 `a` が水準 `c` を下向きに横断する項の数。 -/
def levelDownCount (n : ℕ) (a : ℕ → ℤ) (c : ℤ) : ℕ :=
  ∑ k ∈ Finset.range n, if a k = c + 1 ∧ a (k + 1) = c then 1 else 0

/-- 水準横断数の恒等式の右辺（端点の三場合）。 -/
def levelEndpointValue (c first last : ℤ) : ℤ :=
  if first ≤ c ∧ c < last then 1
  else if last ≤ c ∧ c < first then -1
  else 0

/-- 第 `k` 項が行水準 `r` と `r+1` を結ぶこと。 -/
def joinsRowLevels (row : ℕ → ℤ) (r : ℤ) (k : ℕ) : Prop :=
  (row k = r ∧ row (k + 1) = r + 1) ∨ (row k = r + 1 ∧ row (k + 1) = r)

instance joinsRowLevelsDecidable (row : ℕ → ℤ) (r : ℤ) (k : ℕ) :
    Decidable (joinsRowLevels row r k) := by
  unfold joinsRowLevels
  infer_instance

/-- 本文の段 1: 閉じた列では各水準の上横断数と下横断数が等しい。 -/
theorem closed_level_up_eq_down_necSuf
    (n : ℕ) (a : ℕ → ℤ) (r : ℤ)
    (hlevel : ((levelUpCount n a r : ℕ) : ℤ) - (levelDownCount n a r : ℤ) =
      levelEndpointValue r (a 0) (a n))
    (hclosed : a n = a 0) :
    levelUpCount n a r = levelDownCount n a r := by
  have hend : levelEndpointValue r (a 0) (a n) = 0 := by
    rw [hclosed]
    unfold levelEndpointValue
    split_ifs <;> omega
  rw [hend] at hlevel
  omega

/-- 本文の段 1–5 をまとめた必要十分版: 交差数が奇数のセルは外接長方形に入り、有限個である。 -/
theorem odd_ray_interior_cells_bounded_necSuf
    (n : ℕ) (row col : ℕ → ℤ) (N : ℤ → ℤ → ℕ)
    (hN : ∀ r c, N r c = ∑ k ∈ Finset.range n,
      if joinsRowLevels row r k ∧ c < col k then 1 else 0)
    (hlevel : ∀ (a : ℕ → ℤ) (r : ℤ),
      (∀ k < n, a (k + 1) - a k = -1 ∨ a (k + 1) - a k = 0 ∨ a (k + 1) - a k = 1) →
      ((levelUpCount n a r : ℕ) : ℤ) - (levelDownCount n a r : ℤ) =
        levelEndpointValue r (a 0) (a n))
    (hclosed : row n = row 0)
    (hstep : ∀ k < n, row (k + 1) - row k = -1 ∨
      row (k + 1) - row k = 0 ∨ row (k + 1) - row k = 1)
    (rMin rMax cMin cMax : ℤ)
    (hrow : ∀ k ≤ n, rMin ≤ row k ∧ row k ≤ rMax)
    (hcol : ∀ k < n, cMin ≤ col k ∧ col k ≤ cMax) :
    {p : ℤ × ℤ | Odd (N p.1 p.2)} ⊆ Set.Ico rMin rMax ×ˢ Set.Ico cMin cMax ∧
      {p : ℤ × ℤ | Odd (N p.1 p.2)}.Finite := by
  have odd_ne_zero {m : ℕ} (hm : Odd m) : m ≠ 0 := by
    rcases hm with ⟨k, hk⟩
    omega
  -- 段 1 と段 2: 左側では交差数は U_r + D_r で偶数
  have hleft : ∀ r c, c < cMin → Even (N r c) := by
    intro r c hc
    have hud := closed_level_up_eq_down_necSuf n row r (hlevel row r hstep) hclosed
    have hcount : N r c = levelUpCount n row r + levelDownCount n row r := by
      rw [hN, levelUpCount, levelDownCount, ← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro k hk
      have hright : c < col k := lt_of_lt_of_le hc (hcol k (Finset.mem_range.mp hk)).1
      simp only [joinsRowLevels, hright, and_true]
      split_ifs <;> omega
    rw [hcount, hud]
    exact ⟨levelDownCount n row r, rfl⟩
  -- 段 3: 右側では交差数は零
  have hright : ∀ r c, cMax ≤ c → N r c = 0 := by
    intro r c hc
    rw [hN]
    apply Finset.sum_eq_zero
    intro k hk
    rw [if_neg]
    rintro ⟨-, hlt⟩
    have := (hcol k (Finset.mem_range.mp hk)).2
    omega
  -- 段 4: 下側・上側では交差数は零
  have hbelow : ∀ r c, r < rMin → N r c = 0 := by
    intro r c hr
    rw [hN]
    apply Finset.sum_eq_zero
    intro k hk
    have hklt := Finset.mem_range.mp hk
    rw [if_neg]
    rintro ⟨hcross | hcross, -⟩
    · have := (hrow k hklt.le).1
      omega
    · have := (hrow (k + 1) hklt).1
      omega
  have habove : ∀ r c, rMax ≤ r → N r c = 0 := by
    intro r c hr
    rw [hN]
    apply Finset.sum_eq_zero
    intro k hk
    have hklt := Finset.mem_range.mp hk
    rw [if_neg]
    rintro ⟨hcross | hcross, -⟩
    · have := (hrow (k + 1) hklt).2
      omega
    · have := (hrow k hklt.le).2
      omega
  -- 段 5: 包含と有限性
  have hsubset : {p : ℤ × ℤ | Odd (N p.1 p.2)} ⊆ Set.Ico rMin rMax ×ˢ Set.Ico cMin cMax := by
    rintro ⟨r, c⟩ hodd
    change Odd (N r c) at hodd
    refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
    · by_contra h
      exact odd_ne_zero hodd (hbelow r c (lt_of_not_ge h))
    · by_contra h
      exact odd_ne_zero hodd (habove r c (le_of_not_gt h))
    · by_contra h
      exact (Nat.not_odd_iff_even.mpr (hleft r c (lt_of_not_ge h))) hodd
    · by_contra h
      exact odd_ne_zero hodd (hright r c (le_of_not_gt h))
  exact ⟨hsubset, Set.Finite.subset
    (Set.Finite.prod (Set.finite_Ico rMin rMax) (Set.finite_Ico cMin cMax)) hsubset⟩

end Ising2DLambda.NecSuf.KacWard
