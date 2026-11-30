/-
# `(−)` セクターの具体版を必要十分版の特殊化として導く（形式化の記録）

対応する人手の主張は、本文から参照用ノート `structured-latex/notes/minus_sector_not_adopted.ts` へ
退避した `epsilon_is_sign_flip_permutation`・`abs_vector_moves_to_even_sector`・`c_minus_le_c_plus`・
`c_equals_c_plus` である。

具体版（`ClaimEpsilonIsSignFlipPermutation.lean`・`ClaimAbsVectorMovesToEvenSector.lean`・
`TheoremCMinusLeCPlus.lean`・`TheoremCEqualsCPlus.lean`）はノートの手順どおり `epsilonR` の上で示し、
必要十分版を import しない。ここでは、同じ主張が必要十分版 `NecSuf/PermSector.lean`・`NecSuf/PermMatrix.lean` を
`n = Conf M`、`π = flipConf` とした特殊化として得られることを述べる（`epsilonR` が `NecSuf.permMat flipConf` と
成分ごとに等しいこと `epsilonR_eq_permMat_flipConf` を渡す）。
`W_{kl} > 0` を仮定する版は非負版から直ちに出るので、ここには非負版だけを置く。
`uᵀWu ≥ xᵀWx` の側は本文の具体版を通して `ClaimRealBilinearValueAtMostValueAtAbsoluteVectorFromNecSuf.lean` が述べる。
-/
import Ising2D.RoutesNotAdopted.MinusSector.TheoremCEqualsCPlus
import Ising2D.RoutesNotAdopted.MinusSector.ClaimRayleighSupSectorDecompositionFromNecSuf
import Ising2D.NecSuf.PermSector

set_option linter.unusedSectionVars false

namespace Ising2D

open Matrix

variable {M : ℕ}

/-- `epsilonR` は置換 `flipConf` の置換行列 `NecSuf.permMat flipConf` と成分ごとに等しい。 -/
theorem epsilonR_eq_permMat_flipConf : epsilonR M = NecSuf.permMat (flipConf (M := M)) :=
  Matrix.ext fun l k => by rw [epsilonR_apply, NecSuf.permMat_apply]

/-- `NecSuf.absVec` は具体版の `fun k => |x k|` と定義から一致する。 -/
theorem absVec_eq_abs_fun (x : Conf M → ℝ) : NecSuf.absVec x = fun k => |x k| := rfl

/-- 具体版 `sectorSet_neg_nonempty_epsilonR` を `NecSuf.sectorSet_neg_nonempty` から読み替えたもの。 -/
theorem sectorSet_neg_nonempty_epsilonR_of_necSuf (hM : 0 < M) (W : Matrix (Conf M) (Conf M) ℝ) :
    (sectorSet W (epsilonR M) (-1 : ℝ)).Nonempty := by
  rw [sectorSet_eq_sectorSet_necSuf, epsilonR_eq_permMat_flipConf]
  exact NecSuf.sectorSet_neg_nonempty W flipConf_involutive (flipConf_ne_self hM (refConf M))

/-- 具体版 `sectorSet_pos_nonempty_epsilonR` を `NecSuf.sectorSet_pos_nonempty` から読み替えたもの。 -/
theorem sectorSet_pos_nonempty_epsilonR_of_necSuf (W : Matrix (Conf M) (Conf M) ℝ) :
    (sectorSet W (epsilonR M) (1 : ℝ)).Nonempty := by
  rw [sectorSet_eq_sectorSet_necSuf, epsilonR_eq_permMat_flipConf]
  exact NecSuf.sectorSet_pos_nonempty W flipConf_involutive

/-- 具体版 `epsilonR_mulVec_absVec` を `NecSuf.permMat_mulVec_absVec` から読み替えたもの。 -/
theorem epsilonR_mulVec_absVec_of_necSuf {x : Conf M → ℝ}
    (hx : epsilonR M *ᵥ x = (-1 : ℝ) • x) :
    epsilonR M *ᵥ (fun k => |x k|) = (1 : ℝ) • (fun k => |x k|) := by
  rw [epsilonR_eq_permMat_flipConf] at hx ⊢
  exact NecSuf.permMat_mulVec_absVec hx

/-- 具体版 `vecNormSq_absVec_eq` を `NecSuf.vecNormSq_absVec` から読み替えたもの。 -/
theorem vecNormSq_absVec_eq_of_necSuf (x : Conf M → ℝ) :
    vecNormSq (fun k => |x k|) = vecNormSq x :=
  NecSuf.vecNormSq_absVec x

/-- 具体版 `abs_quad_le_quad_absVec_epsilonR` を `NecSuf.abs_quad_le_quad_absVec` から読み替えたもの。 -/
theorem abs_quad_le_quad_absVec_epsilonR_of_necSuf {W : Matrix (Conf M) (Conf M) ℝ}
    (hW : ∀ k l, 0 < W k l) (x : Conf M → ℝ) :
    |x ⬝ᵥ W *ᵥ x| ≤ (fun k => |x k|) ⬝ᵥ W *ᵥ (fun k => |x k|) :=
  NecSuf.abs_quad_le_quad_absVec (fun k l => (hW k l).le) x

/-- 具体版 `c_minus_le_c_plus_of_nonneg` を `NecSuf.sectorRayleighSup_neg_le_pos` から読み替えたもの。 -/
theorem c_minus_le_c_plus_of_necSuf {W : Matrix (Conf M) (Conf M) ℝ}
    (hpsd : ∀ x : Conf M → ℝ, 0 ≤ x ⬝ᵥ W *ᵥ x) (hnn : ∀ k l, 0 ≤ W k l) :
    sectorRayleighSup W (epsilonR M) (-1 : ℝ) ≤ sectorRayleighSup W (epsilonR M) 1 := by
  rw [sectorRayleighSup_eq_sectorRayleighSup_necSuf, sectorRayleighSup_eq_sectorRayleighSup_necSuf,
    epsilonR_eq_permMat_flipConf]
  exact NecSuf.sectorRayleighSup_neg_le_pos hpsd hnn flipConf_involutive

/-- 具体版 `c_equals_c_plus` の非負版を `NecSuf.rayleighSup_eq_sectorRayleighSup_pos` から読み替えたもの。 -/
theorem c_equals_c_plus_of_necSuf {W : Matrix (Conf M) (Conf M) ℝ}
    (hpsd : ∀ x : Conf M → ℝ, 0 ≤ x ⬝ᵥ W *ᵥ x) (hnn : ∀ k l, 0 ≤ W k l)
    (hcomm : epsilonR M * W = W * epsilonR M) :
    rayleighSup W = sectorRayleighSup W (epsilonR M) 1 := by
  rw [rayleighSup_eq_rayleighSup_necSuf, sectorRayleighSup_eq_sectorRayleighSup_necSuf,
    epsilonR_eq_permMat_flipConf]
  rw [epsilonR_eq_permMat_flipConf] at hcomm
  exact NecSuf.rayleighSup_eq_sectorRayleighSup_pos hpsd hnn flipConf_involutive hcomm

end Ising2D
