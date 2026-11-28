/-
# 実行列 `ε` の置換行列としての性質を、必要十分版の置換行列の特殊化として得る（導出）

具体版 `ClaimEpsilonIsRealSymmetric.lean` は、実行列 `epsilonR M`（人手 `def_epsilon_real` の `ε_ℝ`）の
対称性・`ε² = I`・`(εx)_k = x_{π(k)}`・`ε e_k = e_{π(k)}` を成分表示 `epsilonR_apply` から直接示す。
本ファイルは、それらが必要十分版 `Ising2D/NecSuf/PermMatrix.lean` の置換行列 `NecSuf.permMat π`
（`π` は対合）の性質を `π → flipConf` で特殊化したものとしても得られることを述べる。
具体版のファイルは本ファイルを import しない。
-/
import Ising2D.NecSuf.PermMatrix
import Ising2D.ThermodynamicLimit.ColumnLimitAndClosedForm.ClaimEpsilonIsRealSymmetric

namespace Ising2D

open Matrix

variable {M : ℕ}

/-- 実行列 `ε` は、符号反転 `π`（`flipConf`）の置換行列 `NecSuf.permMat π` と同じ行列である。 -/
theorem epsilonR_eq_permMat_of_necSuf : epsilonR M = NecSuf.permMat (flipConf (M := M)) :=
  Matrix.ext fun l k => by rw [epsilonR_apply, NecSuf.permMat_apply]

theorem epsilonR_isSymm_of_necSuf : (epsilonR M).IsSymm := by
  rw [epsilonR_eq_permMat_of_necSuf]
  exact NecSuf.permMat_isSymm flipConf_involutive

theorem epsilonR_mul_self_of_necSuf : epsilonR M * epsilonR M = 1 := by
  rw [epsilonR_eq_permMat_of_necSuf]
  exact NecSuf.permMat_mul_self flipConf_involutive

theorem epsilonR_mulVec_apply_of_necSuf (x : Conf M → ℝ) (k : Conf M) :
    (epsilonR M *ᵥ x) k = x (flipConf k) := by
  rw [epsilonR_eq_permMat_of_necSuf]
  exact NecSuf.permMat_mulVec _ x k

theorem epsilonR_mulVec_single_of_necSuf (k : Conf M) :
    epsilonR M *ᵥ (Pi.single k (1 : ℝ)) = Pi.single (flipConf k) 1 := by
  rw [epsilonR_eq_permMat_of_necSuf]
  exact NecSuf.permMat_mulVec_single _ flipConf_involutive k

end Ising2D
