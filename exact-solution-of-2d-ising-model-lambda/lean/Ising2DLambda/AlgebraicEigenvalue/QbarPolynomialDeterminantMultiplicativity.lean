/-
多項式行列式の乗法性（`claim_polynomial_determinant_mul`）の具体版。値は Polynomial Qbar に固定する。
本文の証明の段との対応は次のとおり。

  本文の証明                                        このファイル
  c_{φ∘τ} = c_φ c_τ の五行                          qbarPolynomial_sign_comp
  T_τ と S_τ が互いに逆であることの三行二つ          qbarPolynomial_bijective_inner_sum の hGF・hFG
  τ による有限積の再添字付けの二行                   qbarPolynomial_bijective_inner_sum の hprod
  I(α(τ)) = c_τ det_x(B) の十一行                    qbarPolynomial_bijective_inner_sum の calc
  単射なら像の元の数が等しく全射                     qbarPolynomial_det_mul の hsurjective
  f ∉ U なら I(f) = 0、P(f) I(f) = 0 の二行          qbarPolynomial_det_mul の hzero
  α と β が互いに逆であることの三行二つ              qbarPolynomial_det_mul の hperm・hfun
  det_x(AB) = det_x(A) det_x(B) の十行               qbarPolynomial_det_mul の calc

本文の段の順は、零項の除去、α と β、T_τ と S_τ、係数の積、有限積の再添字付け、内側の和、外側の和である。
Lean では内側の和までを補題として先に置き、`qbarPolynomial_det_mul` の中では零項の除去、α と β、
外側の和の順に置く。外側の和の calc は本文の十行と一つずつ対応する。三行目の「α による有限和の
再添字付け」は、U 上の和と置換の上の和を α と β の往復で直接つなぐ（`Finset.sum_bij'`）。
β は U の元であること（全単射性）を引数に取るので、本文の「逆置換の値は f の全単射性から存在して
一意」の読みである。α と β が互いに逆であることの三行は、合成の定義の一行目を calc の左辺の形に
含め、残りの定義の二行を calc の二段に置く。
符号の乗法性は具体版 `finiteOrderedSign_comp`（`claim_permutation_sign_mul`）を引く。
-/
import Ising2DLambda.AlgebraicEigenvalue.QbarPolynomialNoninjectiveCancellation
import Ising2DLambda.AlgebraicEigenvalue.QbarPolynomialDeterminantFunctionExpansion
import Ising2DLambda.AlgebraicEigenvalue.PermutationSignFiniteOrderedSet

namespace Ising2DLambda.AlgebraicEigenvalue

open Finset

/-- 本文の符号の乗法性を整数の包含、定数多項式の写像の順で移す。 -/
theorem qbarPolynomial_sign_comp
    {J : Type*} [Fintype J] [LinearOrder J] (π τ : Equiv.Perm J) :
    Polynomial.C ((qbarPermutationSign (π * τ) : ℤ) : Qbar) =
      Polynomial.C ((qbarPermutationSign π : ℤ) : Qbar) *
        Polynomial.C ((qbarPermutationSign τ : ℤ) : Qbar) := by
  let c : Equiv.Perm J → Polynomial Qbar := fun σ =>
    Polynomial.C ((qbarPermutationSign σ : ℤ) : Qbar)
  change c (π * τ) = c π * c τ
  calc
    c (π * τ) = Polynomial.C ((qbarPermutationSign (π * τ) : ℤ) : Qbar) := rfl
    _ =
        Polynomial.C (((qbarPermutationSign π *
          qbarPermutationSign τ) : ℤ) : Qbar) := by
      change Polynomial.C ((IndependentFiniteOrderedSign.finiteOrderedSign (π * τ) : ℤ) : Qbar) =
        Polynomial.C (((IndependentFiniteOrderedSign.finiteOrderedSign π *
          IndependentFiniteOrderedSign.finiteOrderedSign τ) : ℤ) : Qbar)
      rw [IndependentFiniteOrderedSign.finiteOrderedSign_comp π τ]
    _ = Polynomial.C (((qbarPermutationSign π : ℤ) : Qbar) *
        ((qbarPermutationSign τ : ℤ) : Qbar)) := by rw [Int.cast_mul]
    _ = Polynomial.C ((qbarPermutationSign π : ℤ) : Qbar) *
        Polynomial.C ((qbarPermutationSign τ : ℤ) : Qbar) :=
      map_mul Polynomial.C _ _
    _ = c π * c τ := rfl

/-- 全単射で指定した行の内側和。σ = π ∘ τ の全単射を自分で構成する。 -/
theorem qbarPolynomial_bijective_inner_sum
    {J : Type*} [Fintype J] [LinearOrder J]
    (B : Matrix J J (Polynomial Qbar)) (τ : Equiv.Perm J) :
    (∑ σ : Equiv.Perm J,
      Polynomial.C ((qbarPermutationSign σ : ℤ) : Qbar) *
        ∏ i : J, B (τ i) (σ i)) =
      Polynomial.C ((qbarPermutationSign τ : ℤ) : Qbar) * qbarPolynomialDeterminant B := by
  classical
  let c : Equiv.Perm J → Polynomial Qbar := fun σ =>
    Polynomial.C ((qbarPermutationSign σ : ℤ) : Qbar)
  let I : (J → J) → Polynomial Qbar := fun f =>
    ∑ σ : Equiv.Perm J, c σ * ∏ i : J, B (f i) (σ i)
  let α : Equiv.Perm J → J → J := fun σ i => σ i
  let F : Equiv.Perm J → Equiv.Perm J := fun π => π * τ
  let G : Equiv.Perm J → Equiv.Perm J := fun σ => σ * τ.symm
  -- 右合成とその逆の両方を、各点で三等号ずつ確認する。
  have hGF (π : Equiv.Perm J) : G (F π) = π := by
    ext i
    calc
      G (F π) i = F π (τ.symm i) := rfl
      _ = π (τ (τ.symm i)) := rfl
      _ = π i := congrArg π (τ.apply_symm_apply i)
  have hFG (σ : Equiv.Perm J) : F (G σ) = σ := by
    ext i
    calc
      F (G σ) i = G σ (τ i) := rfl
      _ = σ (τ.symm (τ i)) := rfl
      _ = σ i := congrArg σ (τ.symm_apply_apply i)
  let e : Equiv.Perm J ≃ Equiv.Perm J :=
    { toFun := F, invFun := G, left_inv := hGF, right_inv := hFG }
  have hprod (π : Equiv.Perm J) :
      (∏ i : J, B (τ i) ((π * τ) i)) = ∏ j : J, B j (π j) := by
    calc
      (∏ i : J, B (τ i) ((π * τ) i)) = ∏ i : J, B (τ i) (π (τ i)) := rfl
      _ = ∏ j : J, B j (π j) := Equiv.prod_comp τ (fun j => B j (π j))
  calc
    I (α τ) = ∑ σ : Equiv.Perm J, c σ * ∏ i : J, B (α τ i) (σ i) := rfl
    _ = ∑ σ : Equiv.Perm J, c σ * ∏ i : J, B (τ i) (σ i) := rfl
    _ = ∑ π : Equiv.Perm J, c (F π) * ∏ i : J, B (τ i) (F π i) :=
      (Equiv.sum_comp e (fun σ => c σ * ∏ i : J, B (τ i) (σ i))).symm
    _ = ∑ π : Equiv.Perm J, c (π * τ) * ∏ i : J, B (τ i) ((π * τ) i) := rfl
    _ = ∑ π : Equiv.Perm J, c (π * τ) * ∏ i : J, B (τ i) (π (τ i)) := rfl
    _ = ∑ π : Equiv.Perm J, (c π * c τ) * ∏ i : J, B (τ i) (π (τ i)) := by
      refine Finset.sum_congr rfl ?_
      intro π _
      exact congrArg (· * ∏ i : J, B (τ i) ((π * τ) i)) (qbarPolynomial_sign_comp π τ)
    _ = ∑ π : Equiv.Perm J, (c π * c τ) * ∏ j : J, B j (π j) := by
      refine Finset.sum_congr rfl ?_
      intro π _
      exact congrArg ((c π * c τ) * ·) (hprod π)
    _ = ∑ π : Equiv.Perm J, (c τ * c π) * ∏ j : J, B j (π j) := by
      refine Finset.sum_congr rfl ?_
      intro π _
      exact congrArg (· * ∏ j : J, B j (π j)) (mul_comm (c π) (c τ))
    _ = ∑ π : Equiv.Perm J, c τ * (c π * ∏ j : J, B j (π j)) := by
      exact Finset.sum_congr rfl (fun π _ => mul_assoc _ _ _)
    _ = c τ * (∑ π : Equiv.Perm J, c π * ∏ j : J, B j (π j)) :=
      (Finset.mul_sum _ _ _).symm
    _ = c τ * qbarPolynomialDeterminant B :=
      congrArg (c τ * ·) (qbarPolynomial_det_row_expansion B).symm

/-- 非単射項を消し、全単射の写像と置換の往復 α・β で外側の和を置換の和へ移し、二つの行列式を分離する。
非空性は本文の主張の仮定で、展開 `qbarPolynomial_det_mul_function_expansion`
（`claim_polynomial_determinant_function_expansion`）へ渡すために要る。この再添字付け自体は空でも成り立つ。 -/
theorem qbarPolynomial_det_mul
    {J : Type*} [Fintype J] [LinearOrder J] [Nonempty J]
    (A B : Matrix J J (Polynomial Qbar)) :
    qbarPolynomialDeterminant (A * B) = qbarPolynomialDeterminant A * qbarPolynomialDeterminant B := by
  classical
  let c : Equiv.Perm J → Polynomial Qbar := fun σ =>
    Polynomial.C ((qbarPermutationSign σ : ℤ) : Qbar)
  let P : (J → J) → Polynomial Qbar := fun f => ∏ i : J, A i (f i)
  let I : (J → J) → Polynomial Qbar := fun f =>
    ∑ σ : Equiv.Perm J, c σ * ∏ i : J, B (f i) (σ i)
  let U : Finset (J → J) := univ.filter Function.Bijective
  -- 単射の像は元の集合と同じ個数を持ち、部分集合なので全体に等しい。
  have hsurjective (f : J → J) (hinj : Function.Injective f) : Function.Surjective f := by
    have hcard : (univ.image f).card = (univ : Finset J).card :=
      card_image_of_injective univ hinj
    have himage : univ.image f = (univ : Finset J) := by
      exact eq_of_subset_of_card_le (subset_univ _) (le_of_eq hcard.symm)
    intro j
    obtain ⟨i, _, hi⟩ := mem_image.mp (himage.symm ▸ mem_univ j)
    exact ⟨i, hi⟩
  have hzero (f : J → J) (hf : ¬Function.Bijective f) : P f * I f = 0 := by
    have hn : ¬Function.Injective f := by
      intro hinj
      exact hf ⟨hinj, hsurjective f hinj⟩
    have hinner : I f = 0 :=
      qbarPolynomial_noninjective_inner_sum_zero B f hn
    calc
      P f * I f = P f * 0 := congrArg (P f * ·) hinner
      _ = 0 := mul_zero _
  let α : Equiv.Perm J → J → J := fun τ i => τ i
  have hα (τ : Equiv.Perm J) (_ : τ ∈ (univ : Finset (Equiv.Perm J))) : α τ ∈ U :=
    mem_filter.mpr ⟨mem_univ _, τ.bijective⟩
  -- 逆置換の値は各点の唯一の逆像で、全単射性から定まる（`Equiv.ofBijective`）。
  let β : (f : J → J) → f ∈ U → Equiv.Perm J :=
    fun f hf => Equiv.ofBijective f (mem_filter.mp hf).2
  have hperm (τ : Equiv.Perm J) (hτ : τ ∈ (univ : Finset (Equiv.Perm J))) :
      β (α τ) (hα τ hτ) = τ := by
    ext i
    calc
      β (α τ) (hα τ hτ) i = α τ i := rfl
      _ = τ i := rfl
  have hfun (f : J → J) (hf : f ∈ U) : α (β f hf) = f := by
    funext i
    calc
      α (β f hf) i = β f hf i := rfl
      _ = f i := rfl
  calc
    qbarPolynomialDeterminant (A * B) = ∑ f : J → J, P f * I f :=
      qbarPolynomial_det_mul_function_expansion A B
    _ = ∑ f ∈ U, P f * I f := by
      symm
      apply Finset.sum_subset (Finset.filter_subset _ _)
      intro f _ hf
      exact hzero f (by simpa only [U, mem_filter, mem_univ, true_and] using hf)
    _ = ∑ τ : Equiv.Perm J, P (α τ) * I (α τ) :=
      (Finset.sum_bij' (fun τ _ => α τ) (fun f hf => β f hf) hα
        (fun _ _ => mem_univ _) hperm hfun (fun _ _ => rfl)).symm
    _ = ∑ τ : Equiv.Perm J, P (α τ) * (c τ * qbarPolynomialDeterminant B) := by
      refine Finset.sum_congr rfl ?_
      intro τ _
      exact congrArg (P (α τ) * ·) (qbarPolynomial_bijective_inner_sum B τ)
    _ = ∑ τ : Equiv.Perm J, (P (α τ) * c τ) * qbarPolynomialDeterminant B := by
      exact Finset.sum_congr rfl (fun τ _ => (mul_assoc _ _ _).symm)
    _ = ∑ τ : Equiv.Perm J, (c τ * P (α τ)) * qbarPolynomialDeterminant B := by
      refine Finset.sum_congr rfl ?_
      intro τ _
      exact congrArg (· * qbarPolynomialDeterminant B) (mul_comm (P (α τ)) (c τ))
    _ = (∑ τ : Equiv.Perm J, c τ * P (α τ)) * qbarPolynomialDeterminant B :=
      (Finset.sum_mul _ _ _).symm
    _ = (∑ τ : Equiv.Perm J, c τ * ∏ i : J, A i (α τ i)) * qbarPolynomialDeterminant B := rfl
    _ = (∑ τ : Equiv.Perm J, c τ * ∏ i : J, A i (τ i)) * qbarPolynomialDeterminant B := rfl
    _ = qbarPolynomialDeterminant A * qbarPolynomialDeterminant B :=
      congrArg (· * qbarPolynomialDeterminant B) (qbarPolynomial_det_row_expansion A).symm

end Ising2DLambda.AlgebraicEigenvalue
