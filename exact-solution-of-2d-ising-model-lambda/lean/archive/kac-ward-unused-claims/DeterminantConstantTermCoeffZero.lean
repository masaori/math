import Ising2DLambda.KacWard.DeterminantConstantTerm

namespace Ising2DLambda.KacWard

open Matrix Polynomial Equiv Ising2DLambda.AlgebraicEigenvalue

/-- 人手証明の置換展開と同じ経路の具体版。 -/
theorem kacWardDeterminant_coeff_zero {ι : Type} [Fintype ι] [DecidableEq ι]
    (M : Matrix ι ι Qbar) : (kacWardDeterminant M).coeff 0 = 1 := by
  classical
  -- 人手証明: 定数項は 0 での評価（係数の有限和のうち k=0 の項だけが残る）
  rw [Polynomial.coeff_zero_eq_eval_zero]
  -- 人手証明: 行列式の置換展開
  rw [kacWardDeterminant]
  -- 人手証明: 評価は有限和を保つ
  rw [Polynomial.eval_finsetSum]
  -- 人手証明: 恒等置換の項だけが残る
  rw [Finset.sum_eq_single (1 : Equiv.Perm ι)]
  · -- 恒等置換の項: 符号 1、全因子の 0 での値は 1
    simp [kacWardPolynomialMatrix, Polynomial.eval_prod]
  · -- 非恒等置換の項: 動く点の因子が 0 になる
    intro σ _ hσ
    obtain ⟨i, hi⟩ : ∃ i, σ i ≠ i := by
      by_contra h
      push Not at h
      exact hσ (Equiv.ext h)
    rw [Polynomial.eval_mul, Polynomial.eval_prod]
    have hzero :
        Polynomial.eval (0 : Qbar) (kacWardPolynomialMatrix M i (σ i)) = 0 := by
      simp [kacWardPolynomialMatrix, Ne.symm hi]
    rw [Finset.prod_eq_zero (Finset.mem_univ i) hzero, mul_zero]
  · -- 恒等置換は必ず和の添字に入っている
    intro h
    exact absurd (Finset.mem_univ (1 : Equiv.Perm ι)) h

end Ising2DLambda.KacWard
