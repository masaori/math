/- 退避: 「軌道の上の全単射の符号は +1 か -1 である」の必要十分版（元は Ising2DLambda/NecSuf/AlgebraicEigenvalue/OrbitPermutationSignValues.lean）。ビルドの対象ではない。 -/
import Ising2DLambda.NecSuf.AlgebraicEigenvalue.OrbitPermutationSignValues

namespace Ising2DLambda.NecSuf.AlgebraicEigenvalue

variable {α : Type*} (lt : α → α → Prop) [DecidableRel lt]

/-- 第一の主張の必要十分版。`(-1)` の冪であることしか使わない。

手順は具体版と同じ（転倒数が偶数か奇数かで分け、それぞれ指数法則で計算する）。 -/
theorem signOn_eq_or (s : Finset (α × α)) (g : α → α) :
    signOn lt s g = 1 ∨ signOn lt s g = -1 := by
  rcases Nat.even_or_odd (inversionCountOn lt s g) with h | h
  · obtain ⟨k, hk⟩ := h
    left
    rw [signOn, hk, ← two_mul, pow_mul, neg_one_sq, one_pow]
  · obtain ⟨k, hk⟩ := h
    right
    rw [signOn, hk, pow_succ, pow_mul, neg_one_sq, one_pow, one_mul]

end Ising2DLambda.NecSuf.AlgebraicEigenvalue
