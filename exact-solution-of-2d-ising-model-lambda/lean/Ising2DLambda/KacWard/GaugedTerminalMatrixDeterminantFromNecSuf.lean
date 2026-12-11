/- 必要十分版へ、行列式の定義式と恒等置換の符号、定数埋込み・向き付き辺の個数・
実際の対角行列と端末行列、自前の行列式の乗法性とスカラー倍の導出版を供給する。 -/
import Ising2DLambda.KacWard.GaugedTerminalMatrixDeterminant
import Ising2DLambda.NecSuf.KacWard.GaugedTerminalMatrixDeterminant
import Ising2DLambda.NecSuf.KacWard.TransitionEntries
import Ising2DLambda.KacWard.PolynomialDiagonalGaugeInverseFromNecSuf
import Ising2DLambda.KacWard.TerminalMatrixDeterminantFromNecSuf
import Ising2DLambda.AlgebraicEigenvalue.QbarPolynomialDeterminantMultiplicativityFromNecSuf
import Ising2DLambda.AlgebraicEigenvalue.QbarPolynomialDeterminantScalarFromNecSuf

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue Ising2DLambda.PartitionPolynomial

theorem gaugeScalar_pow_card_from_necSuf (L : ℕ) (z : Qbar) (hz : z ^ 4 = -1) :
    qbarConst (z ^ 2) ^ Fintype.card (OrientedEdge L) = 1 := by
  have hcard : Fintype.card (OrientedEdge L) = 4 * L ^ 2 := by
    change Fintype.card (Edge L × Bool) = _
    rw [Fintype.card_prod, card_edge, Fintype.card_bool]
    ring
  rw [hcard]
  exact NecSuf.KacWard.mapped_eighthRoot_square_power_necSuf
    (Polynomial.C : Qbar →+* QbarPoly).toMonoidHom z hz (L ^ 2)

/-- 恒等置換の符号を定数多項式へ送った値は `1`（恒等置換は転倒を持たない）。 -/
theorem identityPermutationSignConstant_eq_one (L : ℕ) :
    Polynomial.C ((qbarPermutationSign (1 : Equiv.Perm (OrientedEdge L)) : ℤ) : Qbar) =
      (1 : QbarPoly) := by
  have hcount : IndependentFiniteOrderedSign.finiteOrderedInversionCount
      (1 : Equiv.Perm (OrientedEdge L)) = 0 := by
    apply Finset.card_eq_zero.mpr
    apply Finset.filter_eq_empty_iff.mpr
    intro p hp
    have hlt : p.1 < p.2 := IndependentFiniteOrderedSign.finiteOrdered_mem_orderedPairs.mp hp
    simp only [Equiv.Perm.one_apply]
    exact not_lt.mpr hlt.le
  calc
    Polynomial.C ((qbarPermutationSign (1 : Equiv.Perm (OrientedEdge L)) : ℤ) : Qbar) =
        Polynomial.C (((-1 : ℤ) ^ IndependentFiniteOrderedSign.finiteOrderedInversionCount
          (1 : Equiv.Perm (OrientedEdge L)) : ℤ) : Qbar) := rfl
    _ = Polynomial.C (((-1 : ℤ) ^ 0 : ℤ) : Qbar) := by rw [hcount]
    _ = 1 := by simp

theorem gaugedTerminalMatrix_determinant_from_necSuf (L : ℕ) [NeZero L]
    (z : Qbar) (hz : z ^ 4 = -1) (s : SpinStructure) :
    qbarPolynomialDeterminant (gaugedTerminalMatrix L z s) =
      kacWardDeterminant (kacWardTransitionMatrix L z s) := by
  have hpos : 0 < L := NeZero.pos L
  letI : Nonempty (OrientedEdge L) := by
    change Nonempty (Fin (2 * L ^ 2) × Bool)
    exact ⟨(⟨0, by positivity⟩, false)⟩
  have hcard : Fintype.card (OrientedEdge L) = 4 * L ^ 2 := by
    change Fintype.card (Edge L × Bool) = _
    rw [Fintype.card_prod, card_edge, Fintype.card_bool]
    ring
  calc
    qbarPolynomialDeterminant (gaugedTerminalMatrix L z s) =
        qbarPolynomialDeterminant (qbarConst (z ^ 2) •
          ((polynomialDiagonalGaugeInverse L z s * terminalMatrix L z s) *
            polynomialDiagonalGauge L z s)) := rfl
    _ = qbarPolynomialDeterminant (terminalMatrix L z s) :=
      NecSuf.KacWard.scaledConjugate_determinant_necSuf
        (ι := OrientedEdge L)
        qbarPolynomialDeterminant
        (fun σ => Polynomial.C ((qbarPermutationSign σ : ℤ) : Qbar))
        qbarPolynomialDeterminant_eq_signedPermutationSum
        (identityPermutationSignConstant_eq_one L)
        (fun c A => c • A)
        qbarPolynomial_det_mul_from_necSuf qbarPolynomial_det_smul_from_necSuf
        (Polynomial.C : Qbar →+* QbarPoly).toMonoidHom z hz (L ^ 2) hcard
        (polynomialDiagonalGaugeInverse L z s) (terminalMatrix L z s)
        (polynomialDiagonalGauge L z s)
        (polynomialDiagonalGauge_mul_inverse_from_necSuf L z hz s).2
    _ = kacWardDeterminant (kacWardTransitionMatrix L z s) :=
      terminalMatrix_determinant_from_necSuf L z s

end Ising2DLambda.KacWard
