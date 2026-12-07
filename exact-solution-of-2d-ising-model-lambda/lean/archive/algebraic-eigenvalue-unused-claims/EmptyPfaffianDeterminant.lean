/- 退避: 本文から参照用ノートへ移した主張の形式化で、どの主定理の具体版の依存にも入らないので退避した（元は Ising2DLambda/AlgebraicEigenvalue/EmptyPfaffianDeterminant.lean）。ビルドの対象ではない。 -/
import Ising2DLambda.AlgebraicEigenvalue.QbarPolynomialPfaffian
import Ising2DLambda.AlgebraicEigenvalue.QbarPolynomialDeterminantFunctionExpansion

namespace Ising2DLambda.AlgebraicEigenvalue

/-- 空集合上の完全マッチングは空集合だけである（退避の前は PerfectMatching.lean に置いていた）。 -/
noncomputable instance : Unique (PerfectMatching Empty) := by
  classical
  let D₀ : PerfectMatching Empty :=
    ⟨∅, ⟨by intro p hp; simp at hp, by intro i; exact i.elim⟩⟩
  refine ⟨⟨D₀⟩, ?_⟩
  intro D
  apply Subtype.ext
  ext p
  constructor
  · intro hp
    obtain ⟨i, _, _, _⟩ := D.property.1 p hp
    exact i.elim
  · simp [D₀]

/-- 空集合での一項のマッチング和と一項の置換和。 -/
theorem emptyPfaffianDeterminant
    (A : Matrix Empty Empty (Polynomial Qbar)) :
    qbarPolynomialPfaffian A = 1 ∧ Matrix.det A = 1 ∧
      qbarPolynomialPfaffian A ^ 2 = Matrix.det A := by
  classical
  have hmatch : ∀ D : PerfectMatching Empty, matchingSignPolynomial D = 1 := by
    intro D
    simp [matchingSignPolynomial, perfectMatchingSign_empty D]
  have hmonomial : ∀ D : PerfectMatching Empty, matchingMatrixMonomial A D = 1 := by
    intro D
    simp [matchingMatrixMonomial, matchingOrientedPairs]
  have hpf : qbarPolynomialPfaffian A = 1 := by
    simp [qbarPolynomialPfaffian, hmatch, hmonomial]
  have hdet : Matrix.det A = 1 := by
    calc
      Matrix.det A = ∑ σ : Equiv.Perm Empty,
          Polynomial.C ((qbarPermutationSign σ : ℤ) : Qbar) *
            ∏ i : Empty, A i (σ i) := by
              simp [Matrix.det_apply, qbarPermutationSign,
                IndependentFiniteOrderedSign.finiteOrderedSign,
                IndependentFiniteOrderedSign.finiteOrderedInversionCount,
                IndependentFiniteOrderedSign.finiteOrderedPairs]
      _ = 1 := by
        simp [qbarPermutationSign, IndependentFiniteOrderedSign.finiteOrderedSign,
          IndependentFiniteOrderedSign.finiteOrderedInversionCount,
          IndependentFiniteOrderedSign.finiteOrderedPairs]
  refine ⟨hpf, hdet, ?_⟩
  rw [hpf, hdet]
  norm_num

end Ising2DLambda.AlgebraicEigenvalue
