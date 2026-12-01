/-
# 章 016・017 の結果で `Ising2D.VPlusData` の仮定を埋める

正本: `structured-latex/content/eigenvalue_problem_eigenvalues_of_V_plus.ts`
（`constant_c_value_even_sector`, `eigenvalues_of_V_plus`）と
`structured-latex/content/eigenvalue_problem_diagonalization_and_exponential_form.ts`（`gamma_theta_tilde_mu_positive` の `γ(θ̃_μ) > 0`）。

## 何を構成するか

`Ising2D.VPlusData`（`EigenvalueProblem/EigenvectorOfMaxEigenvalue/ClaimTraceEpsilonVPlusViaCheckEigenvalues.lean`）の

  `V^{(+)} Q̌_ε = Λ̌_ε Q̌_ε`,  `Λ̌_ε = C exp(∑_μ γ_μ(ε_μ - 1/2))`,  `C > 0`,  `γ_μ > 0`

を、具体的な `V^{(+)}` について構成する（`Ising2D.vPlusDataOf`）。使うものは次のとおりである。

| 使うもの | 何を与えるか | 出典 |
| --- | --- | --- |
| `Ising2D.VPlus_mul_Qproj` | `eigenvalues_of_V_plus` (1) の `V^{(+)} Q̌_ε = (Λ̌_ε)_ℂ Q̌_ε`（中で `constant_c_value_even_sector` が `c` を定める） | 017 |
| `Ising2D.VPlus_eq_smul_checkVprime_of_dual` | `∃ c ≠ 0, V^{(+)} = c V̌'`（仮定は双対関係だけ） | 016 |
| `Ising2D.gammaFn_thetaTilde_pos` | `γ(θ̃_μ) > 0`（無条件） | 017（章 015 の内容） |

## 噛み合わせ（本ファイルの橋渡し部分）

章 017 の `Ising2D.CheckFermiSetup` は添字型が `CheckIdx M`、章 018 の
`Ising2D.CheckFermi` は `Fin M` である。両者は名前を付けた写像 `Ising2D.finIndexToZZ`（`def_index_set_from_one_to_n`）の像で
1 対 1 に対応するので、`Ising2D.finCheckIdxEquiv` を置き、
`X̌` が両側で同じ行列であること（`Ising2D.checkFermiSetupOf_Vprime`）を示して
章 017 の `VPlus_mul_Qproj` を使えるようにする。

`V^{(+)} Q̌_ε = Λ̌_ε Q̌_ε` は、人手 `eigenvalues_of_V_plus` (1) の具体版 `Ising2D.VPlus_mul_Qproj`（章 017 の `CheckFermiSetup` の上）から
`Ising2D.vPlusDataOf` の欄 `hV` で受け取る。章 018 の `CheckFermi` の `Q̌_ε`・`Λ̌_ε` への付け替えは、二つが同じ行列・同じ実数であることを述べる
`Ising2D.checkFermiOf_Qproj_eq` と、同じ欄の証明の中の `Λ̌_ε` の付け替え（運ぶ段。人手の証明の行ではない）が受け持つ。
-/
import Ising2D.ThermodynamicLimit.ColumnLimitAndClosedForm.ClaimCheckFermiFromDiagonalizationAndExponentialForm
import Ising2D.EigenvalueProblem.EigenvectorOfMaxEigenvalue.ClaimTraceEpsilonVPlusViaCheckEigenvalues
import Ising2D.EigenvalueProblem.DiagonalizationAndExponentialForm.TheoremMaxEigenvalueSimple

namespace Ising2D

open Matrix

variable {M : ℕ}

/-! ## `Fin M ≃ 𝓜̌` -/

/-- `Fin M` と章 017 の添字型 `CheckIdx M = 𝓜̌` の間の全単射（`j` を写像の像 `finIndexToZZ M j` へ送る `CheckFermiSetup.checkIdxOfFin`）。 -/
noncomputable def finCheckIdxEquiv (M : ℕ) : Fin M ≃ CheckIdx M :=
  Equiv.ofBijective CheckFermiSetup.checkIdxOfFin
    ⟨CheckFermiSetup.checkIdxOfFin_injective, CheckFermiSetup.checkIdxOfFin_surjective⟩

@[simp]
theorem finCheckIdxEquiv_val (M : ℕ) (j : Fin M) :
    (finCheckIdxEquiv M j).1 = finIndexToZZ M j := rfl

/-! ## 章 016 の `ψ̌` から章 017 の `CheckFermiSetup` を作る -/

/-- **章 016 から `Ising2D.CheckFermiSetup` を構成する**（仮定は `M ≠ 0` だけ）。 -/
noncomputable def checkFermiSetupOf (P : IsingParam) {M : ℕ} (hM : M ≠ 0) :
    CheckFermiSetup M where
  hM := hM
  psiDag := checkPsiDag P.const M
  psi := checkPsi P.const M
  hcc _ _ hμ hν := by
    have h := (checkPsi_car' P hM hμ hν).1
    simpa [acomm] using h
  haa _ _ hμ hν := by
    have h := (checkPsi_car' P hM hμ hν).2.2
    simpa [acomm] using h
  hca _ _ hμ hν := by
    have h := (checkPsi_car' P hM hμ hν).2.1
    rw [acomm] at h
    rw [h]
    split <;> simp

/-- 章 017 の `X̌` は章 016 の `checkX`（`EigenvalueProblem/DiagonalizationAndExponentialForm/DefinitionCheckVprime.lean`）と同じ行列。 -/
theorem checkFermiSetupOf_Xop (P : IsingParam) (hM : M ≠ 0) :
    (checkFermiSetupOf P hM).Xop (fun i => gammaTilde P M i.1)
      = checkX P.const M (gammaTildeC P M) := by
  rw [CheckFermiSetup.Xop, checkX]
  exact (Fintype.sum_bijective (finCheckIdxEquiv M) (finCheckIdxEquiv M).bijective _ _
    (fun _ => rfl)).symm

/-- 章 017 の `V̌' = exp(X̌)` は章 016 の `checkVprime` と同じ行列。 -/
theorem checkFermiSetupOf_Vprime (P : IsingParam) (hM : M ≠ 0) :
    (checkFermiSetupOf P hM).Vprime (fun i => gammaTilde P M i.1)
      = checkVprime P.const M (gammaTildeC P M) := by
  rw [CheckFermiSetup.Vprime, checkVprime, checkFermiSetupOf_Xop]

theorem star_ofReal_self (r : ℝ) : star ((r : ℝ) : ℂ) = ((r : ℝ) : ℂ) := by
  rw [Complex.star_def, Complex.conj_ofReal]

/-! ## `V^{(+)} Q̌_ε = Λ̌_ε Q̌_ε` -/

/-- 章 018 の `Ising2D.checkLambda` に渡す重み `γ_μ := γ(θ̃_{μ})`（人手の `μ` は写像の像 `finIndexToZZ M j`。`def_index_set_from_one_to_n`）。 -/
noncomputable def checkGam (P : IsingParam) (M : ℕ) (j : Fin M) : ℝ :=
  gammaTilde P M (finIndexToZZ M j)

theorem checkGam_pos (P : IsingParam) (hM : M ≠ 0) (j : Fin M) : 0 < checkGam P M j :=
  gammaFn_thetaTilde_pos P hM (checkIndex_checkIdx M j)

/-! ## 二つの `Q̌_ε` をつなぐ（運ぶ段）

人手の `Q̌_ε` の Lean は二つある。`eigenvalues_of_V_plus`・`check_joint_eigenspace_decomposition` と 1 対 1 の鎖は
`CheckFermiSetup`（添字 `𝓜̌ = CheckIdx M`）の上の `CheckFermiSetup.Qproj`、章「`V^{(+)}` の最大固有値の固有ベクトル」の鎖は
`CheckFermi`（添字 `Fin M`）の上の `CheckFermi.Qproj` である。具体的な `ψ̌` から作った二つ（`checkFermiSetupOf`・`checkFermiOf`）では、
どちらも人手の定義 `Q̌_ε = ∏_{ν∈𝓜̌} R_ν^{(ε(ν))}`（`def_check_Q_epsilon`）の同じ行列であることを `checkFermiOf_Qproj_eq` で示す
（添字 `j : Fin M` を写像の像 `finIndexToZZ M j ∈ 𝓜̌`（`finCheckIdxEquiv M j`。`def_index_set_from_one_to_n`）へ送る付け替えで、人手の証明の行ではない）。 -/

/-- 運ぶ段: 具体的な `ψ̌` について、`CheckFermi` の `Q̌_T` と `CheckFermiSetup` の `Q̌_{e(T)}`（`e = finCheckIdxEquiv`）は
同じ行列。どちらも人手の左から掛ける積 `∏_{ν=1}^{M_col}`（`NecSuf.finProdLeft`、人手の `M_col` が Lean の `r + 1`）に等しく、
因子の `ň_ν` は両側で `ψ̌_ν^†ψ̌_{M_col+1−ν}` の同じ行列、`ν ∈ T ⟺ e(ν) ∈ e(T)` である。 -/
theorem checkFermiOf_Qproj_eq (P : IsingParam) {r : ℕ} (T : Finset (Fin (r + 1))) :
    (checkFermiOf P (Nat.succ_ne_zero r)).Qproj T
      = (checkFermiSetupOf P (Nat.succ_ne_zero r)).Qproj (T.map (finCheckIdxEquiv (r + 1)).toEmbedding) := by
  set F := checkFermiOf P (Nat.succ_ne_zero r)
  set Fs := checkFermiSetupOf P (Nat.succ_ne_zero r)
  set e := finCheckIdxEquiv (r + 1)
  have h := NecSuf.finProdLeft_eq_noncommProd_image (NecSuf.projFactor F.nOp T)
    (fun i j => NecSuf.commute_projFactor F.commute_nOp_nOp T T i j) r id Function.injective_id
  rw [Finset.image_id] at h
  have hfac : ∀ j : Fin (r + 1),
      NecSuf.projFactor F.nOp T j
        = NecSuf.projFactor Fs.nOp (T.map e.toEmbedding) (CheckFermiSetup.checkIdxOfFin j) := by
    intro j
    have hj : CheckFermiSetup.checkIdxOfFin j = e j := rfl   -- どちらも `⟨finIndexToZZ (r + 1) j, _⟩`
    have hn : Fs.nOp (e j) = F.nOp j := rfl
    rw [hj]
    by_cases hT : j ∈ T
    · rw [NecSuf.projFactor_of_mem hT, NecSuf.projFactor_of_mem (Finset.mem_map_equiv.2 (by simpa using hT)), hn]
    · rw [NecSuf.projFactor_of_notMem hT,
        NecSuf.projFactor_of_notMem (fun h' => hT (by simpa using Finset.mem_map_equiv.1 h')), hn]
  calc F.Qproj T
      = (Finset.univ : Finset (Fin (r + 1))).noncommProd (NecSuf.projFactor F.nOp T)
          (fun i _ j _ _ => NecSuf.commute_projFactor F.commute_nOp_nOp T T i j) := rfl
    _ = NecSuf.finProdLeft r (fun j => NecSuf.projFactor F.nOp T j) := h.symm
    _ = NecSuf.finProdLeft r
          (fun j => NecSuf.projFactor Fs.nOp (T.map e.toEmbedding) (CheckFermiSetup.checkIdxOfFin j)) :=
        congrArg (NecSuf.finProdLeft r) (funext hfac)
    _ = Fs.Qproj (T.map e.toEmbedding) := (CheckFermiSetup.Qproj_eq_finProdLeft Fs _).symm

/-! ## `VPlusData` のインスタンス -/

/-- **章 016・017 から `Ising2D.VPlusData` を構成する**（仮定は `M ≠ 0` と双対関係だけ）。

`C = (2 sinh 2K_2)^{M/2}`、`γ_μ = γ(θ̃_μ)`。

欄 `hV`（`V^{(+)} Q̌_ε = (Λ̌_ε)_ℂ Q̌_ε`）は 3 段の `calc` である。2 段目が人手 `eigenvalues_of_V_plus` (1) の具体版 `VPlus_mul_Qproj` で、
その仮定 `V^{(+)} = c V̌'` は `V_plus_eq_c_check_Vprime` の具体版 `VPlus_eq_smul_checkVprime_of_dual` と、二つの `V̌'` が同じ行列であること
（`checkFermiSetupOf_Vprime`）で作る。1 段目と 3 段目は二つの `Q̌_ε`（`checkFermiOf_Qproj_eq`）と二つの `Λ̌_ε` の付け替えで、人手の証明の行ではない。
`Λ̌_ε` の付け替え `hLam` は、`eigenvalues_of_V_plus` の `Λ̌_{e(T)}`（`checkBigLambda`。`ǧ(ε) = Σ_{μ∈𝓜̌} γ(θ~_μ) h(ε(μ))`）を
`gval_eq_sum_fin_real` で `Fin M` の和に開き、各項の `h(ε(μ))` を `def_half_sign_of_binary_value` の `h(1) = ½`・`h(0) = −(½)` で読んで、
章「`V^{(+)}` の最大固有値の固有ベクトル」の `checkLambda`（`h(ε(μ))` を `χ_T(μ) − ½` と書く）と同じ実数であることを示す。 -/
noncomputable def vPlusDataOf (P : IsingParam) {M : ℕ} (hM : M ≠ 0)
    (hdual : P.const.c2 * P.const.s2star = P.const.c2star) :
    VPlusData M (checkFermiOf P hM) where
  V := VPlus M (Real.sinh (2 * P.K2)) (P.K1 : ℂ) (P.K2star : ℂ)
  C := ((2 * Real.sinh (2 * P.K2)) ^ ((M : ℝ) / 2) : ℝ)
  hC := Real.rpow_pos_of_pos (by linarith [sinh_two_K2_pos P]) _
  gam := checkGam P M
  hgam := checkGam_pos P hM
  hV T := by
    obtain ⟨r, rfl⟩ : ∃ r, M = r + 1 := ⟨M - 1, by omega⟩
    obtain ⟨c, -, hc⟩ := VPlus_eq_smul_checkVprime_of_dual P hM hdual
    have hVeq : VPlus (r + 1) (Real.sinh (2 * P.K2)) (P.K1 : ℂ) (P.K2star : ℂ)
        = c • (checkFermiSetupOf P (Nat.succ_ne_zero r)).Vprime (fun i => gammaTilde P (r + 1) i.1) := by
      rw [hc, checkFermiSetupOf_Vprime]
    have hLam : checkBigLambda (checkFermiSetupOf P (Nat.succ_ne_zero r)) (fun i => gammaTilde P (r + 1) i.1)
          (Real.sinh (2 * P.K2)) (T.map (finCheckIdxEquiv (r + 1)).toEmbedding)
        = checkLambda (((2 * Real.sinh (2 * P.K2)) ^ (((r + 1 : ℕ) : ℝ) / 2) : ℝ)) (checkGam P (r + 1)) T := by
      unfold checkBigLambda checkLambda
      rw [gval_eq_sum_fin_real]
      congr 2
      refine Finset.sum_congr rfl fun j _ => ?_
      have hj : CheckFermiSetup.checkIdxOfFin j = finCheckIdxEquiv (r + 1) j := rfl
      rw [hj]
      congr 1
      by_cases hT : j ∈ T
      · rw [CheckFermiSetup.binOfMem_of_mem (Finset.mem_map_equiv.2 (by simpa using hT)),
          CheckFermiSetup.halfSign_one, if_pos hT]
        norm_num
      · rw [CheckFermiSetup.binOfMem_of_not_mem (fun h => hT (by simpa using Finset.mem_map_equiv.1 h)),
          CheckFermiSetup.halfSign_zero, if_neg hT]
        norm_num
    calc VPlus (r + 1) (Real.sinh (2 * P.K2)) (P.K1 : ℂ) (P.K2star : ℂ) * (checkFermiOf P hM).Qproj T
        = VPlus (r + 1) (Real.sinh (2 * P.K2)) (P.K1 : ℂ) (P.K2star : ℂ)
            * (checkFermiSetupOf P (Nat.succ_ne_zero r)).Qproj (T.map (finCheckIdxEquiv (r + 1)).toEmbedding) := by
          rw [checkFermiOf_Qproj_eq P T]                -- 運ぶ段（二つの `Q̌_ε` は同じ行列）
      _ = ((checkBigLambda (checkFermiSetupOf P (Nat.succ_ne_zero r)) (fun i => gammaTilde P (r + 1) i.1)
              (Real.sinh (2 * P.K2)) (T.map (finCheckIdxEquiv (r + 1)).toEmbedding) : ℝ) : ℂ)
            • (checkFermiSetupOf P (Nat.succ_ne_zero r)).Qproj (T.map (finCheckIdxEquiv (r + 1)).toEmbedding) :=
          VPlus_mul_Qproj _ _ (star_ofReal_self P.K1) (star_ofReal_self P.K2star) (sinh_two_K2_pos P) hVeq _
                                                        -- `eigenvalues_of_V_plus` (1) の `V^{(+)}Q̌_ε = (Λ̌_ε)_ℂQ̌_ε`
      _ = ((checkLambda (((2 * Real.sinh (2 * P.K2)) ^ (((r + 1 : ℕ) : ℝ) / 2) : ℝ)) (checkGam P (r + 1)) T : ℝ) : ℂ)
            • (checkFermiOf P hM).Qproj T := by
          rw [hLam, ← checkFermiOf_Qproj_eq P T]        -- 運ぶ段（二つの `Λ̌_ε`・`Q̌_ε` を戻す）

@[simp]
theorem vPlusDataOf_V (P : IsingParam) (hM : M ≠ 0)
    (hdual : P.const.c2 * P.const.s2star = P.const.c2star) :
    (vPlusDataOf P hM hdual).V = VPlus M (Real.sinh (2 * P.K2)) (P.K1 : ℂ) (P.K2star : ℂ) := rfl

@[simp]
theorem vPlusDataOf_C (P : IsingParam) (hM : M ≠ 0)
    (hdual : P.const.c2 * P.const.s2star = P.const.c2star) :
    (vPlusDataOf P hM hdual).C = ((2 * Real.sinh (2 * P.K2)) ^ ((M : ℝ) / 2) : ℝ) := rfl

@[simp]
theorem vPlusDataOf_gam (P : IsingParam) (hM : M ≠ 0)
    (hdual : P.const.c2 * P.const.s2star = P.const.c2star) :
    (vPlusDataOf P hM hdual).gam = checkGam P M := rfl

end Ising2D
