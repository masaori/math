/-
端末行列と Kac--Ward 行列の行列式の一致の具体版。
整数から定数多項式への写像について、行指定の置換展開・有限積・積・有限和の
順に計算する準備の八つの等号（`polynomialReversalMatrix_determinant`）と、乗法性を使う本体の
五つの等号（`terminalMatrix_determinant`）を本文に対応させる。本文の主張は L ≥ 1 についてなので、
本体は `[NeZero L]` を仮定し、本文に無い L = 0 の場合分けを持たない。
`polynomialOrientedIdentity_determinant`（単位行列の行列式は一）は本体では使わず、
ほかのファイル（ゲージを掛けた端末行列、Fourier 相似）が使う。
-/
import Ising2DLambda.KacWard.TerminalMatrix
import Ising2DLambda.KacWard.ReversalMatrixDeterminant
import Ising2DLambda.AlgebraicEigenvalue.QbarPolynomialDeterminantMultiplicativity

namespace Ising2DLambda.KacWard

open scoped BigOperators
open Ising2DLambda.AlgebraicEigenvalue Ising2DLambda.PartitionPolynomial
open Ising2DLambda.AlgebraicEigenvalue.IndependentFiniteOrderedSign

/-- 整数包含と定数多項式への埋め込みの合成。 -/
noncomputable def integerConstantPolynomialHom : ℤ →+* QbarPoly :=
  Polynomial.C.comp (Int.castRingHom Qbar)

/-- 本文の転倒数による符号を使った、行指定の多項式行列式の定義（定義の展開）。
符号の整数を定数多項式へ送る写像を `integerConstantPolynomialHom` と書いた形。 -/
theorem qbarPolynomialDeterminant_eq_signedPermutationSum
    {ι : Type} [Fintype ι] [LinearOrder ι] (A : QbarPolynomialMatrix ι) :
    qbarPolynomialDeterminant A = ∑ σ : Equiv.Perm ι,
      integerConstantPolynomialHom (finiteOrderedSign σ) *
        ∏ i, A i (σ i) := rfl

/-- 向き付き辺で添字づけた単位行列の行列式を、恒等置換の一項へ縮める。
恒等置換の転倒数は `0` なので符号は `1`、ほかの置換の項は動く添字の成分 `0` を含む。 -/
theorem polynomialOrientedIdentity_determinant (L : ℕ) :
    qbarPolynomialDeterminant (1 : QbarPolynomialMatrix (OrientedEdge L)) = 1 := by
  classical
  let I : QbarPolynomialMatrix (OrientedEdge L) := 1
  let w : Equiv.Perm (OrientedEdge L) → QbarPoly := fun σ =>
    Polynomial.C ((qbarPermutationSign σ : ℤ) : Qbar)
  have hcount : finiteOrderedInversionCount (1 : Equiv.Perm (OrientedEdge L)) = 0 := by
    apply Finset.card_eq_zero.mpr
    apply Finset.filter_eq_empty_iff.mpr
    intro p hp
    have hlt : p.1 < p.2 := finiteOrdered_mem_orderedPairs.mp hp
    simp only [Equiv.Perm.one_apply]
    exact not_lt.mpr hlt.le
  have hw : w 1 = 1 := by
    calc
      w 1 = Polynomial.C (((-1 : ℤ) ^ finiteOrderedInversionCount
          (1 : Equiv.Perm (OrientedEdge L)) : ℤ) : Qbar) := rfl
      _ = Polynomial.C (((-1 : ℤ) ^ 0 : ℤ) : Qbar) := by rw [hcount]
      _ = 1 := by simp
  have hzero (σ : Equiv.Perm (OrientedEdge L)) (hσ : σ ≠ 1) :
      w σ * ∏ i, I i (σ i) = 0 := by
    have hmove : ∃ i, σ i ≠ i := by
      by_contra! h
      exact hσ (Equiv.ext h)
    obtain ⟨i, hi⟩ := hmove
    have hentry : I i (σ i) = 0 := by
      simp only [I, Matrix.one_apply, if_neg (Ne.symm hi)]
    have hprod : ∏ j, I j (σ j) = 0 := Finset.prod_eq_zero (Finset.mem_univ i) hentry
    calc
      w σ * ∏ j, I j (σ j) = w σ * 0 := congrArg (w σ * ·) hprod
      _ = 0 := mul_zero _
  calc
    qbarPolynomialDeterminant I =
        ∑ σ : Equiv.Perm (OrientedEdge L), w σ * ∏ i, I i (σ i) := rfl
    _ = w 1 * ∏ i, I i ((1 : Equiv.Perm (OrientedEdge L)) i) := by
      apply Finset.sum_eq_single 1
      · intro σ _ hσ
        exact hzero σ hσ
      · simp only [Finset.mem_univ, not_true_eq_false, false_implies]
    _ = w 1 * ∏ _i : OrientedEdge L, (1 : QbarPoly) := by
      simp only [Equiv.Perm.one_apply, I, Matrix.one_apply_eq]
    _ = 1 * ∏ _i : OrientedEdge L, (1 : QbarPoly) := by rw [hw]
    _ = 1 * 1 := by rw [Finset.prod_const_one]
    _ = 1 := one_mul _

/-- 準備の八つの等号。整数行列式の値一は定数多項式へ送っても一になる。 -/
theorem polynomialReversalMatrix_determinant (L : ℕ) :
    qbarPolynomialDeterminant (polynomialReversalMatrix L) = 1 := by
  classical
  calc
    qbarPolynomialDeterminant (polynomialReversalMatrix L) =
        ∑ σ : Equiv.Perm (OrientedEdge L),
          integerConstantPolynomialHom (finiteOrderedSign σ) *
            ∏ e, polynomialReversalMatrix L e (σ e) :=
      Ising2DLambda.KacWard.qbarPolynomialDeterminant_eq_signedPermutationSum _
    _ = ∑ σ : Equiv.Perm (OrientedEdge L),
        integerConstantPolynomialHom (finiteOrderedSign σ) *
          ∏ e, integerConstantPolynomialHom (reversalMatrix L e (σ e)) := rfl
    _ = ∑ σ : Equiv.Perm (OrientedEdge L),
        integerConstantPolynomialHom (finiteOrderedSign σ) *
          integerConstantPolynomialHom (∏ e, reversalMatrix L e (σ e)) := by
      simp only [map_prod]
    _ = ∑ σ : Equiv.Perm (OrientedEdge L),
        integerConstantPolynomialHom
          (finiteOrderedSign σ * ∏ e, reversalMatrix L e (σ e)) := by
      simp only [map_mul]
    _ = integerConstantPolynomialHom
        (∑ σ : Equiv.Perm (OrientedEdge L),
          finiteOrderedSign σ * ∏ e, reversalMatrix L e (σ e)) := by
      rw [map_sum]
    _ = integerConstantPolynomialHom (IntegerMatrix.determinant (reversalMatrix L)) := by
      rw [IntegerMatrix.determinant_eq_independentSignedPermutationSum]
    _ = integerConstantPolynomialHom 1 := by rw [reversalMatrix_determinant]
    _ = 1 := map_one _

/-- 端末行列の定義、行列式の乗法性、準備の等式の順に進む本文の五つの等号。
本文の主張の範囲 `L ∈ ℕ_{≥1}` を `[NeZero L]` で受ける。乗法性（`claim_polynomial_determinant_mul`）
は空でない添字集合についての主張なので、向き付き辺の集合が空でないことをここで確かめて渡す。 -/
theorem terminalMatrix_determinant (L : ℕ) [NeZero L] (z : Qbar) (s : SpinStructure) :
    qbarPolynomialDeterminant (terminalMatrix L z s) =
      kacWardDeterminant (kacWardTransitionMatrix L z s) := by
  have hpos : 0 < L := NeZero.pos L
  letI : Nonempty (OrientedEdge L) := by
    change Nonempty (Fin (2 * L ^ 2) × Bool)
    exact ⟨(⟨0, by positivity⟩, false)⟩
  calc
    qbarPolynomialDeterminant (terminalMatrix L z s) =
        qbarPolynomialDeterminant
          (polynomialReversalMatrix L * spinKacWardPolynomialMatrix L z s) := rfl
    _ = qbarPolynomialDeterminant (polynomialReversalMatrix L) *
        qbarPolynomialDeterminant (spinKacWardPolynomialMatrix L z s) :=
      qbarPolynomial_det_mul _ _
    _ = 1 * qbarPolynomialDeterminant (spinKacWardPolynomialMatrix L z s) := by
      rw [polynomialReversalMatrix_determinant]
    _ = qbarPolynomialDeterminant (spinKacWardPolynomialMatrix L z s) := one_mul _
    _ = kacWardDeterminant (kacWardTransitionMatrix L z s) := by
      -- 定義「四つの Kac--Ward 行列式」: D は det_x K
      rw [kacWardDeterminant_eq_qbarPolynomialDeterminant]
      rfl

end Ising2DLambda.KacWard
