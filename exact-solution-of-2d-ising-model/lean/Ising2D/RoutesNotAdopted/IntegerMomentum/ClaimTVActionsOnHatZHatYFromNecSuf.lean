/-
# `T_{(V)}` の `hat(Z)^{(-)}, hat(Y)` への作用（導出: 具体版は必要十分版の特殊化である）

具体版 `Ising2D/RoutesNotAdopted/IntegerMomentum/ClaimTVActionsOnHatZHatY.lean`（参照用ノート
`structured-latex/notes/integer_momentum_route_not_adopted.ts` の `T_V_hatZ_hatY` の形式化の記録）の
`TV_hatZ_hatY` が、必要十分版 `Ising2D/NecSuf/TVActionSandwich.lean` の `NecSuf.actsBy_TV_sandwich`
（任意の環の単元 `g_1, g_2` による共役の合成 `T_{g_1} ∘ T_{g_2} ∘ T_{g_1}` の作用行列は `B_1 B_2 B_1`）の
特殊化として得られることを述べる。具体版の `TV_hatZ_hatY` は作用行列の合成則 `ActsBy.comp` で示し、本ファイルを使わない。

## 整数運動量版と半整数運動量版は同じ必要十分版の別の特殊化であること

本文の章「離散 Fourier 変換による 2×2 行列 A(θ̃_μ) への帰着」の結論 `TVPlus_checkZ_checkY` を必要十分版から導いた
`TVPlus_checkZ_checkY_of_necSuf`（`EigenvalueProblem/ReductionToATheta/ClaimTVPlusActionFromNecSuf.lean`）と、
本ファイルの `TV_hatZ_hatY_via_sandwich` は、**まったく同じ必要十分版 `NecSuf.actsBy_TV_sandwich` の特殊化**である。
渡すものが `(hat(Z)^{(-)}_μ, hat(Y)_μ, B_1(θ_μ))` か `(check(Z)_μ, check(Y)_μ, B_1(θ~_μ))` かの違いしかない。
-/
import Ising2D.RoutesNotAdopted.IntegerMomentum.ClaimTVActionsOnHatZHatY
import Ising2D.NecSuf.TVActionSandwich

namespace Ising2D

variable {M : ℕ}

/-- **整数運動量版（もと 008 章 `<T_V_hatZ_hatY>`）を必要十分版 `NecSuf.actsBy_TV_sandwich` から導いたもの**。
具体版 `Ising2D.TV_hatZ_hatY` と同じ主張である。 -/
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
      (B1mat K1 ((thetaMu M μ : ℝ) : ℂ)) := actsBy_TConj_V1pmHalf hM K1 μ
  have h₂ : NecSuf.ActsBy' (NecSuf.TConj' (V2H2FormUnits M hs2 K2star)) (hatZMinus M μ) (hatY M μ)
      (B2mat K2star) := actsBy_TConj_V2H2Form hM hs2 K2star μ
  have h : ActsBy (TV (V1pmHalfUnits M K1 1) (V2H2FormUnits M hs2 K2star)).toLinearMap
      (hatZMinus M μ) (hatY M μ)
      (B1mat K1 ((thetaMu M μ : ℝ) : ℂ) * B2mat K2star * B1mat K1 ((thetaMu M μ : ℝ) : ℂ)) :=
    NecSuf.actsBy_TV_sandwich h₁ h₂
  rwa [B1_mul_B2_mul_B1_eq_AMat K K1 K2star (thetaMu M μ) hc1 hs1 hc2star hs2star hdual] at h

end Ising2D
