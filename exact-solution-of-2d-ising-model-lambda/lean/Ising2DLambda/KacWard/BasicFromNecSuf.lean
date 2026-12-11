/- 具体版が必要十分版の二元対合と二元集合の直積の濃度から従うことの導出。 -/
import Ising2DLambda.KacWard.Basic
import Ising2DLambda.NecSuf.KacWard.Basic

namespace Ising2DLambda.KacWard

lemma reversal_involutive_from_necSuf {L : ℕ} (e : OrientedEdge L) :
    reversal (reversal e) = e :=
  Prod.ext rfl (NecSuf.KacWard.reverseBool_involutive e.2)

lemma reversal_ne_from_necSuf {L : ℕ} (e : OrientedEdge L) :
    reversal e ≠ e :=
  fun h => NecSuf.KacWard.reverseBool_ne e.2 (congrArg Prod.snd h)

lemma spinStructures_card_from_necSuf : Fintype.card SpinStructure = 4 := by
  have hEquiv : SpinStructure ≃ Bool × Bool := Equiv.refl _
  rw [Fintype.card_congr hEquiv]
  exact NecSuf.KacWard.card_bool_product

end Ising2DLambda.KacWard
