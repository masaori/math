/-
# `T_{(V)}` の `hat(Z)^{(-)}, hat(Y)` への作用（導出: 具体版は必要十分版の特殊化である）

具体版 `Ising2D/RoutesNotAdopted/IntegerMomentum/ClaimTVActionsOnHatZHatY.lean`（参照用ノート
`structured-latex/notes/integer_momentum_route_not_adopted.ts` の `ホロノミック量子場_p142下段_1`・`calc_of_TxT_hatZxhatY`・
`T_V_hatZ_hatY` の形式化の記録）の `actsBy_TConj_V1pmHalf`・`actsBy_TConj_V2H2Form` が必要十分版
`Ising2D/NecSuf/TVAction.lean` の `NecSuf.exp_conj_two_dim_actsBy`（`ad X` が `span{z, y}` を保つとき `exp X` の共役は
`twoDimConjMat α β s` で作用する）の特殊化として得られること（`actsBy_TConj_V1pmHalf_fromNecSuf`・`actsBy_TConj_V2H2Form_fromNecSuf`）と、
`TV_hatZ_hatY` が、必要十分版 `Ising2D/NecSuf/TVActionSandwich.lean` の `NecSuf.actsBy_TV_sandwich`
（任意の環の単元 `g_1, g_2` による共役の合成 `T_{g_1} ∘ T_{g_2} ∘ T_{g_1}` の作用行列は `B_1 B_2 B_1`）の
特殊化として得られることを述べる。具体版はノートの鎖（`exp_X_Y_exp_-X` → `extract_taylor_coefficient_of_Z_Y`）と作用行列の合成則 `ActsBy.comp` で示し、本ファイルを使わない。
`ad X` が `span{hat(Z)_μ^{(-)}, hat(Y)_μ}` を保つこと（`ad_V1pmHalf_*`・`ad_V2H2Form_*`）は、必要十分版へ渡す仮定の形にしたもので、`commutator_of_H_and_Z_Y` の (1)(3)(4)(6) の具体版（`ClaimCommutatorHAndHatZHatY.lean`）から得る。係数の突き合わせ `B1mat_eq_twoDimConjMat`・`B2mat_eq_twoDimConjMat` と `actsBy_TConj_matExpUnits`・`actsBy_TConj_smulUnits` は、運動量の取り方に依らないので本文の経路の導出 `EigenvalueProblem/ReductionToATheta/ClaimTActionsOnCheckFromNecSuf.lean` から使う。

## 整数運動量版と半整数運動量版は同じ必要十分版の別の特殊化であること

本文の章「離散 Fourier 変換による 2×2 行列 A(θ̃_μ) への帰着」の結論 `TVPlus_checkZ_checkY` を必要十分版から導いた
`TVPlus_checkZ_checkY_of_necSuf`（`EigenvalueProblem/ReductionToATheta/ClaimTVPlusActionFromNecSuf.lean`）と、
本ファイルの `TV_hatZ_hatY_via_sandwich` は、**まったく同じ必要十分版 `NecSuf.actsBy_TV_sandwich` の特殊化**である。
渡すものが `(hat(Z)^{(-)}_μ, hat(Y)_μ, B_1(θ_μ))` か `(check(Z)_μ, check(Y)_μ, B_1(θ~_μ))` かの違いしかない。
-/
import Ising2D.RoutesNotAdopted.IntegerMomentum.ClaimTVActionsOnHatZHatY
import Ising2D.RoutesNotAdopted.IntegerMomentum.ClaimCommutatorHAndHatZHatY
import Ising2D.EigenvalueProblem.ReductionToATheta.ClaimTActionsOnCheckFromNecSuf
import Ising2D.NecSuf.TVActionSandwich

namespace Ising2D

variable {M : ℕ}

open Ising2D.NecSuf (sinhc twoDimConjMat)

/-! ## `ad X` が `span{hat(Z)_μ^{(-)}, hat(Y)_μ}` を保つこと（必要十分版へ渡す仮定の形） -/

/-- `ad ((1/2) i K_1 H_1^{(-)})` は `span{hat(Z)_μ^{(-)}, hat(Y)_μ}` を保つ（`z` 側）。
`<commutator_of_H_and_Z_Y>` (1)（`lie_H1_hatZ_same`）の帰結。 -/
theorem ad_V1pmHalf_hatZMinus (hM : M ≠ 0) (K1 : ℂ) (μ : ℤ) :
    (((1 / 2 : ℂ) * Complex.I * K1) • H1 M 1) * hatZMinus M μ -
        hatZMinus M μ * (((1 / 2 : ℂ) * Complex.I * K1) • H1 M 1)
      = (Complex.I * K1 * Complex.exp (-((thetaMu M μ : ℝ) : ℂ) * Complex.I)) • hatY M μ := by
  rw [smul_mul_assoc, mul_smul_comm, ← smul_sub, hatZMinus_def, ← Ring.lie_def,
    lie_H1_hatZ_same hM (by norm_num) μ, smul_smul, ← expPhase_eq_exp_neg_thetaMu]
  congr 1
  ring

/-- 同上（`y` 側）。`<commutator_of_H_and_Z_Y>` (3)（`lie_H1_hatY`）の帰結。 -/
theorem ad_V1pmHalf_hatY (hM : M ≠ 0) (K1 : ℂ) (μ : ℤ) :
    (((1 / 2 : ℂ) * Complex.I * K1) • H1 M 1) * hatY M μ -
        hatY M μ * (((1 / 2 : ℂ) * Complex.I * K1) • H1 M 1)
      = (-Complex.I * K1 * Complex.exp (((thetaMu M μ : ℝ) : ℂ) * Complex.I)) •
          hatZMinus M μ := by
  rw [smul_mul_assoc, mul_smul_comm, ← smul_sub, ← Ring.lie_def,
    lie_H1_hatY hM (by norm_num) μ, smul_smul, ← expPhase_neg_eq_exp_thetaMu, hatZMinus_def]
  congr 1
  ring

/-- `e^{-iθ} e^{iθ} = 1`。 -/
private theorem exp_neg_mul_exp (θ : ℂ) :
    Complex.exp (-θ * Complex.I) * Complex.exp (θ * Complex.I) = 1 := by
  rw [← Complex.exp_add]
  simp

/-- `ad (i K_2^* H_2)` は `span{hat(Z)_μ^{(-)}, hat(Y)_μ}` を保つ（`z` 側）。
`<commutator_of_H_and_Z_Y>` (4)（`lie_H2_hatZMinus`）の帰結。 -/
theorem ad_V2H2Form_hatZMinus (hM : M ≠ 0) (K2star : ℂ) (μ : ℤ) :
    ((Complex.I * K2star) • H2 M) * hatZMinus M μ -
        hatZMinus M μ * ((Complex.I * K2star) • H2 M)
      = (-(2 * Complex.I * K2star)) • hatY M μ := by
  rw [smul_mul_assoc, mul_smul_comm, ← smul_sub, hatZMinus_def, ← Ring.lie_def,
    lie_H2_hatZMinus hM μ, smul_smul]
  congr 1
  ring

/-- 同上（`y` 側）。`<commutator_of_H_and_Z_Y>` (6)（`lie_H2_hatY`）の帰結。 -/
theorem ad_V2H2Form_hatY (hM : M ≠ 0) (K2star : ℂ) (μ : ℤ) :
    ((Complex.I * K2star) • H2 M) * hatY M μ - hatY M μ * ((Complex.I * K2star) • H2 M)
      = (2 * Complex.I * K2star) • hatZMinus M μ := by
  rw [smul_mul_assoc, mul_smul_comm, ← smul_sub, ← Ring.lie_def, lie_H2_hatY hM μ, smul_smul,
    hatZMinus_def]
  congr 1
  ring

/-! ## 具体版の作用の主張を必要十分版の特殊化として得る -/

/-- **ノート `calc_of_TxT_hatZxhatY` の第 1 式を必要十分版 `NecSuf.exp_conj_two_dim_actsBy` の特殊化として得たもの**
（`K1 : ℝ` の像 `(K1 : ℂ)` で使うと具体版 `actsBy_TConj_V1pmHalf` の主張になる）。 -/
theorem actsBy_TConj_V1pmHalf_fromNecSuf (hM : M ≠ 0) (K1 : ℂ) (μ : ℤ) :
    ActsBy (TConj (V1pmHalfUnits M K1 1)).toLinearMap (hatZMinus M μ) (hatY M μ)
      (B1mat K1 ((thetaMu M μ : ℝ) : ℂ)) := by
  rw [B1mat_eq_twoDimConjMat]
  refine actsBy_TConj_matExpUnits (ad_V1pmHalf_hatZMinus hM K1 μ) (ad_V1pmHalf_hatY hM K1 μ) ?_
  -- `αβ = (i K_1 e^{-iθ})(-i K_1 e^{iθ}) = K_1^2`（`i^2 = -1` と `e^{-iθ}e^{iθ} = 1`）
  have h := exp_neg_mul_exp ((thetaMu M μ : ℝ) : ℂ)
  have hI : Complex.I * Complex.I = -1 := Complex.I_mul_I
  linear_combination (-(K1 ^ 2)) * h +
    (K1 ^ 2 * Complex.exp (-((thetaMu M μ : ℝ) : ℂ) * Complex.I) *
      Complex.exp (((thetaMu M μ : ℝ) : ℂ) * Complex.I)) * hI

/-- **ノート `calc_of_TxT_hatZxhatY` の第 2 式を必要十分版の特殊化として得たもの**
（`K2star : ℝ` の像で使うと具体版 `actsBy_TConj_V2H2Form` の主張になる）。
`V_2` のスカラー因子 `(2s_2)^{M/2}` は共役で打ち消える（`NecSuf.conj_smul_eq`）。 -/
theorem actsBy_TConj_V2H2Form_fromNecSuf (hM : M ≠ 0) {s2 : ℝ} (hs2 : 0 < s2) (K2star : ℂ)
    (μ : ℤ) :
    ActsBy (TConj (V2H2FormUnits M hs2 K2star)).toLinearMap (hatZMinus M μ) (hatY M μ)
      (B2mat K2star) := by
  rw [B2mat_eq_twoDimConjMat]
  refine actsBy_TConj_smulUnits _ ?_
  refine actsBy_TConj_matExpUnits (ad_V2H2Form_hatZMinus hM K2star μ) (ad_V2H2Form_hatY hM K2star μ) ?_
  ring_nf
  rw [Complex.I_sq]
  ring

/-- **整数運動量版（もと 008 章 `<T_V_hatZ_hatY>`）を必要十分版 `NecSuf.actsBy_TV_sandwich` から導いたもの**。
`K1 K2star` を実数の像に限ると具体版 `Ising2D.TV_hatZ_hatY` の主張になる（`TV_hatZ_hatY_of_necSuf_real`）。 -/
theorem TV_hatZ_hatY_via_sandwich (hM : M ≠ 0) (K : IsingConst) (μ : ℤ) (K1 K2star : ℂ)
    {s2 : ℝ} (hs2 : 0 < s2)
    (hc1 : (K.c1 : ℂ) = Complex.cosh (2 * K1))
    (hs1 : (K.s1 : ℂ) = Complex.sinh (2 * K1))
    (hc2star : (K.c2star : ℂ) = Complex.cosh (2 * K2star))
    (hs2star : (K.s2star : ℂ) = Complex.sinh (2 * K2star))
    (hdual : (K.s2star : ℂ) * (K.c2 : ℂ) = (K.c2star : ℂ)) :
    ActsBy (TV (V1pmHalfUnits M K1 1) (V2H2FormUnits M hs2 K2star)).toLinearMap
      (hatZMinus M μ) (hatY M μ) (AMat K (thetaMu M μ)) := by
  -- 具体版の `ActsBy`・`TConj`・`TV` と必要十分版の `ActsBy'`・`TConj'`・`TV'` は同じ式の定義なので、
  -- `have` の型注釈（定義上の一致）で読み替える。
  have h₁ : NecSuf.ActsBy' (NecSuf.TConj' (V1pmHalfUnits M K1 1)) (hatZMinus M μ) (hatY M μ)
      (B1mat K1 ((thetaMu M μ : ℝ) : ℂ)) := actsBy_TConj_V1pmHalf_fromNecSuf hM K1 μ
  have h₂ : NecSuf.ActsBy' (NecSuf.TConj' (V2H2FormUnits M hs2 K2star)) (hatZMinus M μ) (hatY M μ)
      (B2mat K2star) := actsBy_TConj_V2H2Form_fromNecSuf hM hs2 K2star μ
  have h : ActsBy (TV (V1pmHalfUnits M K1 1) (V2H2FormUnits M hs2 K2star)).toLinearMap
      (hatZMinus M μ) (hatY M μ)
      (B1mat K1 ((thetaMu M μ : ℝ) : ℂ) * B2mat K2star * B1mat K1 ((thetaMu M μ : ℝ) : ℂ)) :=
    NecSuf.actsBy_TV_sandwich h₁ h₂
  rwa [B1_mul_B2_mul_B1_eq_AMat K K1 K2star (thetaMu M μ) hc1 hs1 hc2star hs2star hdual] at h

/-- **具体版 `actsBy_TConj_V1pmHalf` が必要十分版の特殊化として得られること**（README 4 節の要件 4）。 -/
theorem actsBy_TConj_V1pmHalf_of_necSuf_real (hM : M ≠ 0) (K1 : ℝ) (μ : ℤ) :
    ActsBy (TConj (V1pmHalfUnits M K1 1)).toLinearMap (hatZMinus M μ) (hatY M μ)
      (B1mat K1 ((thetaMu M μ : ℝ) : ℂ)) :=
  actsBy_TConj_V1pmHalf_fromNecSuf hM (K1 : ℂ) μ

/-- **具体版 `actsBy_TConj_V2H2Form` が必要十分版の特殊化として得られること**。 -/
theorem actsBy_TConj_V2H2Form_of_necSuf_real (hM : M ≠ 0) {s2 : ℝ} (hs2 : 0 < s2) (K2star : ℝ)
    (μ : ℤ) :
    ActsBy (TConj (V2H2FormUnits M hs2 K2star)).toLinearMap (hatZMinus M μ) (hatY M μ)
      (B2mat K2star) :=
  actsBy_TConj_V2H2Form_fromNecSuf hM hs2 (K2star : ℂ) μ

/-- **具体版 `TV_hatZ_hatY` が必要十分版 `NecSuf.actsBy_TV_sandwich` の特殊化として得られること**。 -/
theorem TV_hatZ_hatY_of_necSuf_real (hM : M ≠ 0) (K : IsingConst) (μ : ℤ) (K1 K2star : ℝ)
    {s2 : ℝ} (hs2 : 0 < s2)
    (hc1 : (K.c1 : ℂ) = Complex.cosh (2 * K1))
    (hs1 : (K.s1 : ℂ) = Complex.sinh (2 * K1))
    (hc2star : (K.c2star : ℂ) = Complex.cosh (2 * K2star))
    (hs2star : (K.s2star : ℂ) = Complex.sinh (2 * K2star))
    (hdual : (K.s2star : ℂ) * (K.c2 : ℂ) = (K.c2star : ℂ)) :
    ActsBy (TV (V1pmHalfUnits M K1 1) (V2H2FormUnits M hs2 K2star)).toLinearMap
      (hatZMinus M μ) (hatY M μ) (AMat K (thetaMu M μ)) :=
  TV_hatZ_hatY_via_sandwich hM K μ K1 K2star hs2 hc1 hs1 hc2star hs2star hdual

end Ising2D
