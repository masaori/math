/-
「ねじれモードは 2L 乗根である」（`claim_twisted_modes_are_double_roots`）の必要十分版。
本文と同じく、`z^L = (-1)^c` から指数法則で `z^{2L} = ((-1)^c)^2 = 1` と読む。
値は負元の分配を持つモノイドであればよく、`c` が零か一であることは使わない。
-/
import Mathlib

namespace Ising2DLambda.NecSuf.KacWard

theorem twistedPow_mem_doubleRoots_necSuf {M : Type*} [Monoid M]
    (z : M) (L : ℕ) (h : (z ^ L) ^ 2 = 1) : z ^ (2 * L) = 1 := by
  calc
    z ^ (2 * L) = (z ^ L) ^ 2 := by rw [mul_comm 2 L, pow_mul]
    _ = 1 := h

/-- 本文の全体の手順: `z^L = (-1)^c` なら `z^{2L} = 1`。 -/
theorem twistedPow_mem_doubleRoots_of_signPow_necSuf {M : Type*} [Monoid M] [HasDistribNeg M]
    (z : M) (L c : ℕ) (h : z ^ L = (-1) ^ c) : z ^ (2 * L) = 1 :=
  twistedPow_mem_doubleRoots_necSuf z L (by
    rw [h, ← pow_mul, mul_comm c 2, pow_mul, neg_one_sq, one_pow])

end Ising2DLambda.NecSuf.KacWard
