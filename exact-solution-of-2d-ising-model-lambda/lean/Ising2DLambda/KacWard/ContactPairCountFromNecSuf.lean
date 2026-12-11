/- 具体版が必要十分版の特殊化として得られることの導出。 -/
import Ising2DLambda.KacWard.ContactPairCount
import Ising2DLambda.NecSuf.KacWard.ContactPairCount

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial

theorem contactPairCount_from_necSuf {L m : ℕ}
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) :
    contactPairCount γ hγ =
      Ising2DLambda.NecSuf.KacWard.contactPairCount γ orientedTarget := by
  classical
  simp only [contactPairCount, Ising2DLambda.NecSuf.KacWard.contactPairCount]
  congr 1
  ext p
  simp

/-- 「接触対が無いことと通過の頂点が相異なることは同値」を、必要十分版へ
通過の列 `γ` と終点の写像 `orientedTarget` を渡して得る。 -/
theorem contactPairCount_eq_zero_iff_pass_vertices_injective_from_necSuf {L m : ℕ}
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) :
    contactPairCount γ hγ = 0 ↔ Function.Injective (orientedTarget ∘ γ) := by
  rw [contactPairCount_from_necSuf]
  exact Ising2DLambda.NecSuf.KacWard.contactPairCount_eq_zero_iff_injective γ orientedTarget

end Ising2DLambda.KacWard
