/- 対角相似とスカラー倍による行列式の保存の必要十分版。
本文の証明の段（単位行列の行列式の置換展開、八乗とスカラーの冪、逆行列の行列式の積の相殺、
本体の計算）をこの中で辿る。仮定は次の三種だけである。
- 行列式の定義式（置換和）と、恒等置換の符号の値。
- 本文が引く他の主張の結論: 行列式の乗法性、スカラー倍の公式、対角行列と逆行列の積が単位行列。
- 具体の対象の性質: 回転位相の四乗が `-1`、添字の個数が `4m`、定数の埋め込みが乗法と一を保つ。
値の環には可換半環と、`z ^ 4 = -1` を述べるための符号付きの乗法だけを使う。 -/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Algebra.Ring.Defs
import Mathlib.Data.Matrix.Mul
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Data.Fintype.Perm

namespace Ising2DLambda.NecSuf.KacWard

open Finset

/-- 本文の八乗とスカラーの冪の計算。`z ^ 4 = -1` から `z ^ 8 = 1` を出し、
埋め込み `C` で `C (z ^ 2) ^ (4m) = 1` へ運ぶ。 -/
theorem mapped_eighthRoot_square_power_necSuf
    {R S : Type*} [Monoid R] [HasDistribNeg R] [Monoid S] (C : R →* S)
    (z : R) (hz4 : z ^ 4 = -1) (m : ℕ) :
    C (z ^ 2) ^ (4 * m) = 1 := by
  have hz8 : z ^ 8 = 1 := by
    calc
      z ^ 8 = (z ^ 4) ^ 2 := pow_mul z 4 2
      _ = (-1 : R) ^ 2 := by rw [hz4]
      _ = 1 := neg_one_sq
  calc
    C (z ^ 2) ^ (4 * m) = C ((z ^ 2) ^ (4 * m)) := (map_pow C _ _).symm
    _ = C (z ^ (2 * (4 * m))) := congrArg C (pow_mul z 2 _).symm
    _ = C (z ^ (8 * m)) := by rw [show 2 * (4 * m) = 8 * m by rw [← Nat.mul_assoc]]
    _ = C ((z ^ 8) ^ m) := congrArg C (pow_mul z 8 _)
    _ = C ((1 : R) ^ m) := by rw [hz8]
    _ = C (1 : R) := congrArg C (one_pow _)
    _ = 1 := map_one C

/-- 本文の単位行列の行列式の計算。恒等置換以外の項は動く添字の零成分を含み、
恒等置換の項は符号 `1` と対角の `1` の積になる。 -/
theorem identity_determinant_necSuf
    {ι S : Type*} [Fintype ι] [DecidableEq ι] [CommSemiring S]
    (det : Matrix ι ι S → S) (w : Equiv.Perm ι → S)
    (hdet : ∀ A, det A = ∑ σ : Equiv.Perm ι, w σ * ∏ i, A i (σ i))
    (hw : w 1 = 1) :
    det (1 : Matrix ι ι S) = 1 := by
  have hzero (σ : Equiv.Perm ι) (hσ : σ ≠ 1) :
      w σ * ∏ i, (1 : Matrix ι ι S) i (σ i) = 0 := by
    have hmove : ∃ i, σ i ≠ i := by
      by_contra! h
      exact hσ (Equiv.ext h)
    obtain ⟨i, hi⟩ := hmove
    have hentry : (1 : Matrix ι ι S) i (σ i) = 0 :=
      Matrix.one_apply_ne (Ne.symm hi)
    have hprod : ∏ j, (1 : Matrix ι ι S) j (σ j) = 0 :=
      Finset.prod_eq_zero (Finset.mem_univ i) hentry
    calc
      w σ * ∏ j, (1 : Matrix ι ι S) j (σ j) = w σ * 0 := congrArg (w σ * ·) hprod
      _ = 0 := mul_zero _
  calc
    det (1 : Matrix ι ι S) = ∑ σ : Equiv.Perm ι, w σ * ∏ i, (1 : Matrix ι ι S) i (σ i) :=
      hdet 1
    _ = w 1 * ∏ i, (1 : Matrix ι ι S) i ((1 : Equiv.Perm ι) i) := by
      apply Finset.sum_eq_single 1
      · intro σ _ hσ
        exact hzero σ hσ
      · simp only [Finset.mem_univ, not_true_eq_false, false_implies]
    _ = w 1 * ∏ _i : ι, (1 : S) :=
      congrArg (w 1 * ·) (Finset.prod_congr rfl fun i _ => Matrix.one_apply_eq i)
    _ = 1 * ∏ _i : ι, (1 : S) := by rw [hw]
    _ = 1 * 1 := by rw [Finset.prod_const_one]
    _ = 1 := one_mul _

/-- 本文の主張。単位行列の行列式、スカラーの冪、逆行列の行列式の積の相殺を中で示し、
本体の十一等号を辿る。 -/
theorem scaledConjugate_determinant_necSuf
    {ι R S : Type*} [Fintype ι] [DecidableEq ι] [CommSemiring S]
    [Monoid R] [HasDistribNeg R]
    (det : Matrix ι ι S → S) (w : Equiv.Perm ι → S)
    -- 行列式の定義式（置換和）と、恒等置換の符号の値。
    (hdet : ∀ A, det A = ∑ σ : Equiv.Perm ι, w σ * ∏ i, A i (σ i))
    (hw : w 1 = 1)
    (scale : S → Matrix ι ι S → Matrix ι ι S)
    -- 本文が引く行列式の乗法性とスカラー倍の公式。
    (hmul : ∀ A B, det (A * B) = det A * det B)
    (hscale : ∀ c A, det (scale c A) = c ^ Fintype.card ι * det A)
    -- 定数の埋め込み、回転位相の四乗、添字の個数。
    (C : R →* S) (z : R) (hz4 : z ^ 4 = -1) (m : ℕ) (hcard : Fintype.card ι = 4 * m)
    -- 本文が引く対角行列と逆行列の積。
    (V T U : Matrix ι ι S) (hinverse : V * U = 1) :
    det (scale (C (z ^ 2)) ((V * T) * U)) = det T := by
  have hone : det (1 : Matrix ι ι S) = 1 := identity_determinant_necSuf det w hdet hw
  have hc : C (z ^ 2) ^ Fintype.card ι = 1 := by
    rw [hcard]
    exact mapped_eighthRoot_square_power_necSuf C z hz4 m
  have hcancel : det V * det U = 1 := by
    calc
      det V * det U = det (V * U) := (hmul V U).symm
      _ = det 1 := congrArg det hinverse
      _ = 1 := hone
  calc
    det (scale (C (z ^ 2)) ((V * T) * U)) =
        C (z ^ 2) ^ Fintype.card ι * det ((V * T) * U) := hscale _ _
    _ = 1 * det ((V * T) * U) := by rw [hc]
    _ = det ((V * T) * U) := one_mul _
    _ = det (V * T) * det U := hmul _ _
    _ = (det V * det T) * det U := by rw [hmul V T]
    _ = det V * (det T * det U) := mul_assoc _ _ _
    _ = det V * (det U * det T) := congrArg (det V * ·) (mul_comm _ _)
    _ = (det V * det U) * det T := (mul_assoc _ _ _).symm
    _ = 1 * det T := by rw [hcancel]
    _ = det T := one_mul _

end Ising2DLambda.NecSuf.KacWard
