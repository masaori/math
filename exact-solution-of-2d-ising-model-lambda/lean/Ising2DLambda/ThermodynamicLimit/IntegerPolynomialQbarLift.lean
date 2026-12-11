/-
章「熱力学極限」の「整係数多項式の代数的数係数多項式への持ち上げ」（`def_integer_polynomial_qbar_lift`）の具体版。
定義ブロックなので必要十分版は無い。

  人手証明                                                          このファイル
  f = Σ a_m x^m ∈ Z[x] に対し f̂^F ∈ Qbar[t] を                        `integerPolynomialQbarLift`
    ac_k(f̂^F) := a_k (k ≤ n) / 0 (n < k) で定める
  係数の読み: ac_k(f̂^F) = a_k（Z ⊂ Q ⊂ Qbar の鎖で送った元）           `integerPolynomialQbarLift_coeff`
  表示 f = Σ_{m=0}^{n} a_m x^m での定義式の場合分け                     `integerPolynomialQbarLift_coeff_of_sum`

Lean では `Polynomial ℤ` の係数関数が既に「n < k なら 0」を含むので、`Polynomial.map` 一発で
人手証明の場合分けと同じものになる。住処: Z と Qbar。実数体・複素数体は現れない。
-/
import Ising2DLambda.AlgebraicEigenvalue.QbarPolyPowerDifferenceFactorization

namespace Ising2DLambda.ThermodynamicLimit

open Ising2DLambda.AlgebraicEigenvalue

/-- `def_integer_polynomial_qbar_lift` の具体版: 整係数多項式 `f` の持ち上げ `f̂^F ∈ Qbar[t]`。 -/
noncomputable def integerPolynomialQbarLift (f : Polynomial ℤ) : QbarPoly :=
  f.map (Int.castRingHom Qbar)

/-- 持ち上げの `t^k` の係数は、もとの係数を `Z ⊂ Q ⊂ Qbar` の鎖で送ったものである
（人手証明の定義式 `ac_k(f̂^F) = a_k`。`n < k` の側は `Polynomial ℤ` の係数が既に `0`）。 -/
theorem integerPolynomialQbarLift_coeff (f : Polynomial ℤ) (k : ℕ) :
    (integerPolynomialQbarLift f).coeff k = ((f.coeff k : ℤ) : Qbar) := by
  unfold integerPolynomialQbarLift
  rw [Polynomial.coeff_map]
  rfl

/-- 定義式そのもの: 表示 `f = Σ_{m=0}^{n} a_m x^m` について
`ac_k(f̂^F) = a_k`（`k ≤ n`）、`0`（`n < k`）。`Polynomial ℤ` の係数関数と、本文が表示の係数の族
`a_0, …, a_n` で書く定義とを結ぶ、定義どうしの対応である。 -/
theorem integerPolynomialQbarLift_coeff_of_sum (n : ℕ) (a : ℕ → ℤ) (k : ℕ) :
    (integerPolynomialQbarLift
        (∑ m ∈ Finset.range (n + 1), Polynomial.C (a m) * Polynomial.X ^ m)).coeff k
      = if k ≤ n then ((a k : ℤ) : Qbar) else 0 := by
  rw [integerPolynomialQbarLift_coeff, Polynomial.finsetSum_coeff]
  simp only [Polynomial.coeff_C_mul_X_pow]
  rw [Finset.sum_ite_eq]
  by_cases hk : k ≤ n
  · rw [if_pos (Finset.mem_range.mpr (Nat.lt_succ_of_le hk)), if_pos hk]
  · rw [if_neg (fun h => hk (Nat.lt_succ_iff.mp (Finset.mem_range.mp h))), if_neg hk,
      Int.cast_zero]

end Ising2DLambda.ThermodynamicLimit
