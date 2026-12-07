/-
代数的数の列挙の具体版。人手証明と同じく、有理係数多項式の
可算性、各多項式の根の有限性、全根集合による被覆の順に示す。
住処: Qbar。実数体と複素数体は使わない。
-/
import Ising2DLambda.AlgebraicEigenvalue.RootOfUnity
import Ising2DLambda.AlgebraicEigenvalue.QbarDistinctRootsCardBound
import Ising2DLambda.AlgebraicEigenvalue.QbarPolyEvalIndeterminatePow
import Ising2DLambda.AlgebraicEigenvalue.QbarRationalPolynomialRoot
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

/-- 人手証明の根の集合 `R_p`。有理係数多項式 `p` が零でなく、`p` に `w` を代入した値
（有理数の包含 `algebraMap ℚ Qbar` による代入）が零である `w ∈ Qbar` の全体。`p = 0` なら空である。 -/
private def ratPolynomialRoots (p : Polynomial ℚ) : Set Qbar :=
  {w | p ≠ 0 ∧ p.eval₂ (algebraMap ℚ Qbar) w = 0}

/-- 人手証明の第二段。零でない有理係数多項式の根の集合は有限である。
代数的数係数へ送った多項式は零でなく、次数は変わらないので、根の個数は次数以下である
（`qbarDistinctRootsCardLe`）。零多項式の根の集合は空である。 -/
private theorem ratPolynomialRoots_finite (p : Polynomial ℚ) : (ratPolynomialRoots p).Finite := by
  classical
  by_cases hp : p = 0
  · have hempty : ratPolynomialRoots p = ∅ := by
      ext w
      simp only [Set.mem_empty_iff_false, iff_false]
      intro hw
      exact hw.1 hp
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
          have hw' := (ht hw).2
          rw [qbarPolyEval_eq_eval, Polynomial.eval_map]
          exact hw')
    omega

private theorem qbar_countable : Countable Qbar := by
  -- 各多項式の根の集合は有限である（上の補題）。
  have hroots : (⋃ p : Polynomial ℚ, ratPolynomialRoots p).Countable := by
    apply Set.countable_iUnion
    intro p
    exact (ratPolynomialRoots_finite p).countable
  -- 代数的数の全体の第三条件: 各元は、ある零でない有理係数多項式の根である。
  have hcover : (⋃ p : Polynomial ℚ, ratPolynomialRoots p) = Set.univ := by
    ext z
    constructor
    · intro _; trivial
    · intro _
      obtain ⟨p, hp, hz⟩ := qbar_rationalPolynomialRoot_exists z
      exact Set.mem_iUnion.mpr ⟨p, hp, hz⟩
  rw [hcover] at hroots
  exact Set.countable_univ_iff.mp hroots

/-- `claim_algebraic_numbers_enumeration` の具体版。 -/
theorem algebraicNumbersEnumeration :
    ∃ ξ : ℕ → Qbar, Function.Surjective ξ := by
  letI : Countable Qbar := qbar_countable
  exact exists_surjective_nat Qbar

end Ising2DLambda.AlgebraicEigenvalue
