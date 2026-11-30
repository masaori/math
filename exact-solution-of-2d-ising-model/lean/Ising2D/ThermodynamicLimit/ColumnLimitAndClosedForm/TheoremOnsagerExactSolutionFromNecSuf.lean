/-
# `c(M) ≤ 2c_+(M)` を必要十分版の記録の特殊化として述べる（形式化の記録）

対応する人手の主張は `c_between_Lambda_half_and_twice_Lambda_half` の Step 2
（正本 `structured-latex/content/thermodynamic_limit_column_limit_and_closed_form.ts`）。

本ファイルの 3 宣言は、必要十分版の記録 `NecSuf.rayleighSup_le_two_mul_evenSectorRayleighSup`
（`NecSuf/EvenSectorUpperBound.lean`。人手の Step 2 が `W_ℝ`・`ε_ℝ` で書き直される前の形の形式化で、今の Step 2 の必要十分版ではない）を
`ε = epsilonR M`（成分ごとに `NecSuf.permMat flipConf` に等しい）で特殊化し、任意の橋渡し `EvenSectorBridge` の `W` について述べたものである。
人手の鎖と 1 対 1 ではない。人手の鎖と 1 対 1 の具体版は `TheoremOnsagerExactSolution.lean` の `c_le_twice_c_plus_physical` で、
通しの定理はそちらを引き、本ファイルを使わない。

記録は `c(M)`・`c_+(M)` を必要十分版の側の同じ式の定義 `NecSuf.rayleighSup'`・`evenSectorRayleighSup'` で述べる。
`onsager_step3_c_le_two_c_plus` はそれを具体版の `rayleighSup`・`evenSectorRayleighSup` の主張として受け取る（同じ式なので
定義を開けば一致する。一致を述べる補題は導出 `DefinitionSectorRayleighSupFromNecSuf.lean` にある）。
-/
import Ising2D.ThermodynamicLimit.ColumnLimitAndClosedForm.TheoremOnsagerExactSolution
import Ising2D.NecSuf.EvenSectorUpperBound

namespace Ising2D

open Matrix

variable {M : ℕ}

/-- 人手 `c_between_Lambda_half_and_twice_Lambda_half` Step 2 の主張を、成分が正で `ε` と可換な実対称行列 `W` 一般について
記録 `NecSuf.rayleighSup_le_two_mul_evenSectorRayleighSup`（Step 2 の前の形の形式化。今の Step 2 の必要十分版ではない）から
`ε = epsilonR M`（成分ごとに `permMat flipConf` に等しい）で特殊化したもの（形式化の記録）。
人手の鎖と 1 対 1 の具体版は `c_le_twice_c_plus_physical`（`TheoremOnsagerExactSolution.lean`）で、通しの定理はそちらを引く。 -/
theorem onsager_step3_c_le_two_c_plus {W : Matrix (Conf M) (Conf M) ℝ} (hW : W.IsSymm)
    (hpos : ∀ k l, 0 < W k l)
    (hcomm : epsilonR M * W = W * epsilonR M) :
    rayleighSup W ≤ 2 * evenSectorRayleighSup W (epsilonR M) := by
  have h : epsilonR M = NecSuf.permMat (flipConf (M := M)) :=
    Matrix.ext fun l k => by rw [epsilonR_apply, NecSuf.permMat_apply]
  rw [h] at hcomm ⊢
  exact NecSuf.rayleighSup_le_two_mul_evenSectorRayleighSup hW (fun k l => (hpos k l).le)
    flipConf_involutive hcomm

namespace EvenSectorBridge

variable {F : CheckFermi M} {D : VPlusData M F} (B : EvenSectorBridge M F D)

/-- 人手 `c_between_Lambda_half_and_twice_Lambda_half` Step 2 の `c(M) ≤ 2c_+(M) = 2Λ^{(1/2)}_M` を、任意の橋渡しの `W` について
記録の特殊化 `onsager_step3_c_le_two_c_plus` から出したもの（形式化の記録。人手の鎖と 1 対 1 ではない。具体的な `W` では
`rayleighSup_sandwich_LambdaM_physical` が `c_le_twice_c_plus_physical` を引く）。 -/
theorem rayleighSup_le_two_mul_LambdaM (P : IsingParam)
    (htr : 0 < ((epsilon M * D.V).trace).re)
    (hpos : ∀ k l, 0 < B.W k l)
    (hcomm : epsilonR M * B.W = B.W * epsilonR M)
    (hC : D.C = (2 * Real.sinh (2 * P.K2)) ^ ((M : ℝ) / 2))
    (hgam : ∑ μ : Fin M, D.gam μ
      = ∑ μ ∈ Finset.Icc 1 M, gammaFn P (tagPoint (1 / 2) M μ)) :
    rayleighSup B.W ≤ 2 * LambdaM P (1 / 2) M :=
  calc rayleighSup B.W
      ≤ 2 * evenSectorRayleighSup B.W (epsilonR M) :=
        onsager_step3_c_le_two_c_plus B.hWsymm hpos hcomm
    _ = 2 * LambdaM P (1 / 2) M := by
        rw [B.c_plus_equals_lamMax htr, lamMax_eq_LambdaM P hC hgam]

/-- 人手 `c_between_Lambda_half_and_twice_Lambda_half`（Step 1・Step 2 を合わせた挟み撃ち）を任意の橋渡しの `W` について述べたもの:
`Λ^{(1/2)}_M ≤ c(M) ≤ 2Λ^{(1/2)}_M`。Step 2 は記録の特殊化 `onsager_step3_c_le_two_c_plus` を通す（形式化の記録）。
通しの定理は具体的な `W` の `rayleighSup_sandwich_LambdaM_physical` を引き、これを使わない。 -/
theorem rayleighSup_sandwich_LambdaM (P : IsingParam)
    (htr : 0 < ((epsilon M * D.V).trace).re)
    (hpos : ∀ k l, 0 < B.W k l)
    (hcomm : epsilonR M * B.W = B.W * epsilonR M)
    (hC : D.C = (2 * Real.sinh (2 * P.K2)) ^ ((M : ℝ) / 2))
    (hgam : ∑ μ : Fin M, D.gam μ
      = ∑ μ ∈ Finset.Icc 1 M, gammaFn P (tagPoint (1 / 2) M μ)) :
    LambdaM P (1 / 2) M ≤ rayleighSup B.W ∧ rayleighSup B.W ≤ 2 * LambdaM P (1 / 2) M :=
  ⟨B.LambdaM_le_rayleighSup P htr hC hgam, B.rayleighSup_le_two_mul_LambdaM P htr hpos hcomm hC hgam⟩

end EvenSectorBridge

end Ising2D
