/-
# 同時固有空間分解の直和形と `V'`・`V` の対角化可能性（導出: 必要十分版の特殊化）

対応する人手の主張は、本文から参照用ノート `structured-latex/notes/integer_momentum_route_not_adopted.ts` へ
退避した次のものである（整数運動量の経路を本文から外したため）。本ファイルはその形式化の記録として残す。

* もと `eigenvalues_of_V_008_claim_joint_eigenspace_decomposition`（ラベル `joint_eigenspace_decomposition`）の (5)
* もと `eigenvalues_of_V_009_claim_eigenvalues_of_Vprime`（ラベル `eigenvalues_of_Vprime`）の「`V'` は対角化可能」
* もと `eigenvalues_of_V_018_claim_eigenvalues_of_V`（ラベル `eigenvalues_of_V`）の「`V` は対角化可能」

本ファイルの主張は、mathlib の内部直和（`DirectSum.IsInternal`）と基底（`Module.Basis`）の言葉で述べた
上の主張を、必要十分版 `Ising2D/NecSuf/JointEigenspaceDecomposition.lean` の特殊化として得る。

ノートの (5) の Step 5 が書いている 2 つの事実（`x = ∑_ε Q_ε x` と、`∑ y_ε = 0`・`y_ε ∈ im Q_ε` なら各 `y_ε = 0`）の
具体版は `ClaimJointEigenspaceDecomposition.lean` の `sum_Qproj_mulVec`・`eq_zero_of_sum_eq_zero` である。
ノートの `eigenvalues_of_Vprime` の Step 4（各 `im Q_ε` の基底を合わせて固有ベクトルからなる基底を作る段）の
具体版は置いていない。基底を合わせる段は線型代数の一般論（基底・内部直和）を使い、具体版がそれを使うことは
`lean/concrete-general-theory-ledger.txt` に新しい行を足すことになるためである。固有関係 `V' Q_ε = e^{g(ε)} Q_ε` は
具体版のファイル `ClaimEigenvaluesAndTraceOfVprime.lean` の `Vprime_mul_Qproj` にある。
-/
import Ising2D.RoutesNotAdopted.IntegerMomentum.ClaimEigenvaluesAndTraceOfVprime
import Ising2D.RoutesNotAdopted.IntegerMomentum.ClaimVIsPositiveDefinite
import Ising2D.NecSuf.JointEigenspaceDecomposition

namespace Ising2D

open Matrix
open Module (Basis)

namespace FermiSetup

variable {M : ℕ} {K : IsingConst} (F : FermiSetup M K)

/-! ## ノート (5) の `DirectSum.IsInternal` 形 -/

/-- ノート `joint_eigenspace_decomposition` (5) `ℂ^{2^M} = ⊕_ε im Q_ε` を `Submodule` の族の内部直和として述べ、
必要十分版 `NecSuf.isInternal_range_matrix_proj` の特殊化として得る。
`Q_ε` は行列なので、`im Q_ε` は線型写像 `x ↦ Q_ε x` の像として述べる。 -/
theorem isInternal_range_Qproj_of_necSuf :
    DirectSum.IsInternal fun T : Finset F.Idx =>
      LinearMap.range (Matrix.toLinAlgEquiv' (F.Qproj T)) :=
  NecSuf.isInternal_range_matrix_proj
    (fun _ _ h => F.Qproj_mul_Qproj_of_ne h) F.sum_Qproj

/-- ノート (5) 前半（`im Q_ε` たちが全体を張る）を `Submodule` の言葉で述べ、
必要十分版 `NecSuf.iSup_range_proj_eq_top` の特殊化として得る。
具体版は `sum_Qproj_mulVec`。 -/
theorem iSup_range_Qproj_eq_top_of_necSuf :
    (⨆ T : Finset F.Idx, LinearMap.range (Matrix.toLinAlgEquiv' (F.Qproj T))) = ⊤ :=
  NecSuf.iSup_range_proj_eq_top
    (p := fun T : Finset F.Idx => Matrix.toLinAlgEquiv' (F.Qproj T))
    (by rw [← map_sum, F.sum_Qproj, map_one])

/-- ノート (5) 後半（直和性）を `Submodule` の言葉で述べ、
必要十分版 `NecSuf.iSupIndep_range_proj` の特殊化として得る。
具体版は `eq_zero_of_sum_eq_zero`。 -/
theorem iSupIndep_range_Qproj_of_necSuf :
    iSupIndep fun T : Finset F.Idx => LinearMap.range (Matrix.toLinAlgEquiv' (F.Qproj T)) :=
  NecSuf.iSupIndep_range_proj
    (p := fun T : Finset F.Idx => Matrix.toLinAlgEquiv' (F.Qproj T))
    (fun T T' h => by rw [← map_mul, F.Qproj_mul_Qproj_of_ne h, map_zero])
    (by rw [← map_sum, F.sum_Qproj, map_one])

/-! ## `V'` の対角化可能性（ノート `eigenvalues_of_Vprime`） -/

/-- ノート `eigenvalues_of_Vprime` の「`V'` は対角化可能」を、
`V'` の固有ベクトルからなる `ℂ^{2^M}` の基底が存在し、その基底に関する `V'` の表現行列が対角行列である、
という形で述べ、必要十分版 `NecSuf.exists_eigenBasis_of_matrix_proj` の特殊化として得る。
固有値はすべて `e^{g(ε)}` の形（したがって正の実数）。 -/
theorem exists_eigenBasis_Vprime_of_necSuf (g : F.Idx → ℝ) :
    ∃ (b : Basis (Conf M) ℂ (Conf M → ℂ)) (lam : Conf M → ℂ),
      (∀ a, ∃ T : Finset F.Idx, lam a = ((Real.exp (F.gval g T) : ℝ) : ℂ)) ∧
      (∀ a, (F.Vprime g).mulVec (b a) = lam a • b a) ∧
      LinearMap.toMatrix b b (Matrix.toLinAlgEquiv' (F.Vprime g)) = Matrix.diagonal lam :=
  NecSuf.exists_eigenBasis_of_matrix_proj
    (A := F.Vprime g) (Q := F.Qproj) (c := fun T => ((Real.exp (F.gval g T) : ℝ) : ℂ))
    (fun _ _ h => F.Qproj_mul_Qproj_of_ne h) F.sum_Qproj (F.Vprime_mul_Qproj g)

/-- ノート `eigenvalues_of_Vprime` の「`V'` は対角化可能」を、`P⁻¹ V' P` が対角行列になる可逆行列 `P` が
存在する形で述べ、必要十分版 `NecSuf.exists_conj_diagonal_of_matrix_proj` の特殊化として得る。 -/
theorem exists_conj_diagonal_Vprime_of_necSuf (g : F.Idx → ℝ) :
    ∃ (P P' : TensorPow M) (lam : Conf M → ℂ),
      P * P' = 1 ∧ P' * P = 1 ∧ P' * F.Vprime g * P = Matrix.diagonal lam :=
  NecSuf.exists_conj_diagonal_of_matrix_proj
    (fun _ _ h => F.Qproj_mul_Qproj_of_ne h) F.sum_Qproj (F.Vprime_mul_Qproj g)

/-! ## `V` の対角化可能性（ノート `eigenvalues_of_V`） -/

/-- ノート `eigenvalues_of_V` の「`V` は対角化可能」: `V = c V'` なら `V` も同じ射影の族で対角化でき、
固有値は `c e^{g(ε)}` である。必要十分版 `NecSuf.exists_conj_diagonal_of_matrix_proj` の特殊化として得る。

ノートどおり `V = cV'` は 008 章の内容なので仮定として受け取る
（`ClaimConstantCAndEigenvaluesOfV.lean` の `constant_c_value` と同じ扱い）。 -/
theorem exists_conj_diagonal_Vmat_of_necSuf (g : F.Idx → ℝ) {K1 η : ℂ} {s2 : ℝ} {K2star c : ℂ}
    (hVeq : Vmat M K1 η s2 K2star = c • F.Vprime g) :
    ∃ (P P' : TensorPow M) (lam : Conf M → ℂ),
      P * P' = 1 ∧ P' * P = 1 ∧ P' * Vmat M K1 η s2 K2star * P = Matrix.diagonal lam := by
  refine NecSuf.exists_conj_diagonal_of_matrix_proj
    (Q := F.Qproj) (c := fun T => c * ((Real.exp (F.gval g T) : ℝ) : ℂ))
    (fun _ _ h => F.Qproj_mul_Qproj_of_ne h) F.sum_Qproj fun T => ?_
  rw [hVeq, smul_mul_assoc, F.Vprime_mul_Qproj g T, smul_smul]

end FermiSetup

end Ising2D
