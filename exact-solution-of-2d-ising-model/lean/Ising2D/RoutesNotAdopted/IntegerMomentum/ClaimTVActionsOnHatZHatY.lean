/-
# 具体版: `T_{(V_1^{(±)})^{1/2}}`, `T_{V_2}`, `T_{(V)}` の `hat(Z)^{(-)}, hat(Y)` への作用

対応する人手の主張は、本文から参照用ノート `structured-latex/notes/integer_momentum_route_not_adopted.ts` へ
退避した次のものである（整数運動量の経路を本文から外したため）。本ファイルはその形式化の記録として残す。

* もと `TV1_hatZ_hatY_012_claim_TV1_TV2_actions`（ラベル `ホロノミック量子場_p142下段_1`）
  — `T_{(V_1^{(±)})^{1/2}}`, `T_{V_2}` の `hat(Z)_μ^{(-)}, hat(Y)_μ` への作用の 4 式
* もと `TV1_hatZ_hatY_014_claim_product_action_computation`（ラベル `calc_of_TxT_hatZxhatY`）
  — 4 式を 2 列に並べると作用行列が `B_1(θ_μ)`, `B_2` であること
* もと `TV1_hatZ_hatY_018_claim_T_V_action`（ラベル `T_V_hatZ_hatY`）
  — `(T_{(V)}(hat(Z)_μ^{(-)}), T_{(V)}(hat(Y)_μ)) = (hat(Z)_μ^{(-)}, hat(Y)_μ) A(2πμ/M)`

## 必要十分版と導出

必要十分版は `Ising2D/NecSuf/TVAction.lean`（`NecSuf.exp_conj_two_dim_actsBy`・`NecSuf.conj_smul_eq`）と
`Ising2D/NecSuf/TVActionSandwich.lean`（`NecSuf.actsBy_TV_sandwich`）である。本ファイルの作用の主張がその特殊化でもあることは
導出 `RoutesNotAdopted/IntegerMomentum/ClaimTVActionsOnHatZHatYFromNecSuf.lean` が述べ
（`actsBy_TConj_V1pmHalf_fromNecSuf`・`actsBy_TConj_V2H2Form_fromNecSuf`・`TV_hatZ_hatY_via_sandwich`）、
本ファイルはそれを import しない。

## 仮定つき版と無条件版

本ファイルの `TV_hatZ_hatY_of_action` / `TV_hatZ_hatY_of_action'` と
`RoutesNotAdopted/IntegerMomentum/DefinitionFermiPsi.lean` の `TV_psiDag_of_action` / `TV_psi_of_action` は、
`ActsBy`（原文の行ベクトル記法）を**明示的な仮定**に取る。本ファイルはその仮定を
`actsBy_TConj_V1pmHalf`・`actsBy_TConj_V2H2Form` で証明し、
`TV_hatZ_hatY`（原文 `<T_V_hatZ_hatY>`）と
`TV_psiDag` / `TV_psi`（原文 `<commutation_V_psi>`）を**無条件の定理**として与える。

## 証明の骨格（ノートとの対応）

ノートの `ホロノミック量子場_p142下段_1` の 4 式は、`T_{(V_1^{(±)})^{1/2}}` の 2 式が
「共役写像 `T` の定義 → `V_1^{(±)}` の指数表示 → 指数行列の平方根と逆元 → exp 共役の級数展開 → テイラー係数の抽出 → 行ベクトルと列ベクトルの積」、
`T_{V_2}` の 2 式が「共役写像 `T` の定義 → `V_2` の指数表示 → スカラー倍の行列の逆元 → スカラーの可換性 → スカラーとその逆元の積は 1 →
exp 共役の級数展開 → テイラー係数の抽出 → 行ベクトルと列ベクトルの積」の鎖で示されている。
本ファイルの `TConj_V1pmHalf_hatZMinus` ほか 4 本はその鎖を `calc` の段に 1 対 1 に写す（各段のコメントの「ノート」の番号）。
`extract_taylor_coefficient_of_Z_Y` の具体版は `ClaimExtractTaylorHatZHatY.lean`、その前提の
`cosh_sinh_coefficient_conversion` は `ClaimCoefficientConversionHatZHatY.lean`、
`nesting_of_commutator_of_H_and_Z` は `ClaimNestingCommutatorHatZHatY.lean` にある。
4 式を 2 列に並べて `B_1(θ_μ)`, `B_2` と突き合わせる段（ノートの `calc_of_TxT_hatZxhatY`）は
`actsBy_TConj_V1pmHalf`・`actsBy_TConj_V2H2Form` である。`T_{(V)}` の作用（ノートの `T_V_hatZ_hatY`）は、
合成則 `ActsBy.comp` で `B_1(θ_μ) B_2 B_1(θ_μ) = A(θ_μ)`（`B1_mul_B2_mul_B1_eq_AMat`）へ帰着させる。

ノートは `K_1, K_2^* ∈ ℝ` と置くので、`extract_taylor_coefficient_of_Z_Y` から先の主張は `K1 K2star : ℝ` で立てる
（実数であることは `sinh, cosh のテイラー展開`（`exponential_series_of_even_odd_power_terms`）が使う）。
係数の値の像 `(cosh K_1)_ℂ` を mathlib の `Complex.cosh` で書き直す段はノートの行ではない。

## 原文の符号の選択について

原文 `012` の証明は「本主張では `hat(Z)_μ^{(-)}` に作用させるので、`±` はいずれも `-`
（すなわち `H_1^{(-)}` と `hat(Z)_μ^{(-)}` の組）を選んで適用する」と明記している。
Lean の記法では `hat(Z)^{(-)} = hatZ M 1 μ`、`H_1^{(-)} = H1 M 1`（引数 `η` が原文の `∓1`）
なので、本ファイルでは一貫して `η = 1` を使う。`<commutator_of_H_and_Z_Y>` のうち
**偽であることが判明している (2)(5)**（`RoutesNotAdopted/IntegerMomentum/ClaimCommutatorHAndHatZHatY.lean` 冒頭参照）は
`hat(Z)^{(∓)}` すなわち逆符号の組についての式なので、**本ファイルの経路では一切使わない**。

## 残っている仮定について

`B_1 B_2 B_1 = A(θ)` には双対関係の帰結 `s_2^* c_2 = c_2^*` が要る（原文はこれを
明示していない。`Ising2D/MathematicalTools/InvertibleMatricesLinearMapCorrespondenceAndConjugation/DefinitionTgAndTV.lean` 冒頭「原文の問題」参照）。これは
**未形式化に由来する穴ではなく数学的に必要な仮定**なので、`hdual` として残す。
同様に `c_1 = cosh 2K_1` 等の `IsingConst` の成分と `K_1, K_2^*` の関係も仮定として持つ。
-/
import Ising2D.RoutesNotAdopted.IntegerMomentum.ClaimExtractTaylorHatZHatY
import Ising2D.EigenvalueProblem.ReductionToATheta.ClaimTActionsOnCheck
import Ising2D.MathematicalTools.InvertibleMatricesLinearMapCorrespondenceAndConjugation.DefinitionTgAndTV
import Ising2D.RoutesNotAdopted.IntegerMomentum.DefinitionFermiPsi

namespace Ising2D

variable {M : ℕ}

/-! ## 位相因子と `θ_μ` -/

/-- `exp(-i 2πμ/M) = exp(-θ_μ i)`（`θ_μ = 2πμ/M`）。`M = 0` でも両辺 `1` で成り立つ。 -/
theorem expPhase_eq_exp_neg_thetaMu (M : ℕ) (μ : ℤ) :
    expPhase M μ = Complex.exp (-((thetaMu M μ : ℝ) : ℂ) * Complex.I) := by
  rw [expPhase, thetaMu]
  congr 1
  push_cast
  ring

/-- `exp(-i 2π(-μ)/M) = exp(θ_μ i)`。 -/
theorem expPhase_neg_eq_exp_thetaMu (M : ℕ) (μ : ℤ) :
    expPhase M (-μ) = Complex.exp (((thetaMu M μ : ℝ) : ℂ) * Complex.I) := by
  rw [expPhase, thetaMu]
  congr 1
  push_cast
  ring

/-! ## ノート `ホロノミック量子場_p142下段_1` の 4 式 -/

/-- **ノートの第 1 式**: `T_{(V_1^{(±)})^{1/2}}(hat(Z)_μ^{(-)})
= cosh(K_1) hat(Z)_μ^{(-)} + i exp(-i2πμ/M) sinh(K_1) hat(Y)_μ`（ノートどおり `±` は `-`、すなわち `η = 1`）。 -/
theorem TConj_V1pmHalf_hatZMinus (hM : M ≠ 0) (K1 : ℝ) (μ : ℤ) :
    TConj (V1pmHalfUnits M K1 1) (hatZMinus M μ)
      = Complex.cosh K1 • hatZMinus M μ
        + (Complex.I * expPhase M μ * Complex.sinh K1) • hatY M μ := by
  calc TConj (V1pmHalfUnits M K1 1) (hatZMinus M μ)
      -- ノート 1: 共役写像 `T` の定義（`def_T_g`）
      = ((V1pmHalfUnits M K1 1 : (TensorPow M)ˣ) : TensorPow M) * hatZMinus M μ *
          (((V1pmHalfUnits M K1 1)⁻¹ : (TensorPow M)ˣ) : TensorPow M) := TConj_apply _ _
      -- ノート 2・3: `V_1^{(±)}` の指数表示と指数行列の平方根（Lean では `(V_1^{(±)})^{1/2}` を `exp((i/2)K_1H_1^{(±)})` で定義する）
    _ = matExp (((1 / 2 : ℂ) * Complex.I * K1) • H1 M 1) * hatZMinus M μ *
          (((matExpUnits (((1 / 2 : ℂ) * Complex.I * K1) • H1 M 1))⁻¹ : (TensorPow M)ˣ) :
            TensorPow M) := by rw [V1pmHalfUnits_val, V1pmHalf]; rfl
      -- ノート 3: 指数行列の逆元 `exp(X)^{-1} = exp(-X)`（`matrix_exp_conjugation` (3)）
    _ = matExp (((1 / 2 : ℂ) * Complex.I * K1) • H1 M 1) * hatZMinus M μ *
          matExp (-(((1 / 2 : ℂ) * Complex.I * K1) • H1 M 1)) := by rw [matExpUnits_inv]
      -- ノート 4: `exp_X_Y_exp_-X`
    _ = ∑' n : ℕ, ((n.factorial : ℂ))⁻¹ •
          adPow (((1 / 2 : ℂ) * Complex.I * K1) • H1 M 1) n (hatZ M 1 μ) :=
        matExp_conj_eq_tsum _ _
      -- ノート 5: `extract_taylor_coefficient_of_Z_Y` (h1.z)（`η = 1`）
    _ = Complex.cosh K1 • hatZMinus M μ
          + (Complex.I * expPhase M μ * Complex.sinh K1) • hatY M μ :=
        (extract_taylor_H1_hatZ hM (by norm_num) K1 μ).2.trans (by
          rw [Complex.ofReal_cosh, Complex.ofReal_sinh, hatZMinus_def])
          -- 右の `rw` は値の像 `(cosh K_1)_ℂ` を mathlib の `Complex.cosh` で書き直す段（ノートの行ではない）

/-- **ノートの第 2 式**: `T_{(V_1^{(±)})^{1/2}}(hat(Y)_μ)
= -i exp(i2πμ/M) sinh(K_1) hat(Z)_μ^{(-)} + cosh(K_1) hat(Y)_μ`。 -/
theorem TConj_V1pmHalf_hatY (hM : M ≠ 0) (K1 : ℝ) (μ : ℤ) :
    TConj (V1pmHalfUnits M K1 1) (hatY M μ)
      = (-Complex.I * expPhase M (-μ) * Complex.sinh K1) • hatZMinus M μ
        + Complex.cosh K1 • hatY M μ := by
  calc TConj (V1pmHalfUnits M K1 1) (hatY M μ)
      -- ノート 1: 共役写像 `T` の定義（`def_T_g`）
      = ((V1pmHalfUnits M K1 1 : (TensorPow M)ˣ) : TensorPow M) * hatY M μ *
          (((V1pmHalfUnits M K1 1)⁻¹ : (TensorPow M)ˣ) : TensorPow M) := TConj_apply _ _
      -- ノート 2・3: `V_1^{(±)}` の指数表示と指数行列の平方根
    _ = matExp (((1 / 2 : ℂ) * Complex.I * K1) • H1 M 1) * hatY M μ *
          (((matExpUnits (((1 / 2 : ℂ) * Complex.I * K1) • H1 M 1))⁻¹ : (TensorPow M)ˣ) :
            TensorPow M) := by rw [V1pmHalfUnits_val, V1pmHalf]; rfl
      -- ノート 3: 指数行列の逆元
    _ = matExp (((1 / 2 : ℂ) * Complex.I * K1) • H1 M 1) * hatY M μ *
          matExp (-(((1 / 2 : ℂ) * Complex.I * K1) • H1 M 1)) := by rw [matExpUnits_inv]
      -- ノート 4: `exp_X_Y_exp_-X`
    _ = ∑' n : ℕ, ((n.factorial : ℂ))⁻¹ •
          adPow (((1 / 2 : ℂ) * Complex.I * K1) • H1 M 1) n (hatY M μ) :=
        matExp_conj_eq_tsum _ _
      -- ノート 5: `extract_taylor_coefficient_of_Z_Y` (h1.y)（`η = 1`）
    _ = (-Complex.I * expPhase M (-μ) * Complex.sinh K1) • hatZMinus M μ
          + Complex.cosh K1 • hatY M μ :=
        (extract_taylor_H1_hatY hM (by norm_num) K1 μ).2.trans (by
          rw [Complex.ofReal_cosh, Complex.ofReal_sinh, hatZMinus_def])
          -- 右の `rw` は値の像を mathlib の `Complex.cosh`・`Complex.sinh` で書き直す段（ノートの行ではない）

/-- **ノートの第 3 式**（`V_2` を `V2_exponential_representation` の右辺 `V2H2Form` で書いた形）:
`T_{V_2}(hat(Z)_μ^{(-)}) = cosh(2K_2^*) hat(Z)_μ^{(-)} - i sinh(2K_2^*) hat(Y)_μ`。
前因子 `(2s_2)^{M/2}` を打ち消すノートの 4・5 行目は、本文の経路の `V2H2Form` 版と同じ `smul_conj_smul_inv_eq`（`ClaimTActionsOnCheck.lean`）で受ける。
この補題はノートが引く「スカラーは任意の元と可換」を、mathlib の `smul_comm`・`mul_inv_cancel₀` で閉じており、根拠の名前がノートと異なる。 -/
theorem TConj_V2H2Form_hatZMinus (hM : M ≠ 0) {s2 : ℝ} (hs2 : 0 < s2) (K2star : ℝ) (μ : ℤ) :
    TConj (V2H2FormUnits M hs2 K2star) (hatZMinus M μ)
      = Complex.cosh (2 * K2star) • hatZMinus M μ
        + (-Complex.I * Complex.sinh (2 * K2star)) • hatY M μ := by
  calc TConj (V2H2FormUnits M hs2 K2star) (hatZMinus M μ)
      -- ノート 1: 共役写像 `T` の定義（`def_T_g`）
      = ((V2H2FormUnits M hs2 K2star : (TensorPow M)ˣ) : TensorPow M) * hatZMinus M μ *
          (((V2H2FormUnits M hs2 K2star)⁻¹ : (TensorPow M)ˣ) : TensorPow M) := TConj_apply _ _
      -- ノート 2・3: `V_2` の指数表示と、スカラー倍の行列の逆元 `(cA)^{-1} = c^{-1}A^{-1}`（逆元は `V2H2FormUnits` の定義で `c^{-1}exp(-X)`）
    _ = ((((2 * s2) ^ ((M : ℝ) / 2) : ℝ) : ℂ) • matExp ((Complex.I * K2star) • H2 M)) *
          hatZMinus M μ *
          (((((2 * s2) ^ ((M : ℝ) / 2) : ℝ) : ℂ))⁻¹ •
            matExp (-((Complex.I * K2star) • H2 M))) := rfl
      -- ノート 4・5: スカラーは任意の元と可換、スカラーとその逆元の積は 1（`smul_conj_smul_inv_eq`）
    _ = matExp ((Complex.I * K2star) • H2 M) * hatZMinus M μ *
          matExp (-((Complex.I * K2star) • H2 M)) := smul_conj_smul_inv_eq hs2 _ _
      -- ノート 6: `exp_X_Y_exp_-X`
    _ = ∑' n : ℕ, ((n.factorial : ℂ))⁻¹ • adPow ((Complex.I * K2star) • H2 M) n (hatZ M 1 μ) :=
        matExp_conj_eq_tsum _ _
      -- ノート 7: `extract_taylor_coefficient_of_Z_Y` (h2.z−)
    _ = Complex.cosh (2 * K2star) • hatZMinus M μ
          + (-Complex.I * Complex.sinh (2 * K2star)) • hatY M μ :=
        (extract_taylor_H2_hatZMinus hM K2star μ).2.trans (by
          simp only [Complex.ofReal_cosh, Complex.ofReal_sinh, Complex.ofReal_mul,
            ← complex_two_eq_ofReal_two, hatZMinus_def])
          -- 右の `simp only` は値の像 `(cosh 2K_2^*)_ℂ` を mathlib の `Complex.cosh` で書き直す段（ノートの行ではない）

/-- **ノートの第 4 式**（`V_2` を `V2H2Form` で書いた形）:
`T_{V_2}(hat(Y)_μ) = i sinh(2K_2^*) hat(Z)_μ^{(-)} + cosh(2K_2^*) hat(Y)_μ`。 -/
theorem TConj_V2H2Form_hatY (hM : M ≠ 0) {s2 : ℝ} (hs2 : 0 < s2) (K2star : ℝ) (μ : ℤ) :
    TConj (V2H2FormUnits M hs2 K2star) (hatY M μ)
      = (Complex.I * Complex.sinh (2 * K2star)) • hatZMinus M μ
        + Complex.cosh (2 * K2star) • hatY M μ := by
  calc TConj (V2H2FormUnits M hs2 K2star) (hatY M μ)
      -- ノート 1: 共役写像 `T` の定義（`def_T_g`）
      = ((V2H2FormUnits M hs2 K2star : (TensorPow M)ˣ) : TensorPow M) * hatY M μ *
          (((V2H2FormUnits M hs2 K2star)⁻¹ : (TensorPow M)ˣ) : TensorPow M) := TConj_apply _ _
      -- ノート 2・3: `V_2` の指数表示と、スカラー倍の行列の逆元 `(cA)^{-1} = c^{-1}A^{-1}`（逆元は `V2H2FormUnits` の定義で `c^{-1}exp(-X)`）
    _ = ((((2 * s2) ^ ((M : ℝ) / 2) : ℝ) : ℂ) • matExp ((Complex.I * K2star) • H2 M)) *
          hatY M μ *
          (((((2 * s2) ^ ((M : ℝ) / 2) : ℝ) : ℂ))⁻¹ •
            matExp (-((Complex.I * K2star) • H2 M))) := rfl
      -- ノート 4・5: スカラーは任意の元と可換、スカラーとその逆元の積は 1（`smul_conj_smul_inv_eq`）
    _ = matExp ((Complex.I * K2star) • H2 M) * hatY M μ *
          matExp (-((Complex.I * K2star) • H2 M)) := smul_conj_smul_inv_eq hs2 _ _
      -- ノート 6: `exp_X_Y_exp_-X`
    _ = ∑' n : ℕ, ((n.factorial : ℂ))⁻¹ • adPow ((Complex.I * K2star) • H2 M) n (hatY M μ) :=
        matExp_conj_eq_tsum _ _
      -- ノート 7: `extract_taylor_coefficient_of_Z_Y` (h2.y)
    _ = (Complex.I * Complex.sinh (2 * K2star)) • hatZMinus M μ
          + Complex.cosh (2 * K2star) • hatY M μ :=
        (extract_taylor_H2_hatY hM K2star μ).2.trans (by
          simp only [Complex.ofReal_cosh, Complex.ofReal_sinh, Complex.ofReal_mul,
            ← complex_two_eq_ofReal_two, hatZMinus_def])
          -- 右の `simp only` は値の像を mathlib の `Complex.cosh`・`Complex.sinh` で書き直す段（ノートの行ではない）

/-! ## ノート `calc_of_TxT_hatZxhatY`（4 式を 2 列に並べる） -/

/-- **ノート `ホロノミック量子場_p142下段_1` の第 1・第 2 式を 2 列に並べた形**（`T_{(V_1^{(±)})^{1/2}}` の作用行列は `B_1(θ_μ)`）。
ノートの最後の行（行ベクトルと列ベクトルの積の定義）は `ActsBy` の定義であり、`B_1(θ_μ)` の成分と突き合わせる。 -/
theorem actsBy_TConj_V1pmHalf (hM : M ≠ 0) (K1 : ℝ) (μ : ℤ) :
    ActsBy (TConj (V1pmHalfUnits M K1 1)).toLinearMap (hatZMinus M μ) (hatY M μ)
      (B1mat K1 ((thetaMu M μ : ℝ) : ℂ)) := by
  constructor
  · change TConj (V1pmHalfUnits M K1 1) (hatZMinus M μ) = _
    rw [TConj_V1pmHalf_hatZMinus hM K1 μ, B1mat_zero_zero, B1mat_one_zero,
      expPhase_eq_exp_neg_thetaMu]
  · change TConj (V1pmHalfUnits M K1 1) (hatY M μ) = _
    rw [TConj_V1pmHalf_hatY hM K1 μ, B1mat_zero_one, B1mat_one_one,
      expPhase_neg_eq_exp_thetaMu]

/-- **ノートの第 3・第 4 式を 2 列に並べた形**（`T_{V_2}` の作用行列は `B_2`）。 -/
theorem actsBy_TConj_V2H2Form (hM : M ≠ 0) {s2 : ℝ} (hs2 : 0 < s2) (K2star : ℝ) (μ : ℤ) :
    ActsBy (TConj (V2H2FormUnits M hs2 K2star)).toLinearMap (hatZMinus M μ) (hatY M μ)
      (B2mat K2star) := by
  constructor
  · change TConj (V2H2FormUnits M hs2 K2star) (hatZMinus M μ) = _
    rw [TConj_V2H2Form_hatZMinus hM hs2 K2star μ, B2mat_zero_zero, B2mat_one_zero]
  · change TConj (V2H2FormUnits M hs2 K2star) (hatY M μ) = _
    rw [TConj_V2H2Form_hatY hM hs2 K2star μ, B2mat_zero_one, B2mat_one_one]

/-! ## `T_{(V)}` の `hat(Z)^{(-)}, hat(Y)` への作用（仮定つき） -/

/-- **原文 `T_V_hatZ_hatY`（仮定つきの形）**。

`hT1`, `hT2` は原文 `ホロノミック量子場_p142下段_1` の内容で、ここでは仮定として受け取る。
仮定から先（合成則による `B_1 B_2 B_1` の計算と `B_1 B_2 B_1 = A(θ)`）をここで証明する。
仮定は下の `actsBy_TConj_V1pmHalf`・`actsBy_TConj_V2H2Form` で埋まり、無条件版が `TV_hatZ_hatY` である。 -/
theorem TV_hatZ_hatY_of_action (K : IsingConst) (μ : ℤ) (K1 K2star : ℂ) (θ : ℝ)
    (T1 T2 : TensorPow M →ₗ[ℂ] TensorPow M)
    (hT1 : ActsBy T1 (hatZMinus M μ) (hatY M μ) (B1mat K1 (θ : ℂ)))
    (hT2 : ActsBy T2 (hatZMinus M μ) (hatY M μ) (B2mat K2star))
    (hc1 : (K.c1 : ℂ) = Complex.cosh (2 * K1))
    (hs1 : (K.s1 : ℂ) = Complex.sinh (2 * K1))
    (hc2star : (K.c2star : ℂ) = Complex.cosh (2 * K2star))
    (hs2star : (K.s2star : ℂ) = Complex.sinh (2 * K2star))
    (hdual : (K.s2star : ℂ) * (K.c2 : ℂ) = (K.c2star : ℂ)) :
    ActsBy (T1 ∘ₗ T2 ∘ₗ T1) (hatZMinus M μ) (hatY M μ) (AMat K θ) := by
  have h := (hT1.comp hT2).comp hT1
  rw [← mul_assoc] at h
  rwa [B1_mul_B2_mul_B1_eq_AMat K K1 K2star θ hc1 hs1 hc2star hs2star hdual] at h

/-- 上を `T_{(V)} = T_{g_1} ∘ T_{g_2} ∘ T_{g_1}` の形で述べたもの。 -/
theorem TV_hatZ_hatY_of_action' (K : IsingConst) (μ : ℤ) (K1 K2star : ℂ) (θ : ℝ)
    (g1 g2 : (TensorPow M)ˣ)
    (hT1 : ActsBy (TConj g1).toLinearMap (hatZMinus M μ) (hatY M μ) (B1mat K1 (θ : ℂ)))
    (hT2 : ActsBy (TConj g2).toLinearMap (hatZMinus M μ) (hatY M μ) (B2mat K2star))
    (hc1 : (K.c1 : ℂ) = Complex.cosh (2 * K1))
    (hs1 : (K.s1 : ℂ) = Complex.sinh (2 * K1))
    (hc2star : (K.c2star : ℂ) = Complex.cosh (2 * K2star))
    (hs2star : (K.s2star : ℂ) = Complex.sinh (2 * K2star))
    (hdual : (K.s2star : ℂ) * (K.c2 : ℂ) = (K.c2star : ℂ)) :
    ActsBy (TV g1 g2).toLinearMap (hatZMinus M μ) (hatY M μ) (AMat K θ) := by
  have h := TV_hatZ_hatY_of_action K μ K1 K2star θ
    (TConj g1).toLinearMap (TConj g2).toLinearMap hT1 hT2 hc1 hs1 hc2star hs2star hdual
  exact h

/-! ## `T_{(V)}` の作用（原文 `<T_V_hatZ_hatY>`、無条件版） -/

/-- **原文 `<T_V_hatZ_hatY>`（無条件版）**:

  `(T_{(V)}(hat(Z)_μ^{(-)}), T_{(V)}(hat(Y)_μ)) = (hat(Z)_μ^{(-)}, hat(Y)_μ) A(θ_μ)`

上の `TV_hatZ_hatY_of_action'` の
`ActsBy` の仮定 `hT1`, `hT2` を、`actsBy_TConj_V1pmHalf` / `actsBy_TConj_V2H2Form` で埋めた形。

残る仮定は「`IsingConst` の成分が `K_1, K_2^*` の双曲線関数であること」と
双対関係の帰結 `hdual : s_2^* c_2 = c_2^*` だけで、いずれも**数学的に必要**な仮定である
（未形式化に由来する仮定は残っていない）。 -/
theorem TV_hatZ_hatY (hM : M ≠ 0) (K : IsingConst) (μ : ℤ) (K1 K2star : ℝ)
    {s2 : ℝ} (hs2 : 0 < s2)
    (hc1 : (K.c1 : ℂ) = Complex.cosh (2 * K1))
    (hs1 : (K.s1 : ℂ) = Complex.sinh (2 * K1))
    (hc2star : (K.c2star : ℂ) = Complex.cosh (2 * K2star))
    (hs2star : (K.s2star : ℂ) = Complex.sinh (2 * K2star))
    (hdual : (K.s2star : ℂ) * (K.c2 : ℂ) = (K.c2star : ℂ)) :
    ActsBy (TV (V1pmHalfUnits M K1 1) (V2H2FormUnits M hs2 K2star)).toLinearMap
      (hatZMinus M μ) (hatY M μ) (AMat K (thetaMu M μ)) :=
  TV_hatZ_hatY_of_action' K μ K1 K2star (thetaMu M μ) _ _
    (actsBy_TConj_V1pmHalf hM K1 μ) (actsBy_TConj_V2H2Form hM hs2 K2star μ)
    hc1 hs1 hc2star hs2star hdual

/-! ## `ψ_μ^†`, `ψ_μ` が `T_{(V)}` の固有ベクトルであること（原文 `<commutation_V_psi>`、無条件版） -/

variable (K : IsingConst)

/-- **原文 `<commutation_V_psi>` 第 1 式（無条件版）**: `T_{(V)}(ψ_μ^†) = λ_{+,μ} ψ_μ^†`。

`RoutesNotAdopted/IntegerMomentum/DefinitionFermiPsi.lean` の `TV_psiDag_of_action` が持っていた
`ActsBy` の仮定 `hT` を `TV_hatZ_hatY` で埋めた形。 -/
theorem TV_psiDag (hM : M ≠ 0) (μ : ℤ) (t : ℂ) (K1 K2star : ℝ) {s2 : ℝ} (hs2 : 0 < s2)
    (ht : t ^ 2 = gamma2 K (thetaMu M μ) * gamma2 K (-thetaMu M μ))
    (hg : gamma2 K (thetaMu M μ) ≠ 0)
    (hc1 : (K.c1 : ℂ) = Complex.cosh (2 * K1))
    (hs1 : (K.s1 : ℂ) = Complex.sinh (2 * K1))
    (hc2star : (K.c2star : ℂ) = Complex.cosh (2 * K2star))
    (hs2star : (K.s2star : ℂ) = Complex.sinh (2 * K2star))
    (hdual : (K.s2star : ℂ) * (K.c2 : ℂ) = (K.c2star : ℂ)) :
    (TV (V1pmHalfUnits M K1 1) (V2H2FormUnits M hs2 K2star)).toLinearMap (psiDag K M μ t)
      = Dmat K (thetaMu M μ) t 0 0 • psiDag K M μ t :=
  TV_psiDag_of_action K hM μ t ht hg _
    (TV_hatZ_hatY hM K μ K1 K2star hs2 hc1 hs1 hc2star hs2star hdual)

/-- **原文 `<commutation_V_psi>` 第 2 式（無条件版）**: `T_{(V)}(ψ_μ) = λ_{-,μ} ψ_μ`。 -/
theorem TV_psi (hM : M ≠ 0) (μ : ℤ) (t : ℂ) (K1 K2star : ℝ) {s2 : ℝ} (hs2 : 0 < s2)
    (ht : t ^ 2 = gamma2 K (thetaMu M μ) * gamma2 K (-thetaMu M μ))
    (hg : gamma2 K (thetaMu M μ) ≠ 0)
    (hc1 : (K.c1 : ℂ) = Complex.cosh (2 * K1))
    (hs1 : (K.s1 : ℂ) = Complex.sinh (2 * K1))
    (hc2star : (K.c2star : ℂ) = Complex.cosh (2 * K2star))
    (hs2star : (K.s2star : ℂ) = Complex.sinh (2 * K2star))
    (hdual : (K.s2star : ℂ) * (K.c2 : ℂ) = (K.c2star : ℂ)) :
    (TV (V1pmHalfUnits M K1 1) (V2H2FormUnits M hs2 K2star)).toLinearMap (psi K M μ t)
      = Dmat K (thetaMu M μ) t 1 1 • psi K M μ t :=
  TV_psi_of_action K hM μ t ht hg _
    (TV_hatZ_hatY hM K μ K1 K2star hs2 hc1 hs1 hc2star hs2star hdual)

/-- 上の 2 式を原文の `λ_{±,μ} = γ_1(θ_μ) ∓ i t` の明示形で書いた無条件版。 -/
theorem TV_psiDag_psi (hM : M ≠ 0) (μ : ℤ) (t : ℂ) (K1 K2star : ℝ) {s2 : ℝ} (hs2 : 0 < s2)
    (ht : t ^ 2 = gamma2 K (thetaMu M μ) * gamma2 K (-thetaMu M μ))
    (hg : gamma2 K (thetaMu M μ) ≠ 0)
    (hc1 : (K.c1 : ℂ) = Complex.cosh (2 * K1))
    (hs1 : (K.s1 : ℂ) = Complex.sinh (2 * K1))
    (hc2star : (K.c2star : ℂ) = Complex.cosh (2 * K2star))
    (hs2star : (K.s2star : ℂ) = Complex.sinh (2 * K2star))
    (hdual : (K.s2star : ℂ) * (K.c2 : ℂ) = (K.c2star : ℂ)) :
    (TV (V1pmHalfUnits M K1 1) (V2H2FormUnits M hs2 K2star)).toLinearMap (psiDag K M μ t)
        = (gamma1 K (thetaMu M μ) - Complex.I * t) • psiDag K M μ t
      ∧ (TV (V1pmHalfUnits M K1 1) (V2H2FormUnits M hs2 K2star)).toLinearMap (psi K M μ t)
        = (gamma1 K (thetaMu M μ) + Complex.I * t) • psi K M μ t :=
  TV_psiDag_psi_of_action K hM μ t ht hg _
    (TV_hatZ_hatY hM K μ K1 K2star hs2 hc1 hs1 hc2star hs2star hdual)

end Ising2D
