/-
# 階乗（**具体版**）

正本: `structured-latex/content/003_exp_linear_map.ts`
（`exp_linear_map_definition_factorial`、ラベル **`def_factorial`**）

人手の定義: `m ∈ ℕ` について、階乗 `m! ∈ ℕ` を `m` についての帰納法（`set_and_algebra_notation` の ℕ の再帰による定義）で
`0! := 1`、`(m + 1)! := (m + 1) · m!` と定める（和・積・`0`・`1` は ℕ のもの）。

Lean の具体版は mathlib の `Nat.factorial` である。`Nat.factorial` は `factorial 0 = 1`、`factorial (n + 1) = (n + 1) * factorial n`
の二つの式で定義されており、人手の二つの式そのものなので、二つの式を定義を開くだけで示す（`nat_factorial_zero_and_succ`）。

人手の本文は演算を定めるだけで、Lean の演算との一致の主張を持たない。補題は Lean だけの段であり、
定義の一致を述べる補題なので、必要十分版は置かない。

`nat_factorial_ne_zero` は人手の主張ではなく Lean だけの段である。人手の本文は `1/m!` を `ℝ`・`ℂ` の元として書き、
`m! ≠ 0` を前提にしているが、その主張を持たない。Lean で `1/m!` の割り算を払う段（`exponential_series_of_even_odd_power_terms` の準備）が
これを使うので、mathlib の `Nat.factorial_ne_zero` の代わりに、人手の二つの式から `m` についての帰納法で出す。
-/
import Mathlib.Data.Nat.Factorial.Basic

namespace Ising2D

/-- **`def_factorial`**: mathlib の `Nat.factorial` は、本文の `0! := 1`、`(m + 1)! := (m + 1) · m!` の二つの式を満たす。 -/
theorem nat_factorial_zero_and_succ :
    Nat.factorial 0 = 1 ∧ ∀ m : ℕ, Nat.factorial (m + 1) = (m + 1) * Nat.factorial m :=
  ⟨rfl, fun _ => rfl⟩                                       -- mathlib の `Nat.factorial` の定義を開く

/-- Lean だけの段: `m! ≠ 0`（`def_factorial` の二つの式から `m` についての帰納法）。 -/
theorem nat_factorial_ne_zero (m : ℕ) : Nat.factorial m ≠ 0 := by
  induction m with
  | zero =>
      rw [nat_factorial_zero_and_succ.1]                    -- `def_factorial` の `0! := 1`
      exact Nat.one_ne_zero
  | succ m ih =>
      rw [nat_factorial_zero_and_succ.2 m]                  -- `def_factorial` の `(m + 1)! := (m + 1) · m!`
      exact Nat.mul_ne_zero (Nat.succ_ne_zero m) ih         -- 零でない二数の積は零でない

end Ising2D
