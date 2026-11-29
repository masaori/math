/-
節「環」の具体版。本文の二つの定義を、mathlib の `Ring`・`RingHom` を使わず、
本文の組 (R, +_R, ·_R, 0_R, 1_R) のとおりに structure で書く。

  本文のラベル                 このファイル
  def_unital_ring              UnitalRing
  def_ring_homomorphism        IsRingHomomorphism

必要十分版は `NecSuf/MathematicalToolkit/Ring/UnitalRing.lean` に同じ形で置く（二つの定義はどちらも ℂ を含まない）。

章の冒頭の、外から持ち込む記号の四つの定義（def_logic_and_equality_brought_from_outside・def_sets_brought_from_outside・
def_integers_brought_from_outside・def_complex_numbers_brought_from_outside）と、整数の部分集合 ℤ_{≥k} の定義
def_integers_at_least には宣言を置かない。本文が外から持ち込む記号を、
Lean 本体と mathlib の論理・集合・`Int`・`Nat`・`Complex` の記号で受ける。本文の ℤ_{≥0}（𝐙 の部分集合）は `Nat` で表し、
その元を ℤ の元として使うところは `Nat.cast` を通す。使ってよい記号は `lean/mathlib-symbols-defined-or-declared-in-text.txt` に載せる。
論理の記号のブロックが外から持ち込む場合分けによる定義は `ite`・`dite`（決定の手続きは `Decidable` の引数で、どの手続きでも値は
`if_pos`・`if_neg` のとおり P の成否だけで決まる。二元が等しいかどうかの場合分けは `DecidableEq`）で、選択は `Classical.choose` で受ける。
写像の像・単射・全射・全単射の定義（def_image_of_map・def_injective_map・def_surjective_map・def_bijective_map）にも宣言を置かず、
`Set.range`・`Function.Injective`・`Function.Surjective`・`Function.Bijective` で受ける。どれも本文の定義の式と定義として等しい。
-/
namespace CliffordMatrixIsomorphism

universe u v

/-- 本文 `def_unital_ring`：単位元をもつ環 (R, +_R, ·_R, 0_R, 1_R)。
加法の逆元は「存在する」とだけ要求し、逆元を返す写像は組に含めない（本文と同じ）。
乗法の交換法則は仮定しない。 -/
structure UnitalRing (R : Type u) where
  add : R → R → R
  mul : R → R → R
  zero : R
  one : R
  /-- 加法の結合法則 -/
  add_assoc : ∀ x y z : R, add (add x y) z = add x (add y z)
  /-- 加法の交換法則 -/
  add_comm : ∀ x y : R, add x y = add y x
  /-- 加法の単位元 -/
  add_zero : ∀ x : R, add x zero = x
  /-- 加法の逆元 -/
  exists_add_inverse : ∀ x : R, ∃ x' : R, add x x' = zero
  /-- 乗法の結合法則 -/
  mul_assoc : ∀ x y z : R, mul (mul x y) z = mul x (mul y z)
  /-- 乗法の単位元（右） -/
  mul_one : ∀ x : R, mul x one = x
  /-- 乗法の単位元（左） -/
  one_mul : ∀ x : R, mul one x = x
  /-- 分配法則（左） -/
  left_distrib : ∀ x y z : R, mul x (add y z) = add (mul x y) (mul x z)
  /-- 分配法則（右） -/
  right_distrib : ∀ x y z : R, mul (add x y) z = add (mul x z) (mul y z)

/-- 本文 `def_ring_homomorphism`：加法・乗法・乗法の単位元を保つ写像。
加法の単位元を保つことは条件に含めない（本文と同じ）。 -/
structure IsRingHomomorphism {R : Type u} {S : Type v} (r : UnitalRing R) (s : UnitalRing S)
    (φ : R → S) : Prop where
  /-- 加法を保つ -/
  map_add : ∀ x y : R, φ (r.add x y) = s.add (φ x) (φ y)
  /-- 乗法を保つ -/
  map_mul : ∀ x y : R, φ (r.mul x y) = s.mul (φ x) (φ y)
  /-- 乗法の単位元を保つ -/
  map_one : φ r.one = s.one

end CliffordMatrixIsomorphism
