/-
章「固有値の代数性」の置換と符号の具体版（人手証明と 1 対 1 に対応させる）。

人手証明の正本は `structured-latex/content/main-text.ts`。このファイルは定義 1 件
（ラベル `def_row_permutation` / `def_inversion_count` / `def_permutation_sign`）を、
有限集合 `𝒥` を行配位に取って書いたものである。主張「符号は合成について乗法的である」
（`claim_permutation_sign_mul`）は本文が一般の有限線型順序集合で述べるので、具体版は
`PermutationSignFiniteOrderedSetIndependent.lean` の `finiteOrderedSign_comp` に置く。

  人手証明                                  このファイル
  S_L（行配位の置換の全体）                 Equiv.Perm (RowConfig L)
  P_L（順序づけられた対の全体）             orderedPairs
  inv(φ)                                    inversionCount
  sgn(φ)                                    permSign

置換を `Equiv.Perm` で書くのは、人手証明が「全単射 φ とその逆写像 φ⁻¹」を使うためである。
合成の順序は mathlib の `(φ * ψ) a = φ (ψ a)` が人手証明の `φ ∘ ψ` と同じである。

mathlib の `Equiv.Perm.sign` は引かない。引くと「転倒数で定める」という人手証明の定義そのものが
消えて、1 対 1 対応が壊れる。符号が置換の符号の通常の定義と一致することは
SageMath 側（`sagemath/check/permutation-sign`）で独立に確かめてある。

`≺` の判定（`rowConfigLessDecidable`）と、それを使う定義は `noncomputable` である。
`k_0` を `Nat.find`（自然数の整列性）で取っているためで、数学の内容ではなく Lean の
実行可能性の話である（SageMath 側では同じ `k_0` を最小値の探索として実際に計算している）。

住処: 人手証明のこれらのブロックは ℤ を宣言している。ここに ℝ / ℂ は現れない
（数え上げは ℕ、符号は ℤ）。
-/
import Ising2DLambda.AlgebraicEigenvalue.RowConfigOrder
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic.Ring

namespace Ising2DLambda.AlgebraicEigenvalue

open Finset TransferMatrix

variable (L : ℕ) [NeZero L]

/-- `≺` は判定できる（`τ = τ'` かどうかを見て、異なるなら `k_0` の位置で `ε` を比べる）。 -/
noncomputable instance rowConfigLessDecidable (τ τ' : RowConfig L) : Decidable (rowConfigLess L τ τ') := by
  by_cases h : τ = τ'
  · exact isFalse (by rintro ⟨hne, -⟩; exact hne h)
  · exact decidable_of_iff _ (rowConfigLess_iff h).symm

/-- 人手証明の `P_L = {(τ,τ') | τ ≺ τ'}`。 -/
noncomputable def orderedPairs : Finset (RowConfig L × RowConfig L) :=
  univ.filter fun p => rowConfigLess L p.1 p.2

/-- 人手証明の `inv(φ)`。`φ` によって順序が入れ替わる対の個数。 -/
noncomputable def inversionCount (φ : Equiv.Perm (RowConfig L)) : ℕ :=
  ((orderedPairs L).filter fun p => rowConfigLess L (φ p.2) (φ p.1)).card

/-- 人手証明の `sgn(φ) = (-1)^{inv(φ)} ∈ ℤ`。 -/
noncomputable def permSign (φ : Equiv.Perm (RowConfig L)) : ℤ := (-1) ^ inversionCount L φ

variable {L}

lemma mem_orderedPairs {p : RowConfig L × RowConfig L} :
    p ∈ orderedPairs L ↔ rowConfigLess L p.1 p.2 := by
  simp [orderedPairs]

/-- 三分律から出る 3 つの帰結（人手証明が証明のなかで使う形）。 -/
lemma ne_of_rowConfigLess {τ τ' : RowConfig L} (h : rowConfigLess L τ τ') : τ ≠ τ' := by
  rcases h with ⟨hne, -⟩
  exact hne

lemma not_rowConfigLess_of_rowConfigLess {τ τ' : RowConfig L} (h : rowConfigLess L τ τ') :
    ¬ rowConfigLess L τ' τ := by
  rcases rowConfigLess_trichotomy τ τ' with ⟨-, -, hnot⟩ | ⟨hnot, -, -⟩ | ⟨hnot, -, -⟩
  · exact hnot
  · exact absurd h hnot
  · exact absurd h hnot

lemma rowConfigLess_or_rowConfigLess {τ τ' : RowConfig L} (h : τ ≠ τ') :
    rowConfigLess L τ τ' ∨ rowConfigLess L τ' τ := by
  rcases rowConfigLess_trichotomy τ τ' with ⟨hlt, -, -⟩ | ⟨-, heq, -⟩ | ⟨-, -, hgt⟩
  · exact Or.inl hlt
  · exact absurd heq h
  · exact Or.inr hgt

/-- 「属するときだけ `-1` を掛けた有限積は `(-1)` の個数乗」（人手証明の第 3 の等号）。 -/
lemma prod_ite_neg_one {β : Type*} (s : Finset β) (q : β → Prop) [DecidablePred q] :
    (∏ p ∈ s, if q p then (-1 : ℤ) else 1) = (-1) ^ (s.filter q).card := by
  rw [prod_ite, prod_const, prod_const_one, mul_one]

end Ising2DLambda.AlgebraicEigenvalue
