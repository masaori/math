import Ising2DLambda.AlgebraicEigenvalue.InvariantSubsetReversalIterate

namespace Ising2DLambda.AlgebraicEigenvalue

/-- claim_finite_permutation_iterate_injective の九行。二点を全称化して帰納する。 -/
theorem finitePermutationIterate_injective {J : Type*} [Fintype J]
    (σ : Equiv.Perm J) (n : ℕ) :
    Function.Injective (finiteMapIterate σ n) := by
  induction n with
  | zero =>
    intro i j hij
    calc
      i = finiteMapIterate σ 0 i := rfl
      _ = finiteMapIterate σ 0 j := hij
      _ = j := rfl
  | succ n ih =>
    intro i j hij
    have hiter : finiteMapIterate σ n (σ i) = finiteMapIterate σ n (σ j) := by
      calc
        finiteMapIterate σ n (σ i) = finiteMapIterate σ (n + 1) i := rfl
        _ = finiteMapIterate σ (n + 1) j := hij
        _ = finiteMapIterate σ n (σ j) := rfl
    calc
      i = σ.symm (σ i) := (σ.symm_apply_apply i).symm
      _ = σ.symm (σ j) := congrArg σ.symm (ih hiter)
      _ = j := σ.symm_apply_apply j

end Ising2DLambda.AlgebraicEigenvalue
