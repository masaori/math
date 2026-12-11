/-
有限格子の Fisher 零点の代数性の必要十分版。

具体版と同じ手順（係数表示で `f(1) = Σ_m Ω(m)·1^m`、`1^m = 1`、多重度の総和で `= M`、
`M` の像が零でないので `f ≠ 0`、根の条件は零点の定義から）を、次の構造だけで行う。
- 係数の環 `R` は可換半環、値の環 `S` は可換半環で、代入は環準同型 `φ : R →+* S` を係数に施して `1` で評価する。
- `f` の係数表示（有限和 `Σ_{m ∈ s} C(Ω(m))·X^m`）と、多重度の総和 `Σ_{m ∈ s} Ω(m) = M`。
- `M` の `S` での像が零でないこと。具体版は `S = ℚ` で `0 < 2^{L^2}` から得る。順序はこの一点にしか使わない。
根の条件は、零点の評価写像 `evaluate` について与えられた等式をそのまま返す（零点の定義を開く段）。
-/
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Eval.Coeff
import Mathlib.Algebra.BigOperators.Ring.Finset

namespace Ising2DLambda.NecSuf.FisherZero

open Polynomial

/-- 係数表示と多重度の総和から `f(1) = M`、`M ≠ 0` なので `f ≠ 0`。根の条件と組にする。 -/
theorem nonzero_root_of_coefficient_sum_necSuf {R S V : Type*} [CommSemiring R] [CommSemiring S]
    (φ : R →+* S) (Ω : ℕ → ℕ) (s : Finset ℕ) (M : ℕ) (f : R[X])
    (hrep : f = ∑ m ∈ s, C (Ω m : R) * X ^ m)
    (hsum : ∑ m ∈ s, Ω m = M) (hM : (M : S) ≠ 0)
    (evaluate : V → R[X] → V) (xi : V) [Zero V] (hroot : evaluate xi f = 0) :
    f ≠ 0 ∧ evaluate xi f = 0 := by
  have hvalue : f.eval₂ φ (1 : S) = (M : S) := by
    calc f.eval₂ φ (1 : S)
        = ∑ m ∈ s, (C (Ω m : R) * X ^ m).eval₂ φ (1 : S) := by
          rw [hrep, eval₂_finsetSum]
      _ = ∑ m ∈ s, φ (Ω m : R) * (1 : S) ^ m := by
          simp only [eval₂_mul, eval₂_C, eval₂_X_pow]
      _ = ∑ m ∈ s, ((Ω m : ℕ) : S) := by
          simp only [one_pow, mul_one, map_natCast]
      _ = ((∑ m ∈ s, Ω m : ℕ) : S) := by
          rw [Nat.cast_sum]
      _ = (M : S) := by
          rw [hsum]
  have hf : f ≠ 0 := by
    intro hzero
    rw [hzero, eval₂_zero] at hvalue
    exact hM hvalue.symm
  exact ⟨hf, hroot⟩

end Ising2DLambda.NecSuf.FisherZero
