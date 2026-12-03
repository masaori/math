/-
# 共役写像は環準同型 — 必要十分版からの導出

対応する人手証明:
`parts/000_計算公式/045_claim_共役写像は環準同型.typ`
(`<conjugation_is_ring_homomorphism>`)

人手証明と 1 対 1 に対応する具体版は
`Ising2D/MathematicalTools/InvertibleMatricesLinearMapCorrespondenceAndConjugation/ClaimConjugationIsRingHom.lean`（`Ising2D.Conjugation.conj_mul_matrix`・`conj_one_matrix`・`conj_comp_matrix` ほか）にある。
必要十分版は `Ising2D/NecSuf/Conjugation.lean`（`Ising2D.NecSuf.Conj.*`）にある。

本ファイルは、**具体版（`Mat(n,ℂ)` の単元による共役）を必要十分版の系として導出する**
（`exact-solution-of-2d-ising-model/README.md` 4 節の規約）。

導出の要点は、必要十分版が仮定を最小まで削ってあるので、行列側で用意すべき事実が
次の 3 つに限られることである。

* 乗法性 (1) には `B^{-1}B = I`（単元の `Units.inv_mul`）だけ。
* 単位性 (2) には `BB^{-1} = I`（単元の `Units.mul_inv`）だけ。
* 合成則 (3) には**何も要らない**（結合律のみ）。`(GH)^{-1} = H^{-1}G^{-1}`
  （`units_mul_inv_rev_matrix`）は、右側に出てくる `H^{-1}G^{-1}` を `(GH)^{-1}` と書き直すためだけに使う。
-/
import Ising2D.Basic
import Ising2D.NecSuf.Conjugation
import Ising2D.MathematicalTools.InvertibleMatricesLinearMapCorrespondenceAndConjugation.ClaimConjugationIsRingHom
import Ising2D.MathematicalTools.InvertibleMatricesLinearMapCorrespondenceAndConjugation.ClaimTensorPowConjugationIsRingHom
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

namespace Ising2D.Conjugation

open Ising2D.NecSuf

/-- 既存の具体版 `T`（一般の環 `R` と単元 `B : Rˣ`）は、必要十分版の挟み込み写像そのものである。 -/
theorem T_eq_sandwich {R : Type*} [Ring R] (B : Rˣ) (A : R) :
    T B A = Conj.sandwich (B : R) ((B⁻¹ : Rˣ) : R) A := rfl

/-- 既存の具体版 `T` は、必要十分版のモノイド準同型としての共役と一致する
（乗法性・単位性がモノイドの構造だけで足りることの確認）。 -/
theorem T_eq_conjMonoidHom {R : Type*} [Ring R] (B : Rˣ) (A : R) :
    T B A = Conj.conjMonoidHom B A := rfl

section Matrix

open Matrix

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- 正則行列 `B` を単元 `(Matrix n n ℂ)ˣ` として見たときの逆元は `Matrix.inv` と一致する。
必要十分版（単元で述べてある）と原文の記法（`Matrix.inv`）をつなぐ橋。 -/
@[simp]
theorem coe_inv_nonsingInvUnit (B : Matrix n n ℂ) (hB : IsUnit B.det) :
    (((B.nonsingInvUnit hB)⁻¹ : (Matrix n n ℂ)ˣ) : Matrix n n ℂ) = B⁻¹ := rfl

/-- **合成則 (3) の群準同型としての形**を行列で述べたもの。
`B ↦ T_B` は `(Mat(n,ℂ))ˣ` から `Mat(n,ℂ)` の環自己同型群への群準同型である
（必要十分版 `Conj.conjRingAutHom` の特殊化）。 -/
def matrixConjRingAutHom : (Matrix n n ℂ)ˣ →* RingAut (Matrix n n ℂ) :=
  Conj.conjRingAutHom

@[simp]
theorem matrixConjRingAutHom_apply (B : (Matrix n n ℂ)ˣ) (A : Matrix n n ℂ) :
    matrixConjRingAutHom B A = (B : Matrix n n ℂ) * A * ((B⁻¹ : (Matrix n n ℂ)ˣ) : Matrix n n ℂ) :=
  rfl

/-- 正則行列 `B` に対して、原文の `T_B(A) = B A B⁻¹`（`Matrix.inv` 版）が
群準同型 `matrixConjRingAutHom` の値と一致すること。 -/
theorem matrixConjRingAutHom_nonsingInvUnit (B : Matrix n n ℂ) (hB : IsUnit B.det)
    (A : Matrix n n ℂ) :
    matrixConjRingAutHom (B.nonsingInvUnit hB) A = B * A * B⁻¹ := rfl

/-- **加法性**（原文は「環準同型」と呼ぶが明示していない）。
必要十分版 `Conj.sandwich_add` の系であり、**正則性を一切使わない**。 -/
theorem matrix_conj_add_of_necSuf (B : Matrix n n ℂ) (A C : Matrix n n ℂ) :
    B * (A + C) * B⁻¹ = B * A * B⁻¹ + B * C * B⁻¹ :=
  Conj.sandwich_add B B⁻¹ A C

end Matrix

section ComplexMatrixChains

/-! ### 具体版 `conj_mul_matrix`・`conj_one_matrix`・`conj_comp_matrix` を必要十分版の特殊化として得る

`Conj.sandwich_mul` には `u * b = 1` として `B.inv_mul`（`B^{-1}B = I`）を、`Conj.sandwich_one` には `b * u = 1` として
`B.mul_inv`（`BB^{-1} = I`）を渡す。合成則は `Conj.sandwich_comp` が `B^{-1}A^{-1}` で述べるので、
具体版と同じく `(GH)^{-1} = H^{-1}G^{-1}`（`units_mul_inv_rev_matrix`）で書き直す。 -/

variable {n : ℕ}

theorem conj_mul_matrix_of_necSuf (B : (Matrix (Fin n) (Fin n) ℂ)ˣ) (A C : Matrix (Fin n) (Fin n) ℂ) :
    T B (A * C) = T B A * T B C :=
  Conj.sandwich_mul B.inv_mul A C

theorem conj_one_matrix_of_necSuf (B : (Matrix (Fin n) (Fin n) ℂ)ˣ) :
    T B (1 : Matrix (Fin n) (Fin n) ℂ) = 1 :=
  Conj.sandwich_one B.mul_inv

theorem conj_comp_matrix_of_necSuf (G H : (Matrix (Fin n) (Fin n) ℂ)ˣ) (X : Matrix (Fin n) (Fin n) ℂ) :
    (T G ∘ T H) X = T (G * H) X := by
  show Conj.sandwich (G : Matrix (Fin n) (Fin n) ℂ) ((G⁻¹ : (Matrix (Fin n) (Fin n) ℂ)ˣ) : Matrix (Fin n) (Fin n) ℂ)
      (Conj.sandwich (H : Matrix (Fin n) (Fin n) ℂ) ((H⁻¹ : (Matrix (Fin n) (Fin n) ℂ)ˣ) : Matrix (Fin n) (Fin n) ℂ) X)
    = Conj.sandwich ((G * H : (Matrix (Fin n) (Fin n) ℂ)ˣ) : Matrix (Fin n) (Fin n) ℂ)
        (((G * H)⁻¹ : (Matrix (Fin n) (Fin n) ℂ)ˣ) : Matrix (Fin n) (Fin n) ℂ) X
  rw [Conj.sandwich_comp, units_mul_inv_rev_matrix G H (G * H) (Units.val_mul G H), Units.val_mul]

end ComplexMatrixChains

section TensorPow

/-! ### `TensorPow M`（`Mat(2^M,ℂ)` の Lean の型）の具体版を必要十分版の特殊化として得る

具体版 `conj_mul_tensorPow`・`conj_one_tensorPow`（`ClaimTensorPowConjugationIsRingHom.lean`。`sign_flip_conjugation` Step 2・Step 3 が
`B = U`、`n = 2^{M_col}` で使う乗法性と単位性）を、`Conj.sandwich_mul`・`Conj.sandwich_one` の係数 `TensorPow M` の特殊化として得る。
`B^{-1}` は行列 `Binv` で、`Conj.sandwich_mul` の `u * b = 1` に `Binv * B = 1` を、`Conj.sandwich_one` の `b * u = 1` に `B * Binv = 1` を渡す。 -/

theorem conj_mul_tensorPow_of_necSuf {M : ℕ} (B Binv : TensorPow M) (hinv : Binv * B = 1) (A C : TensorPow M) :
    B * (A * C) * Binv = (B * A * Binv) * (B * C * Binv) :=
  Conj.sandwich_mul (b := B) (u := Binv) hinv A C

theorem conj_one_tensorPow_of_necSuf {M : ℕ} (B Binv : TensorPow M) (hinv : B * Binv = 1) :
    B * (1 : TensorPow M) * Binv = 1 :=
  Conj.sandwich_one (b := B) (u := Binv) hinv

end TensorPow

end Ising2D.Conjugation
