/-
「閉歩道の族の二次符号の積は切断線偶奇の和の二次符号と台の交差数で書ける」
（`claim_walk_family_quadratic_sign_product`）の必要十分版。

具体版 `torusQuadraticSign_walkFamily` と同じ段を辿る。
- 切断線偶奇（`horizontalCutSum_support_eq_seamParity_necSuf`・`verticalCutSum_support_eq_seamParity_necSuf`）:
  台の切断線上の係数和を、有限和の順序交換、一つの辺の係数の行（列）にわたる和が切断線の指示子であること、
  台の元を歩道の添字で数え直す再添字付け（辺の標識の単射性）、二を法とした和の順に読む。
- 先頭の台と残りの台の交差数の和（`intersection_sum_seamParity_necSuf`）: 族の長さについての帰納法で、
  台が偶辺鎖であること（`claim_disjoint_walk_mutual_crossing_intersection`）と
  `claim_even_edge_chain_intersection` を各項へ当てる。
- 主張（`walk_family_quadratic_sign_product_necSuf`）: 族の長さについての帰納法。帰納の一歩は、
  偶奇の和を排他的論理和に分け、`claim_torus_quadratic_sign_polarization` の必要十分版
  `quadraticSign_polarization_necSuf` を当て、指数を二を法として読み直し、帰納法の仮定を使い、
  先頭と残りの交差数の和と `(−1)` の冪の指数の `𝔽₂` での和で整理する。

格子・辺の向き・閉歩道の非後退性は使わない。使うのは次だけである。
- 歩道 `δ` の辺の添字の有限集合 `ι δ` と辺の標識 `edge δ`。台は標識の像 `univ.image (edge δ)`。
- 辺の行・列の座標 `row`・`col`（有限集合 `R` の元）、横辺・縦辺の述語 `horiz`・`vert`、切断線の座標 `c`。
  台の係数（`def_even_edge_chain_intersection`）はこれらの指示子の台にわたる和。
- 辺ごとの切断線の指示子 `sH`・`sV`（`def_seam_parities`）と、それが座標の指示子であること。
  切断線偶奇は添字にわたる和の二を法とした余り。
- 符号の値の住処 `K` は可換環。積の並べ替え（帰納の最後の段）に可換性が要る。
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring
import Ising2DLambda.NecSuf.KacWard.ArfFourierSignProjection
import Ising2DLambda.NecSuf.KacWard.QuadraticSignPolarization

namespace Ising2DLambda.NecSuf.KacWard

open Finset

/-- `(−1)` の冪の指数は二を法として読める。 -/
theorem neg_one_pow_mod_two_necSuf {K : Type*} [Ring K] (n : ℕ) :
    (-1 : K) ^ n = (-1 : K) ^ (n % 2) := by
  conv_lhs => rw [← Nat.mod_add_div n 2]
  rw [pow_add, pow_mul, neg_one_sq, one_pow, mul_one]

/-- `𝔽₂` の和を指数にした `(−1)` の冪は積に分かれる。 -/
theorem neg_one_pow_zmod_two_val_add_necSuf {K : Type*} [Ring K] (x y : ZMod 2) :
    (-1 : K) ^ (x + y).val = (-1 : K) ^ x.val * (-1 : K) ^ y.val := by
  rw [ZMod.val_add, ← pow_add, ← neg_one_pow_mod_two_necSuf]

/-- 自然数を `𝔽₂` へ送ってから指数にしても `(−1)` の冪は変わらない。 -/
theorem neg_one_pow_natCast_zmod_two_val_necSuf {K : Type*} [Ring K] (n : ℕ) :
    (-1 : K) ^ ((n : ZMod 2)).val = (-1 : K) ^ n := by
  rw [ZMod.val_natCast, ← neg_one_pow_mod_two_necSuf]

/-- 二を法とした和の真偽値の偶奇は、各項の真偽値の排他的論理和である。 -/
theorem decide_add_mod_two_eq_one_necSuf (x y : ℕ) :
    decide ((x + y) % 2 = 1) = xor (decide (x % 2 = 1)) (decide (y % 2 = 1)) := by
  rcases Nat.mod_two_eq_zero_or_one x with hx | hx <;>
    rcases Nat.mod_two_eq_zero_or_one y with hy | hy <;>
    simp [Nat.add_mod, hx, hy]

/-- 偶奇の真偽値を自然数へ戻すと二を法とした余りになる。 -/
theorem decide_mod_two_eq_one_toNat_necSuf (x : ℕ) : (decide (x % 2 = 1)).toNat = x % 2 := by
  rcases Nat.mod_two_eq_zero_or_one x with hx | hx <;> simp [hx]

/-- 符号 `sign` の整数値を `K` へ送る写像は、排他的論理和を積へ移す（整数指数の加法則）。 -/
theorem sign_cast_xor_necSuf {K : Type*} [Ring K] (p r : Bool) :
    ((sign (xor p r) : ℤ) : K) = ((sign p : ℤ) : K) * ((sign r : ℤ) : K) := by
  cases p <;> cases r <;> simp [sign]

/-- 交差項の偶奇 `h₁v₂ ⊕ h₂v₁` の符号は、整数の指数 `h₁v₂ + h₂v₁` による `(−1)` の冪に等しい。 -/
theorem sign_cast_xor_and_necSuf {K : Type*} [Ring K] (h₁ v₂ h₂ v₁ : Bool) :
    ((sign (xor (h₁ && v₂) (h₂ && v₁)) : ℤ) : K) =
      (-1 : K) ^ (h₁.toNat * v₂.toNat + h₂.toNat * v₁.toNat) := by
  cases h₁ <;> cases v₂ <;> cases h₂ <;> cases v₁ <;> simp [sign]

/-- 台の対ごとの交差数の和 `Σ_{i<j} I(C_i, C_j)`（先頭と残りの和に、残りの対の和を足す）。 -/
def walkPairIntersectionSum {E : Type*} (I : Finset E → Finset E → ZMod 2) :
    List (Finset E) → ZMod 2
  | [] => 0
  | C :: Cs => (Cs.map fun D => I C D).sum + walkPairIntersectionSum I Cs

/-- 一つの辺について、真ん中の座標にわたる指示子 `[p ∧ row = i ∧ col = c]` の和は `[p ∧ col = c]`。 -/
theorem sum_middle_indicator_necSuf {E R : Type*} [Fintype R] [DecidableEq R]
    (p : E → Prop) [DecidablePred p] (row col : E → R) (c : R) (e : E) :
    (∑ i, (if p e ∧ row e = i ∧ col e = c then (1 : ZMod 2) else 0)) =
      if p e ∧ col e = c then 1 else 0 := by
  by_cases h1 : p e <;> by_cases h2 : col e = c <;> simp [h1, h2, Finset.sum_ite_eq]

/-- 一つの辺について、最後の座標にわたる指示子 `[p ∧ row = c ∧ col = j]` の和は `[p ∧ row = c]`。 -/
theorem sum_last_indicator_necSuf {E R : Type*} [Fintype R] [DecidableEq R]
    (p : E → Prop) [DecidablePred p] (row col : E → R) (c : R) (e : E) :
    (∑ j, (if p e ∧ row e = c ∧ col e = j then (1 : ZMod 2) else 0)) =
      if p e ∧ row e = c then 1 else 0 := by
  by_cases h1 : p e <;> by_cases h2 : row e = c <;> simp [h1, h2, Finset.sum_ite_eq]

/-- 切断線偶奇: 辺の標識が相異なる歩道の台の横の切断線上の係数和は、歩道の横の切断線偶奇に等しい。 -/
theorem horizontalCutSum_support_eq_seamParity_necSuf {E ι R : Type*} [DecidableEq E] [Fintype ι]
    [Fintype R] [DecidableEq R] (edge : ι → E)
    -- 歩道の無向辺の標識は相異なる（主張の前提）。台の元を歩道の添字で数え直すのに要る。
    (hinj : Function.Injective edge)
    (horiz : E → Prop) [DecidablePred horiz] (row col : E → R) (c : R) (s : E → ℕ)
    -- 横の切断線の指示子は「横辺で列が切断線の列 `c`」の指示子である（`def_seam_parities`）。
    -- 格子の座標（列の番号と剰余類の対応）を持たないので削れない。
    (hs : ∀ e, (s e : ZMod 2) = if horiz e ∧ col e = c then 1 else 0) :
    (∑ i, ∑ e ∈ univ.image edge, (if horiz e ∧ row e = i ∧ col e = c then (1 : ZMod 2) else 0)) =
      (((∑ k, s (edge k)) % 2 : ℕ) : ZMod 2) := by
  calc (∑ i, ∑ e ∈ univ.image edge, (if horiz e ∧ row e = i ∧ col e = c then (1 : ZMod 2) else 0))
      -- 有限和の順序交換
      = ∑ e ∈ univ.image edge, ∑ i, (if horiz e ∧ row e = i ∧ col e = c then (1 : ZMod 2) else 0) :=
        Finset.sum_comm
      -- 行の添字にわたる和は切断線上の横辺の指示子
    _ = ∑ e ∈ univ.image edge, (s e : ZMod 2) := Finset.sum_congr rfl fun e _ => by
        rw [sum_middle_indicator_necSuf horiz row col c e, hs e]
      -- 台の元を歩道の添字で数え直す（辺の標識の単射性）
    _ = ∑ k, (s (edge k) : ZMod 2) := Finset.sum_image fun k _ l _ h => hinj h
      -- 切断線偶奇の定義（二を法とした和）
    _ = (((∑ k, s (edge k)) % 2 : ℕ) : ZMod 2) := by
        rw [ZMod.natCast_mod, Nat.cast_sum]

/-- 切断線偶奇: 辺の標識が相異なる歩道の台の縦の切断線上の係数和は、歩道の縦の切断線偶奇に等しい。 -/
theorem verticalCutSum_support_eq_seamParity_necSuf {E ι R : Type*} [DecidableEq E] [Fintype ι]
    [Fintype R] [DecidableEq R] (edge : ι → E)
    -- 歩道の無向辺の標識は相異なる（主張の前提）。
    (hinj : Function.Injective edge)
    (vert : E → Prop) [DecidablePred vert] (row col : E → R) (c : R) (s : E → ℕ)
    -- 縦の切断線の指示子は「縦辺で行が切断線の行 `c`」の指示子である（`def_seam_parities`）。
    -- 格子の座標を持たないので削れない。
    (hs : ∀ e, (s e : ZMod 2) = if vert e ∧ row e = c then 1 else 0) :
    (∑ j, ∑ e ∈ univ.image edge, (if vert e ∧ row e = c ∧ col e = j then (1 : ZMod 2) else 0)) =
      (((∑ k, s (edge k)) % 2 : ℕ) : ZMod 2) := by
  calc (∑ j, ∑ e ∈ univ.image edge, (if vert e ∧ row e = c ∧ col e = j then (1 : ZMod 2) else 0))
      -- 有限和の順序交換
      = ∑ e ∈ univ.image edge, ∑ j, (if vert e ∧ row e = c ∧ col e = j then (1 : ZMod 2) else 0) :=
        Finset.sum_comm
      -- 列の添字にわたる和は切断線上の縦辺の指示子
    _ = ∑ e ∈ univ.image edge, (s e : ZMod 2) := Finset.sum_congr rfl fun e _ => by
        rw [sum_last_indicator_necSuf vert row col c e, hs e]
      -- 台の元を歩道の添字で数え直す（辺の標識の単射性）
    _ = ∑ k, (s (edge k) : ZMod 2) := Finset.sum_image fun k _ l _ h => hinj h
      -- 切断線偶奇の定義（二を法とした和）
    _ = (((∑ k, s (edge k)) % 2 : ℕ) : ZMod 2) := by
        rw [ZMod.natCast_mod, Nat.cast_sum]

/-- 有限辺鎖 `C` の横の切断線上の係数和（`def_even_edge_chain_intersection` の係数の、切断線の列での和）。 -/
def horizontalCutSum {E R : Type*} [Fintype R] [DecidableEq R] (horiz : E → Prop)
    [DecidablePred horiz] (row col : E → R) (c : R) (C : Finset E) : ZMod 2 :=
  ∑ i, ∑ e ∈ C, (if horiz e ∧ row e = i ∧ col e = c then (1 : ZMod 2) else 0)

/-- 有限辺鎖 `C` の縦の切断線上の係数和。 -/
def verticalCutSum {E R : Type*} [Fintype R] [DecidableEq R] (vert : E → Prop)
    [DecidablePred vert] (row col : E → R) (c : R) (C : Finset E) : ZMod 2 :=
  ∑ j, ∑ e ∈ C, (if vert e ∧ row e = c ∧ col e = j then (1 : ZMod 2) else 0)

/-- 一つの台 `C_δ` と族の台 `C_i` の交差数の和は `h(δ) Σ_i v(δ_i) + v(δ) Σ_i h(δ_i)`（`𝔽₂`）。 -/
theorem intersection_sum_seamParity_necSuf {W E R : Type*} [DecidableEq E] [Fintype R]
    [DecidableEq R] (ι : W → Type*) [∀ δ, Fintype (ι δ)] (edge : ∀ δ, ι δ → E)
    (horiz vert : E → Prop) [DecidablePred horiz] [DecidablePred vert] (row col : E → R) (c : R)
    (sH sV : E → ℕ)
    -- 切断線の指示子と座標の関係（`horizontalCutSum_support_eq_seamParity_necSuf` の `hs`）。
    (hsH : ∀ e, (sH e : ZMod 2) = if horiz e ∧ col e = c then 1 else 0)
    (hsV : ∀ e, (sV e : ZMod 2) = if vert e ∧ row e = c then 1 else 0)
    (even : Finset E → Prop) (I : Finset E → Finset E → ZMod 2)
    -- 辺の標識が相異なる閉歩道の台は偶辺鎖（`claim_disjoint_walk_mutual_crossing_intersection`）。
    (heven : ∀ δ, Function.Injective (edge δ) → even (univ.image (edge δ)))
    -- 偶辺鎖の交差数は切断線上の係数和で書ける（`claim_even_edge_chain_intersection`）。
    (hI : ∀ C D, even C → even D →
      I C D = horizontalCutSum horiz row col c C * verticalCutSum vert row col c D +
        verticalCutSum vert row col c C * horizontalCutSum horiz row col c D)
    (δ : W) (hδ : Function.Injective (edge δ)) (δs : List W)
    (hδs : ∀ η ∈ δs, Function.Injective (edge η)) :
    ((δs.map fun η => univ.image (edge η)).map fun D => I (univ.image (edge δ)) D).sum =
      (((∑ k, sH (edge δ k)) % 2 * (δs.map fun η => (∑ k, sV (edge η k)) % 2).sum +
          (∑ k, sV (edge δ k)) % 2 * (δs.map fun η => (∑ k, sH (edge η k)) % 2).sum : ℕ) :
        ZMod 2) := by
  induction δs with
  | nil => simp
  | cons η δs ih =>
    have hη := hδs η (List.mem_cons_self ..)
    have hrest : ∀ η' ∈ δs, Function.Injective (edge η') :=
      fun η' h => hδs η' (List.mem_cons_of_mem _ h)
    have hIη : I (univ.image (edge δ)) (univ.image (edge η)) =
        (((∑ k, sH (edge δ k)) % 2 * ((∑ k, sV (edge η k)) % 2) +
          (∑ k, sV (edge δ k)) % 2 * ((∑ k, sH (edge η k)) % 2) : ℕ) : ZMod 2) := by
      calc I (univ.image (edge δ)) (univ.image (edge η))
          -- 台は偶辺鎖なので交差数は切断線上の係数和で書ける
          = horizontalCutSum horiz row col c (univ.image (edge δ)) *
                verticalCutSum vert row col c (univ.image (edge η)) +
              verticalCutSum vert row col c (univ.image (edge δ)) *
                horizontalCutSum horiz row col c (univ.image (edge η)) :=
            hI _ _ (heven δ hδ) (heven η hη)
          -- 切断線上の係数和は歩道の切断線偶奇
        _ = (((∑ k, sH (edge δ k)) % 2 : ℕ) : ZMod 2) * (((∑ k, sV (edge η k)) % 2 : ℕ) : ZMod 2) +
              (((∑ k, sV (edge δ k)) % 2 : ℕ) : ZMod 2) *
                (((∑ k, sH (edge η k)) % 2 : ℕ) : ZMod 2) := by
            rw [horizontalCutSum, verticalCutSum, horizontalCutSum, verticalCutSum,
              horizontalCutSum_support_eq_seamParity_necSuf (edge δ) hδ horiz row col c sH hsH,
              verticalCutSum_support_eq_seamParity_necSuf (edge η) hη vert row col c sV hsV,
              verticalCutSum_support_eq_seamParity_necSuf (edge δ) hδ vert row col c sV hsV,
              horizontalCutSum_support_eq_seamParity_necSuf (edge η) hη horiz row col c sH hsH]
        _ = _ := by push_cast; ring
    simp only [List.map_cons, List.sum_cons]
    rw [ih hrest, hIη]
    push_cast
    ring

/-- 「`claim_torus_quadratic_sign_polarization` の反復」: 辺の標識が相異なる歩道の族について
`χ_{a,b}(⊕_i h(δ_i), ⊕_i v(δ_i)) = (−1)^{Σ_{i<j} I(C_i, C_j)} Π_i χ_{a,b}(h(δ_i), v(δ_i))`。 -/
theorem walk_family_quadratic_sign_product_necSuf {K W E R : Type*} [CommRing K]
    [DecidableEq E] [Fintype R] [DecidableEq R] (a b : Bool)
    (ι : W → Type*) [∀ δ, Fintype (ι δ)] (edge : ∀ δ, ι δ → E)
    (horiz vert : E → Prop) [DecidablePred horiz] [DecidablePred vert] (row col : E → R) (c : R)
    (sH sV : E → ℕ)
    -- 切断線の指示子と座標の関係（`horizontalCutSum_support_eq_seamParity_necSuf` の `hs`）。
    (hsH : ∀ e, (sH e : ZMod 2) = if horiz e ∧ col e = c then 1 else 0)
    (hsV : ∀ e, (sV e : ZMod 2) = if vert e ∧ row e = c then 1 else 0)
    (even : Finset E → Prop) (I : Finset E → Finset E → ZMod 2)
    -- 辺の標識が相異なる閉歩道の台は偶辺鎖（`claim_disjoint_walk_mutual_crossing_intersection`）。
    (heven : ∀ δ, Function.Injective (edge δ) → even (univ.image (edge δ)))
    -- 偶辺鎖の交差数は切断線上の係数和で書ける（`claim_even_edge_chain_intersection`）。
    (hI : ∀ C D, even C → even D →
      I C D = horizontalCutSum horiz row col c C * verticalCutSum vert row col c D +
        verticalCutSum vert row col c C * horizontalCutSum horiz row col c D)
    (δs : List W)
    -- 各歩道の無向辺の標識は相異なる（主張の前提）。
    (hδs : ∀ δ ∈ δs, Function.Injective (edge δ)) :
    ((sign (quadraticParity a b
        (decide ((δs.map fun δ => (∑ k, sH (edge δ k)) % 2).sum % 2 = 1))
        (decide ((δs.map fun δ => (∑ k, sV (edge δ k)) % 2).sum % 2 = 1))) : ℤ) : K) =
      (-1 : K) ^ (walkPairIntersectionSum I (δs.map fun δ => univ.image (edge δ))).val *
        (δs.map fun δ => ((sign (quadraticParity a b
          (decide ((∑ k, sH (edge δ k)) % 2 = 1))
          (decide ((∑ k, sV (edge δ k)) % 2 = 1))) : ℤ) : K)).prod := by
  induction δs with
  | nil =>
    -- 空の族: χ_{a,b}(0, 0) = 1、空の和と空の積
    cases a <;> cases b <;> simp [walkPairIntersectionSum, sign, quadraticParity]
  | cons δ δs ih =>
    have hδ := hδs δ (List.mem_cons_self ..)
    have hrest : ∀ η ∈ δs, Function.Injective (edge η) :=
      fun η h => hδs η (List.mem_cons_of_mem _ h)
    set hδ1 := (∑ k, sH (edge δ k)) % 2 with hhδ1
    set vδ1 := (∑ k, sV (edge δ k)) % 2 with hvδ1
    set H := (δs.map fun η => (∑ k, sH (edge η k)) % 2).sum with hH
    set V := (δs.map fun η => (∑ k, sV (edge η k)) % 2).sum with hV
    -- 切断線偶奇は二未満なので、その真偽値は二を法とした偶奇の真偽値に等しい
    have hd1 : decide (hδ1 = 1) = decide (hδ1 % 2 = 1) := by rw [hhδ1, Nat.mod_mod]
    have hd2 : decide (vδ1 = 1) = decide (vδ1 % 2 = 1) := by rw [hvδ1, Nat.mod_mod]
    calc ((sign (quadraticParity a b
          (decide (((δ :: δs).map fun η => (∑ k, sH (edge η k)) % 2).sum % 2 = 1))
          (decide (((δ :: δs).map fun η => (∑ k, sV (edge η k)) % 2).sum % 2 = 1))) : ℤ) : K)
        -- 先頭の歩道と残りの族の和に分け、偶奇を排他的論理和で書く
        = ((sign (quadraticParity a b (xor (decide (hδ1 % 2 = 1)) (decide (H % 2 = 1)))
            (xor (decide (vδ1 % 2 = 1)) (decide (V % 2 = 1)))) : ℤ) : K) := by
          have e1 : decide (((δ :: δs).map fun η => (∑ k, sH (edge η k)) % 2).sum % 2 = 1) =
              xor (decide (hδ1 % 2 = 1)) (decide (H % 2 = 1)) := by
            rw [← decide_add_mod_two_eq_one_necSuf]
            simp [hH, hhδ1]
          have e2 : decide (((δ :: δs).map fun η => (∑ k, sV (edge η k)) % 2).sum % 2 = 1) =
              xor (decide (vδ1 % 2 = 1)) (decide (V % 2 = 1)) := by
            rw [← decide_add_mod_two_eq_one_necSuf]
            simp [hV, hvδ1]
          rw [e1, e2]
        -- claim_torus_quadratic_sign_polarization
      _ = ((sign (quadraticParity a b (decide (hδ1 % 2 = 1)) (decide (vδ1 % 2 = 1))) : ℤ) : K) *
            ((sign (quadraticParity a b (decide (H % 2 = 1)) (decide (V % 2 = 1))) : ℤ) : K) *
            ((sign (xor (decide (hδ1 % 2 = 1) && decide (V % 2 = 1))
              (decide (H % 2 = 1) && decide (vδ1 % 2 = 1))) : ℤ) : K) :=
          quadraticSign_polarization_necSuf (M := K) xor (· && ·)
            Bool.xor_comm Bool.xor_assoc Bool.and_xor_distrib_left Bool.and_xor_distrib_right
            (fun p => ((sign p : ℤ) : K)) sign_cast_xor_necSuf (!a) (!b) _ _ _ _
        -- 指数を二を法として読み直す
      _ = ((sign (quadraticParity a b (decide (hδ1 = 1)) (decide (vδ1 = 1))) : ℤ) : K) *
            ((sign (quadraticParity a b (decide (H % 2 = 1)) (decide (V % 2 = 1))) : ℤ) : K) *
            (-1 : K) ^ (hδ1 * V + vδ1 * H) := by
          rw [sign_cast_xor_and_necSuf]
          simp only [decide_mod_two_eq_one_toNat_necSuf]
          rw [← hd1, ← hd2]
          congr 1
          rw [neg_one_pow_mod_two_necSuf (hδ1 * V + vδ1 * H),
            neg_one_pow_mod_two_necSuf (hδ1 % 2 * (V % 2) + H % 2 * (vδ1 % 2))]
          congr 1
          simp only [Nat.add_mod, Nat.mul_mod, Nat.mod_mod]
          ring_nf
        -- 残りの族への帰納法の仮定
      _ = ((sign (quadraticParity a b (decide (hδ1 = 1)) (decide (vδ1 = 1))) : ℤ) : K) *
            ((-1 : K) ^ (walkPairIntersectionSum I (δs.map fun η => univ.image (edge η))).val *
              (δs.map fun η => ((sign (quadraticParity a b
                (decide ((∑ k, sH (edge η k)) % 2 = 1))
                (decide ((∑ k, sV (edge η k)) % 2 = 1))) : ℤ) : K)).prod) *
            (-1 : K) ^ (hδ1 * V + vδ1 * H) := by
          rw [ih hrest]
        -- claim_even_edge_chain_intersection（先頭と残りの交差数の和）と (−1) の冪の指数の 𝔽₂ での和
      _ = (-1 : K) ^ (walkPairIntersectionSum I
              ((δ :: δs).map fun η => univ.image (edge η))).val *
            ((δ :: δs).map fun η => ((sign (quadraticParity a b
              (decide ((∑ k, sH (edge η k)) % 2 = 1))
              (decide ((∑ k, sV (edge η k)) % 2 = 1))) : ℤ) : K)).prod := by
          simp only [List.map_cons, walkPairIntersectionSum, List.prod_cons]
          rw [intersection_sum_seamParity_necSuf ι edge horiz vert row col c sH sV hsH hsV even I heven hI
              δ hδ δs hrest, neg_one_pow_zmod_two_val_add_necSuf,
            neg_one_pow_natCast_zmod_two_val_necSuf]
          ring

end Ising2DLambda.NecSuf.KacWard
