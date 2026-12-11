/- 対角相似とスカラー倍による行列式の保存。具体的な多項式行列で
単位行列の置換展開、スカラーの冪、逆行列の行列式の積を計算する。 -/
import Ising2DLambda.KacWard.GaugedTerminalMatrix
import Ising2DLambda.KacWard.TerminalMatrixDeterminant
import Ising2DLambda.AlgebraicEigenvalue.QbarPolynomialDeterminantScalar

namespace Ising2DLambda.KacWard

open Finset Ising2DLambda.AlgebraicEigenvalue Ising2DLambda.PartitionPolynomial

/-- スカラーの冪の八等号。指数は向き付き辺の個数である。 -/
theorem gaugeScalar_pow_card (L : ℕ) (z : Qbar) (hz : z ^ 4 = -1) :
    qbarConst (z ^ 2) ^ Fintype.card (OrientedEdge L) = 1 := by
  have hcard : Fintype.card (OrientedEdge L) = 4 * L ^ 2 := by
    change Fintype.card (Edge L × Bool) = _
    rw [Fintype.card_prod, card_edge, Fintype.card_bool]
    ring
  have hz8 : z ^ 8 = 1 := by
    calc
      z ^ 8 = (z ^ 4) ^ 2 := pow_mul z 4 2
      _ = (-1 : Qbar) ^ 2 := congrArg (· ^ (2 : ℕ)) hz
      _ = 1 := neg_one_sq
  calc
    qbarConst (z ^ 2) ^ Fintype.card (OrientedEdge L) =
        qbarConst (z ^ 2) ^ (4 * L ^ 2) := by rw [hcard]
    _ = qbarConst ((z ^ 2) ^ (4 * L ^ 2)) := (map_pow Polynomial.C _ _).symm
    _ = qbarConst (z ^ (2 * (4 * L ^ 2))) := congrArg qbarConst (pow_mul z 2 _).symm
    _ = qbarConst (z ^ (8 * L ^ 2)) := by rw [show 2 * (4 * L ^ 2) = 8 * L ^ 2 by omega]
    _ = qbarConst ((z ^ 8) ^ (L ^ 2)) := congrArg qbarConst (pow_mul z 8 _)
    _ = qbarConst ((1 : Qbar) ^ (L ^ 2)) := by rw [hz8]
    _ = qbarConst (1 : Qbar) := congrArg qbarConst (one_pow _)
    _ = 1 := map_one Polynomial.C

/-- 本文の十二等号。乗法性とスカラー倍は本文の行列式についての具体版を引く。 -/
theorem gaugedTerminalMatrix_determinant (L : ℕ) [NeZero L]
    (z : Qbar) (hz : z ^ 4 = -1) (s : SpinStructure) :
    qbarPolynomialDeterminant (gaugedTerminalMatrix L z s) =
      kacWardDeterminant (kacWardTransitionMatrix L z s) := by
  classical
  have hpos : 0 < L := NeZero.pos L
  letI : Nonempty (OrientedEdge L) := by
    change Nonempty (Fin (2 * L ^ 2) × Bool)
    exact ⟨(⟨0, by positivity⟩, false)⟩
  let V := polynomialDiagonalGaugeInverse L z s
  let U := polynomialDiagonalGauge L z s
  let T := terminalMatrix L z s
  let c := qbarConst (z ^ 2)
  let det := fun A : QbarPolynomialMatrix (OrientedEdge L) => qbarPolynomialDeterminant A
  have hmul (A B : QbarPolynomialMatrix (OrientedEdge L)) : det (A * B) = det A * det B :=
    qbarPolynomial_det_mul A B
  have hsmul (a : QbarPoly) (A : QbarPolynomialMatrix (OrientedEdge L)) :
      det (a • A) = a ^ Fintype.card (OrientedEdge L) * det A :=
    qbarPolynomial_det_smul a A
  have hinverse : det V * det U = 1 := by
    calc
      det V * det U = det (V * U) := (hmul V U).symm
      _ = det (1 : QbarPolynomialMatrix (OrientedEdge L)) :=
        congrArg det (polynomialDiagonalGauge_mul_inverse L z hz s).2
      _ = 1 := polynomialOrientedIdentity_determinant L
  calc
    det (gaugedTerminalMatrix L z s) = det (c • ((V * T) * U)) := rfl
    _ = c ^ Fintype.card (OrientedEdge L) * det ((V * T) * U) := hsmul c _
    _ = 1 * det ((V * T) * U) := by rw [gaugeScalar_pow_card L z hz]
    _ = det ((V * T) * U) := one_mul _
    _ = det (V * T) * det U := hmul _ _
    _ = (det V * det T) * det U := by rw [hmul V T]
    _ = det V * (det T * det U) := mul_assoc _ _ _
    _ = det V * (det U * det T) := congrArg (det V * ·) (mul_comm _ _)
    _ = (det V * det U) * det T := (mul_assoc _ _ _).symm
    _ = 1 * det T := by rw [hinverse]
    _ = det T := one_mul _
    _ = kacWardDeterminant (kacWardTransitionMatrix L z s) := terminalMatrix_determinant L z s

end Ising2DLambda.KacWard
