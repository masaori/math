/-
# 全スピン反転行列の固有値 -1 の固有ベクトル全体を必要十分版の特殊化として導く（形式化の記録）

対応する人手の主張は、本文から参照用ノート `structured-latex/notes/minus_sector_not_adopted.ts` へ
退避した `def_odd_eigenvectors_of_epsilon` と `odd_eigenspace_is_complex_subspace` である。

具体版は `DefinitionOddEigenvectors.lean` の `oddEigenspace` である。ここでは、それが
必要十分版 `NecSuf.negatedSubmodule`（`NecSuf/NegatedVectorsSubmodule.lean`）を
`R = ℂ`、`ι = Conf M`、`A = epsilon M` とした特殊化であることを述べる。
両版の零・和・スカラー倍の段は同じ順に対応する（`zero_mem_oddEigenvectors` ↔ `NecSuf.zero_mem_negatedVectors`、
`add_mem_oddEigenvectors` ↔ `NecSuf.add_mem_negatedVectors`、`smul_mem_oddEigenvectors` ↔ `NecSuf.smul_mem_negatedVectors`）。
-/
import Ising2D.RoutesNotAdopted.MinusSector.DefinitionOddEigenvectors
import Ising2D.NecSuf.NegatedVectorsSubmodule

namespace Ising2D

/-- 具体版 `oddEigenspace` は必要十分版 `NecSuf.negatedSubmodule` を `R = ℂ`、`ι = Conf M`、
`A = epsilon M` とした特殊化である（台集合がどちらも `{f | epsilon M *ᵥ f = -f}` で、定義から一致する）。 -/
theorem oddEigenspace_eq_negatedSubmodule (M : ℕ) (hM : 1 ≤ M) :
    oddEigenspace M hM = NecSuf.negatedSubmodule (epsilon M) := by
  apply Submodule.ext
  intro f
  rfl

end Ising2D
