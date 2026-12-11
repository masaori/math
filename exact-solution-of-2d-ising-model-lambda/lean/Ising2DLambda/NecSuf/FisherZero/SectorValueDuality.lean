/-
「セクター多項式の値の双対関係」と、その代数的数での版・自己双対点での版の必要十分版。
有理点の版に要るのは可換半環、有限和、各指数の上界、および双対な重みの積の等式だけである。
代数的数での版は、引き算のために可換環を要し、`1 + xi` の指定した逆元だけを使う（全域の除法は要らない）。
自己双対点での版は、`s ≠ 0` から `1 + (-1 + s)` の逆元を得るので体を要し、
`s ≠ 0` を `s * s = 2` から導くのに `2 ≠ 0` だけを使う（標数零・代数的閉性は要らない）。
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.Ring
import Ising2DLambda.NecSuf.FisherZero.KwSelfDualQuadraticEquivalence

namespace Ising2DLambda.NecSuf.FisherZero

open Finset

theorem sector_value_duality_necSuf
    {R α : Type*} [CommSemiring R] [DecidableEq α]
    (S : Finset α) (total : ℕ) (size : α → ℕ) (common dual : R)
    (hSize : ∀ A ∈ S, size A ≤ total) :
    (∑ A ∈ S, common ^ (total - size A) * (common * dual) ^ size A) =
      common ^ total * ∑ A ∈ S, dual ^ size A := by
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro A hA
  calc
    common ^ (total - size A) * (common * dual) ^ size A =
        common ^ (total - size A) * (common ^ size A * dual ^ size A) := by
      rw [mul_pow]
    _ = common ^ total * dual ^ size A := by
      rw [← mul_assoc, ← pow_add, Nat.sub_add_cancel (hSize A hA)]

/-- `claim_sector_value_duality_at_algebraic_point` の必要十分版。
具体版と同じく、`(1 + xi) * KW(xi) = 1 - xi` を作って各項の `1 - xi` を置き換え、
有理点の版と同じ共通因子の括り出しへ渡す。`inverse` は `1 + xi` の指定した逆元である。 -/
theorem sector_value_duality_at_algebraic_point_necSuf
    {R α : Type*} [CommRing R] [DecidableEq α]
    (S : Finset α) (total : ℕ) (size : α → ℕ) (xi inverse : R)
    (hInverse : (1 + xi) * inverse = 1)
    (hSize : ∀ A ∈ S, size A ≤ total) :
    (∑ A ∈ S, (1 + xi) ^ (total - size A) * (1 - xi) ^ size A) =
      (1 + xi) ^ total * ∑ A ∈ S, ((1 - xi) * inverse) ^ size A := by
  have hDual : (1 + xi) * ((1 - xi) * inverse) = 1 - xi := by
    calc
      (1 + xi) * ((1 - xi) * inverse) = (1 - xi) * ((1 + xi) * inverse) := by ring
      _ = (1 - xi) * 1 := by rw [hInverse]
      _ = 1 - xi := mul_one _
  calc
    (∑ A ∈ S, (1 + xi) ^ (total - size A) * (1 - xi) ^ size A) =
        ∑ A ∈ S, (1 + xi) ^ (total - size A) *
          ((1 + xi) * ((1 - xi) * inverse)) ^ size A := by
      apply Finset.sum_congr rfl
      intro A _
      rw [hDual]
    _ = (1 + xi) ^ total * ∑ A ∈ S, ((1 - xi) * inverse) ^ size A :=
      sector_value_duality_necSuf S total size (1 + xi) ((1 - xi) * inverse) hSize

/-- `claim_self_dual_point_low_high_sector_correspondence` の必要十分版。
具体版と同じ手順（`s ≠ 0`、`1 + x_sd ≠ 0`、自己双対方程式、`KW(x_sd) = x_sd`、
代数的数での双対関係への代入）を、`2 ≠ 0` の体で行う。
体を外せないのは、`1 + x_sd = s ≠ 0` から逆元を取る段があるからである。
`2 ≠ 0` を外せないのは、`s * s = 2` から `s ≠ 0` を導く段があるからである。 -/
theorem self_dual_point_low_high_sector_correspondence_necSuf
    {R α : Type*} [Field R] [DecidableEq α]
    (S : Finset α) (total : ℕ) (size : α → ℕ)
    (hSize : ∀ A ∈ S, size A ≤ total)
    (s : R) (hTwo : (2 : R) ≠ 0) (hs : s * s = 2) :
    (∑ A ∈ S, (1 + (-1 + s)) ^ (total - size A) * (1 - (-1 + s)) ^ size A) =
      (1 + (-1 + s)) ^ total * ∑ A ∈ S, (-1 + s) ^ size A := by
  have hsNe : s ≠ 0 := by
    intro hsZero
    rw [hsZero, zero_mul] at hs
    exact hTwo hs.symm
  have hDomain : 1 + (-1 + s) ≠ 0 := by
    rw [add_neg_cancel_left]
    exact hsNe
  have hInverse : (1 + (-1 + s)) * (1 + (-1 + s))⁻¹ = 1 := mul_inv_cancel₀ hDomain
  have hQuadratic : (-1 + s) ^ 2 + (1 + 1) * (-1 + s) - 1 = 0 := by
    calc
      (-1 + s) ^ 2 + (1 + 1) * (-1 + s) - 1 = s * s - 2 := by ring
      _ = 2 - 2 := by rw [hs]
      _ = 0 := sub_self 2
  have hSelfDual : (1 - (-1 + s)) * (1 + (-1 + s))⁻¹ = -1 + s :=
    (kw_self_dual_quadratic_equivalence_necSuf (-1 + s) (1 + (-1 + s))⁻¹
      ((1 - (-1 + s)) * (1 + (-1 + s))⁻¹) rfl hInverse).2 hQuadratic
  calc
    (∑ A ∈ S, (1 + (-1 + s)) ^ (total - size A) * (1 - (-1 + s)) ^ size A) =
        (1 + (-1 + s)) ^ total *
          ∑ A ∈ S, ((1 - (-1 + s)) * (1 + (-1 + s))⁻¹) ^ size A :=
      sector_value_duality_at_algebraic_point_necSuf S total size (-1 + s)
        (1 + (-1 + s))⁻¹ hInverse hSize
    _ = (1 + (-1 + s)) ^ total * ∑ A ∈ S, (-1 + s) ^ size A := by rw [hSelfDual]

end Ising2DLambda.NecSuf.FisherZero
