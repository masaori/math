/-
# ℂ は体をなす（**具体版**）

正本: `structured-latex/content/000_calculation_formulae_20_29.ts`
（`calculation_formulae_025_claim_complex_numbers_form_a_field`、ラベル **`complex_numbers_form_a_field`**）

## 人手証明との対応

人手は体の公理を 5 つに分け（加法の群構造・積のモノイド構造・分配律・単位元と零元の相違・逆元の存在）、
加法の 4 つの性質・`−z` と `(−1_ℂ)·z` の一致・左右の分配律・単位元と零元の相違をそれぞれ一続きの鎖で示す。
Lean では鎖ごとに定理を一つ置き（名前に `chain` を含む）、主張 `complex_numbers_form_a_field` がそれらを 5 つの組にまとめる。

| 人手 | Lean |
| --- | --- |
| 準備: `(a, b), (c, d), (e, f) ∈ ℂ`（`a, …, f ∈ ℝ`） | 各鎖の `obtain ⟨a, b⟩ := z` ほか |
| 加法の結合律の 5 行の鎖 | `complex_numbers_form_a_field_chain_add_assoc` |
| 加法の可換律の 3 行の鎖 | `complex_numbers_form_a_field_chain_add_comm` |
| 加法の単位元の 3 行の鎖 | `complex_numbers_form_a_field_chain_add_zero` |
| 加法の逆元の 3 行の鎖（`(a, b) + (−a, −b) = 0_ℂ`） | `complex_numbers_form_a_field_chain_add_neg_components` |
| 加法の逆元が `multiply_by_minus_one` の `−z := (−1_ℂ)·z` と一致する 7 行の鎖 | `complex_numbers_form_a_field_chain_neg_one_mul` |
| 2 つを合わせた `z + (−z) = 0_ℂ`（`−z` は `multiply_by_minus_one`） | `complex_numbers_form_a_field_chain_add_neg` |
| 積のモノイド構造（`complex_multiplication_is_commutative`・`complex_multiplication_is_associative`・`complex_one_is_multiplicative_identity`） | 主張の 2 つ目の組（その 3 つの具体版） |
| 左からの分配律の 6 行の鎖 | `complex_numbers_form_a_field_chain_left_distrib` |
| 右からの分配律の 3 行の鎖 | `complex_numbers_form_a_field_chain_right_distrib` |
| 単位元と零元の相違の 3 行の鎖 | `complex_numbers_form_a_field_chain_one_ne_zero` |
| 逆元の存在（`multiplicative_group_of_cc` の逆元 `z^{-1}`） | `complex_numbers_form_a_field_chain_exists_inv`（`def_complex_inverse` の具体版 `complex_mul_inv_cancel`・`complex_inv_mul_cancel`） |
| 結論: 5 つがすべて成り立つ | `complex_numbers_form_a_field` |

- 本文の証明の外で本文がこの主張の性質を引くときは、主張から取り出した `complex_numbers_form_a_field_mul_assoc` などを使う
  （名前に `chain` を含まない。どれも主張 `complex_numbers_form_a_field` の成分を取り出すだけである。引く側が使う性質の分だけ置く）。
- 加法・積・分配律・単位元と零元の相違の鎖では、mathlib の ℂ の `add_assoc`・`mul_comm`・`mul_add` などは使わない（人手の成分の鎖をそのまま書くため）。
  ℝ の和と積の演算律は本文が `set_and_algebra_notation` の ℝ の演算律として引くもので、ℝ の `add_assoc`・`add_comm`・`add_zero`・`add_neg_cancel`・`mul_add` で当てる。
- **仮置き（逆元の存在）**: 本文は `multiplicative_group_of_cc` の群の逆元を引くが、その主張には具体版がまだ無い。この段は `def_complex_inverse` の
  具体版 `complex_mul_inv_cancel`・`complex_inv_mul_cancel` で閉じており、その中身は mathlib が ℂ に与えた体の構造（`mul_inv_cancel₀`・`inv_mul_cancel₀`）である。
  `multiplicative_group_of_cc` の具体版を逆元の成分の鎖で立てたら、この段をそれに替える（状態台帳の行「具体版の宣言が無いのに本文が根拠に引く主張の残り」）。
- **仮置き（左からの分配律の 4 行目）**: 本文のこの行は ℝ の和の可換律・結合律・差の定義・和の逆元の分配を 1 行で当てており、一ステップ一定理になっていない。
  Lean も ℝ の `ring` 1 段で当てているので、どの法則を使ったかを検査していない。本文の行を一法則一行に割ったら、Lean の段もそれに合わせる
  （状態台帳の行「ℂ が体をなすこと」）。

必要十分版はまだ置かない。加法・分配律の鎖は変数についての組の計算なので、可換律・結合律と同じく置くべきものだが、
同じ手順の必要十分版は、左からの分配律の 4 行目が `ring` である限り可換環を仮定するしかなく、逆元の段も mathlib の体の構造に依っている。
上の二つの仮置きが済んだら置く（状態台帳の行「ℂ が体をなすこと」）。
-/
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.DefinitionComplexNumbers
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.DefinitionComplexNegationAndDifference
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.DefinitionComplexInverse
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealZeroTimesIsZero
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealMinusZeroIsSelf
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimRealMinusOneTimesIsNegation
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimComplexMultiplicationIsCommutative
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimComplexMultiplicationIsAssociative
import Ising2D.MathematicalTools.SetNotationAndComplexCartesianArithmetic.ClaimComplexOneIsMultiplicativeIdentity
import Mathlib.Tactic.Ring

namespace Ising2D

/-- `complex_numbers_form_a_field` の証明の加法の結合律の鎖: `((a,b)+(c,d))+(e,f) = (a,b)+((c,d)+(e,f))`。 -/
theorem complex_numbers_form_a_field_chain_add_assoc (z w u : ℂ) : (z + w) + u = z + (w + u) := by
  obtain ⟨a, b⟩ := z
  obtain ⟨c, d⟩ := w
  obtain ⟨e, f⟩ := u
  exact
    calc ((⟨a, b⟩ : ℂ) + ⟨c, d⟩) + ⟨e, f⟩
        = (⟨a + c, b + d⟩ : ℂ) + ⟨e, f⟩ := by rw [complex_mk_add_mk a b c d]   -- 成分ごとの加法の定義
      _ = ⟨(a + c) + e, (b + d) + f⟩ := complex_mk_add_mk _ _ e f              -- 成分ごとの加法の定義
      _ = ⟨a + (c + e), b + (d + f)⟩ := by rw [add_assoc a c e, add_assoc b d f]  -- ℝ の和の結合律を 2 箇所へ
      _ = (⟨a, b⟩ : ℂ) + ⟨c + e, d + f⟩ := (complex_mk_add_mk a b _ _).symm    -- 成分ごとの加法の定義
      _ = (⟨a, b⟩ : ℂ) + ((⟨c, d⟩ : ℂ) + ⟨e, f⟩) := by rw [complex_mk_add_mk c d e f]  -- 成分ごとの加法の定義

/-- `complex_numbers_form_a_field` の証明の加法の可換律の鎖: `(a,b)+(c,d) = (c,d)+(a,b)`。 -/
theorem complex_numbers_form_a_field_chain_add_comm (z w : ℂ) : z + w = w + z := by
  obtain ⟨a, b⟩ := z
  obtain ⟨c, d⟩ := w
  exact
    calc (⟨a, b⟩ : ℂ) + ⟨c, d⟩
        = ⟨a + c, b + d⟩ := complex_mk_add_mk a b c d                          -- 成分ごとの加法の定義
      _ = ⟨c + a, d + b⟩ := by rw [add_comm a c, add_comm b d]                 -- ℝ の和の可換律を 2 箇所へ
      _ = (⟨c, d⟩ : ℂ) + ⟨a, b⟩ := (complex_mk_add_mk c d a b).symm           -- 成分ごとの加法の定義

/-- `complex_numbers_form_a_field` の証明の加法の単位元の鎖: `(a,b)+0_ℂ = (a,b)`。 -/
theorem complex_numbers_form_a_field_chain_add_zero (z : ℂ) : z + 0 = z := by
  obtain ⟨a, b⟩ := z
  exact
    calc (⟨a, b⟩ : ℂ) + 0
        = (⟨a, b⟩ : ℂ) + ⟨0, 0⟩ := by
          rw [complex_zero_eq_ofReal_zero, complex_ofReal_eq_mk]              -- `inclusion_rr_to_cc` の `0_ℂ = (0, 0)`
      _ = ⟨a + 0, b + 0⟩ := complex_mk_add_mk a b 0 0                         -- 成分ごとの加法の定義
      _ = ⟨a, b⟩ := by rw [add_zero a, add_zero b]                            -- `x + 0 = x`（`x → a, x → b`）を 2 箇所へ

/-- `complex_numbers_form_a_field` の証明の加法の逆元の鎖: `(a,b)+(−a,−b) = 0_ℂ`。 -/
theorem complex_numbers_form_a_field_chain_add_neg_components (a b : ℝ) :
    (⟨a, b⟩ : ℂ) + ⟨-a, -b⟩ = 0 :=
  calc (⟨a, b⟩ : ℂ) + ⟨-a, -b⟩
      = ⟨a + (-a), b + (-b)⟩ := complex_mk_add_mk a b (-a) (-b)               -- 成分ごとの加法の定義
    _ = ⟨0, 0⟩ := by rw [add_neg_cancel a, add_neg_cancel b]                  -- ℝ の和の逆元を 2 箇所へ
    _ = 0 := by rw [complex_zero_eq_ofReal_zero, complex_ofReal_eq_mk]         -- `inclusion_rr_to_cc` の `0_ℂ = (0, 0)`

/-- `complex_numbers_form_a_field` の証明の、加法の逆元が `(−1_ℂ)·z` と一致する鎖: `(−1_ℂ)·(a,b) = (−a,−b)`。 -/
theorem complex_numbers_form_a_field_chain_neg_one_mul (a b : ℝ) :
    ((-1 : ℝ) : ℂ) * ⟨a, b⟩ = ⟨-a, -b⟩ :=
  calc ((-1 : ℝ) : ℂ) * ⟨a, b⟩
      = (⟨-1, 0⟩ : ℂ) * ⟨a, b⟩ := by rw [complex_ofReal_eq_mk]                  -- `inclusion_rr_to_cc` の `−1_ℂ = (−1, 0)`
    _ = ⟨(-1) * a - 0 * b, (-1) * b + 0 * a⟩ := complex_mk_mul_mk (-1) 0 a b    -- `definition_of_cc` の積
    _ = ⟨(-1) * a - 0, (-1) * b + 0⟩ := by
        rw [real_zero_times_is_zero b, real_zero_times_is_zero a]             -- `real_zero_times_is_zero` を 2 箇所へ
    _ = ⟨(-1) * a, (-1) * b + 0⟩ := by rw [real_minus_zero_is_self ((-1) * a)]  -- `real_minus_zero_is_self`
    _ = ⟨(-1) * a, (-1) * b⟩ := by rw [add_zero ((-1) * b)]                    -- `x + 0 = x`（`x → (−1)b`）
    _ = ⟨-a, -b⟩ := by
        rw [real_minus_one_times_is_negation a, real_minus_one_times_is_negation b]  -- `real_minus_one_times_is_negation` を 2 箇所へ

/-- `complex_numbers_form_a_field` の証明の加法の逆元: `z + (−z) = 0_ℂ`（`−z` は `multiply_by_minus_one` の `(−1_ℂ)·z`）。 -/
theorem complex_numbers_form_a_field_chain_add_neg (z : ℂ) : z + -z = 0 := by
  obtain ⟨a, b⟩ := z
  exact
    calc (⟨a, b⟩ : ℂ) + -⟨a, b⟩
        = (⟨a, b⟩ : ℂ) + ((-1 : ℝ) : ℂ) * ⟨a, b⟩ := by
          rw [complex_neg_eq_ofReal_neg_one_mul]                              -- `multiply_by_minus_one`
      _ = (⟨a, b⟩ : ℂ) + ⟨-a, -b⟩ := by
          rw [complex_numbers_form_a_field_chain_neg_one_mul a b]             -- `(−1_ℂ)·(a, b) = (−a, −b)`
      _ = 0 := complex_numbers_form_a_field_chain_add_neg_components a b      -- 加法の逆元の鎖

/-- `complex_numbers_form_a_field` の証明の左からの分配律の鎖: `(a,b)((c,d)+(e,f)) = (a,b)(c,d)+(a,b)(e,f)`。 -/
theorem complex_numbers_form_a_field_chain_left_distrib (z w u : ℂ) : z * (w + u) = z * w + z * u := by
  obtain ⟨a, b⟩ := z
  obtain ⟨c, d⟩ := w
  obtain ⟨e, f⟩ := u
  exact
    calc (⟨a, b⟩ : ℂ) * ((⟨c, d⟩ : ℂ) + ⟨e, f⟩)
        = (⟨a, b⟩ : ℂ) * ⟨c + e, d + f⟩ := by rw [complex_mk_add_mk c d e f]   -- 成分ごとの加法の定義
      _ = ⟨a * (c + e) - b * (d + f), a * (d + f) + b * (c + e)⟩ :=
          complex_mk_mul_mk a b _ _                                           -- `definition_of_cc` の積
      _ = ⟨a * c + a * e - (b * d + b * f), a * d + a * f + (b * c + b * e)⟩ := by
          rw [mul_add a c e, mul_add b d f, mul_add a d f, mul_add b c e]     -- ℝ の分配律を 4 箇所へ
      _ = ⟨(a * c - b * d) + (a * e - b * f), (a * d + b * c) + (a * f + b * e)⟩ := by
          congr 1 <;> ring                                                    -- ℝ の和の可換律・結合律、和の逆元の分配
      _ = (⟨a * c - b * d, a * d + b * c⟩ : ℂ) + ⟨a * e - b * f, a * f + b * e⟩ :=
          (complex_mk_add_mk _ _ _ _).symm                                    -- 成分ごとの加法の定義
      _ = (⟨a, b⟩ : ℂ) * ⟨c, d⟩ + (⟨a, b⟩ : ℂ) * ⟨e, f⟩ := by
          rw [complex_mk_mul_mk a b c d, complex_mk_mul_mk a b e f]           -- `definition_of_cc` の積を 2 箇所へ

/-- `complex_numbers_form_a_field` の証明の右からの分配律の鎖: `((c,d)+(e,f))(a,b) = (c,d)(a,b)+(e,f)(a,b)`。 -/
theorem complex_numbers_form_a_field_chain_right_distrib (z w u : ℂ) : (w + u) * z = w * z + u * z :=
  calc (w + u) * z
      = z * (w + u) := complex_multiplication_is_commutative z (w + u)         -- 可換律（`w → (c,d)+(e,f), z → (a,b)`）
    _ = z * w + z * u := complex_numbers_form_a_field_chain_left_distrib z w u   -- 上で示した左からの分配律
    _ = w * z + u * z := by
        rw [complex_multiplication_is_commutative w z,
          complex_multiplication_is_commutative u z]                            -- 可換律を 2 箇所へ

/-- `complex_numbers_form_a_field` の証明の単位元と零元の相違の鎖: `1_ℂ = (1, 0) ≠ (0, 0) = 0_ℂ`。 -/
theorem complex_numbers_form_a_field_chain_one_ne_zero : (1 : ℂ) ≠ 0 := by
  rw [complex_one_eq_ofReal_one, complex_ofReal_eq_mk,                         -- `inclusion_rr_to_cc` の `1_ℂ = (1, 0)`
    complex_zero_eq_ofReal_zero, complex_ofReal_eq_mk]                         -- `inclusion_rr_to_cc` の `0_ℂ = (0, 0)`
  intro h
  exact one_ne_zero ((complex_mk_eq_mk_iff 1 0 0 0).1 h).1                     -- ℝ で `1 ≠ 0`、第 1 成分が異なる

/-- `complex_numbers_form_a_field` の証明の逆元の存在: `z ≠ 0_ℂ` なら `z·z^{-1} = 1_ℂ` かつ `z^{-1}·z = 1_ℂ` となる元がある。 -/
theorem complex_numbers_form_a_field_chain_exists_inv (z : ℂ) (hz : z ≠ 0) :
    ∃ y : ℂ, z * y = 1 ∧ y * z = 1 :=
  ⟨z⁻¹, complex_mul_inv_cancel z hz, complex_inv_mul_cancel z hz⟩

/-- **人手 `complex_numbers_form_a_field`**: ℂ は体をなす。5 つの組は順に、加法の群構造（結合律・可換律・単位元・逆元）、
積のモノイド構造（可換律・結合律・単位元）、分配律（左・右）、単位元と零元の相違、`0_ℂ` 以外の元の逆元の存在。 -/
theorem complex_numbers_form_a_field :
    ((∀ z w u : ℂ, (z + w) + u = z + (w + u)) ∧ (∀ z w : ℂ, z + w = w + z) ∧
        (∀ z : ℂ, z + 0 = z) ∧ (∀ z : ℂ, z + -z = 0)) ∧
      ((∀ z w : ℂ, w * z = z * w) ∧ (∀ z w u : ℂ, (z * w) * u = z * (w * u)) ∧
        (∀ z : ℂ, z * 1 = z ∧ 1 * z = z)) ∧
      ((∀ z w u : ℂ, z * (w + u) = z * w + z * u) ∧ (∀ z w u : ℂ, (w + u) * z = w * z + u * z)) ∧
      (1 : ℂ) ≠ 0 ∧
      (∀ z : ℂ, z ≠ 0 → ∃ y : ℂ, z * y = 1 ∧ y * z = 1) :=
  ⟨⟨complex_numbers_form_a_field_chain_add_assoc, complex_numbers_form_a_field_chain_add_comm,
      complex_numbers_form_a_field_chain_add_zero, complex_numbers_form_a_field_chain_add_neg⟩,
    ⟨complex_multiplication_is_commutative, complex_multiplication_is_associative,
      complex_one_is_multiplicative_identity⟩,
    ⟨complex_numbers_form_a_field_chain_left_distrib, complex_numbers_form_a_field_chain_right_distrib⟩,
    complex_numbers_form_a_field_chain_one_ne_zero,
    complex_numbers_form_a_field_chain_exists_inv⟩

/-- `complex_numbers_form_a_field` の和の結合律 `(z + w) + u = z + (w + u)`。 -/
theorem complex_numbers_form_a_field_add_assoc (z w u : ℂ) : (z + w) + u = z + (w + u) :=
  complex_numbers_form_a_field.1.1 z w u

/-- `complex_numbers_form_a_field` の和の交換律 `z + w = w + z`。 -/
theorem complex_numbers_form_a_field_add_comm (z w : ℂ) : z + w = w + z :=
  complex_numbers_form_a_field.1.2.1 z w

/-- `complex_numbers_form_a_field` の加法の単位元 `z + 0_ℂ = z`。 -/
theorem complex_numbers_form_a_field_add_zero (z : ℂ) : z + 0 = z :=
  complex_numbers_form_a_field.1.2.2.1 z

/-- `complex_numbers_form_a_field` の加法の逆元 `z + (−z) = 0_ℂ`。 -/
theorem complex_numbers_form_a_field_add_neg (z : ℂ) : z + -z = 0 :=
  complex_numbers_form_a_field.1.2.2.2 z

/-- `complex_numbers_form_a_field` の積の交換律 `z·w = w·z`。 -/
theorem complex_numbers_form_a_field_mul_comm (z w : ℂ) : z * w = w * z :=
  complex_numbers_form_a_field.2.1.1 w z

/-- `complex_numbers_form_a_field` の積の結合律 `(z·w)·u = z·(w·u)`。 -/
theorem complex_numbers_form_a_field_mul_assoc (z w u : ℂ) : (z * w) * u = z * (w * u) :=
  complex_numbers_form_a_field.2.1.2.1 z w u

/-- `complex_numbers_form_a_field` の積の単位元 `1_ℂ·z = z`。 -/
theorem complex_numbers_form_a_field_one_mul (z : ℂ) : 1 * z = z :=
  (complex_numbers_form_a_field.2.1.2.2 z).2

/-- `complex_numbers_form_a_field` の積の単位元 `z·1_ℂ = z`。 -/
theorem complex_numbers_form_a_field_mul_one (z : ℂ) : z * 1 = z :=
  (complex_numbers_form_a_field.2.1.2.2 z).1

/-- `complex_numbers_form_a_field` の左からの分配律 `z·(w + u) = z·w + z·u`。 -/
theorem complex_numbers_form_a_field_mul_add (z w u : ℂ) : z * (w + u) = z * w + z * u :=
  complex_numbers_form_a_field.2.2.1.1 z w u

/-- `complex_numbers_form_a_field` の右からの分配律 `(w + u)·z = w·z + u·z`。 -/
theorem complex_numbers_form_a_field_add_mul (w u z : ℂ) : (w + u) * z = w * z + u * z :=
  complex_numbers_form_a_field.2.2.1.2 z w u

end Ising2D
