/-
代数的数の列挙の具体版。人手証明と同じく、有理係数多項式の
可算性、各多項式の根の有限性、全根集合による被覆の順に示す。
住処: Qbar。実数体と複素数体は使わない。
-/
import Ising2DLambda.AlgebraicEigenvalue.RootOfUnity
import Ising2DLambda.AlgebraicEigenvalue.QbarDistinctRootsCardBound
import Ising2DLambda.AlgebraicEigenvalue.QbarPolyEvalIndeterminatePow
import Mathlib.Data.Rat.Encodable
import Mathlib.Data.Finsupp.Encodable
import Mathlib.Data.Set.Countable

namespace Ising2DLambda.AlgebraicEigenvalue

private instance : Countable (Polynomial ℚ) := by
  -- 有理係数多項式は、有限個の自然数添字の有理係数として符号化できる。
  have : Countable (ℕ →₀ ℚ) := inferInstance
  have : Countable (AddMonoidAlgebra ℚ ℕ) :=
    (AddMonoidAlgebra.coeff_injective (R := ℚ) (M := ℕ)).countable
  exact (Polynomial.toFinsuppIso ℚ).injective.countable

/-- 人手証明の第二段。零でない有理係数多項式の根の集合は有限である。
代数的数係数へ送った多項式は零でなく、次数は変わらないので、根の個数は次数以下である
（`qbarDistinctRootsCardLe`）。零多項式の根の集合は空である。 -/
private theorem rootSet_finite_of_card_bound (p : Polynomial ℚ) : (p.rootSet Qbar).Finite := by
  classical
  by_cases hp : p = 0
  · have hempty : p.rootSet Qbar = ∅ := by
      ext w
      simp only [Set.mem_empty_iff_false, iff_false]
      intro hw
      exact (Polynomial.mem_rootSet.mp hw).1 hp
    rw [hempty]
    exact Set.finite_empty
  · by_contra hinf
    obtain ⟨t, ht, htcard⟩ := Set.Infinite.exists_subset_card_eq hinf (p.natDegree + 1)
    have hle : t.card ≤ p.natDegree :=
      qbarDistinctRootsCardLe (p.map (algebraMap ℚ Qbar)) t p.natDegree
        (Polynomial.map_ne_zero hp)
        (fun k hk => by
          apply Polynomial.coeff_eq_zero_of_natDegree_lt
          rw [Polynomial.natDegree_map]
          exact hk)
        (fun w hw => by
          have hw' := (Polynomial.mem_rootSet.mp (ht hw)).2
          rw [qbarPolyEval_eq_eval, Polynomial.eval_map_algebraMap]
          exact hw')
    omega

private theorem qbar_countable : Countable Qbar := by
  let roots : Polynomial ℚ → Set Qbar := fun p => p.rootSet Qbar
  -- 各多項式の根の集合は有限である（上の補題）。
  have hroots : (⋃ p : Polynomial ℚ, roots p).Countable := by
    apply Set.countable_iUnion
    intro p
    exact (rootSet_finite_of_card_bound p).countable
  -- 代数閉包の各元は、ある零でない有理係数多項式の根である。
  have hcover : (⋃ p : Polynomial ℚ, roots p) = Set.univ := by
    ext z
    constructor
    · intro _; trivial
    · intro _
      obtain ⟨p, hp, hz⟩ := Algebra.IsAlgebraic.isAlgebraic (R := ℚ) z
      exact Set.mem_iUnion.mpr ⟨p, (Polynomial.mem_rootSet).2 ⟨hp, hz⟩⟩
  rw [hcover] at hroots
  exact Set.countable_univ_iff.mp hroots

/-- `claim_algebraic_numbers_enumeration` の具体版。 -/
theorem algebraicNumbersEnumeration :
    ∃ ξ : ℕ → Qbar, Function.Surjective ξ := by
  letI : Countable Qbar := qbar_countable
  exact exists_surjective_nat Qbar

end Ising2DLambda.AlgebraicEigenvalue
