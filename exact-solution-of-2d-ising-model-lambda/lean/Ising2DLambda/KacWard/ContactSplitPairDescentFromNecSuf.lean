/-
具体版が必要十分版の特殊化として得られることの導出。

元の添字を `Fin (m + 1)`、通過の頂点を `orientedTarget ∘ γ`、添字の読み替えを `closedWalkTextIndex`、
二本の子の添字の対応を `smoothedSplitIndexA`・`smoothedSplitIndexB` にとって必要十分版を適用する。
-/
import Ising2DLambda.KacWard.CrossingFreeContactEliminationPhase
import Ising2DLambda.NecSuf.KacWard.ContactSplitPairDescent

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial

/-- `claim_contact_split_pair_descent` を必要十分版から導く。 -/
theorem contact_split_walks_pair_descent_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) (hinj : Function.Injective fun r => (γ r).1)
    {k l : Fin (m + 1)} (hkl : k < l) (hcontact : orientedTarget (γ k) = orientedTarget (γ l)) :
    contactPairCount (smoothedSplitWalkA γ hγ k l) (contactSplitWalkA_closed γ hγ hinj hkl hcontact)
      + contactPairCount (smoothedSplitWalkB γ hγ k l)
          (contactSplitWalkB_closed γ hγ hinj hkl hcontact)
      < contactPairCount γ hγ := by
  rw [contactPairCount_eq_card, contactPairCount_eq_card, contactPairCount_eq_card]
  exact Ising2DLambda.NecSuf.KacWard.contact_split_pair_descent_necSuf
    (fun r => orientedTarget (γ r)) (fun r => (closedWalkTextIndex r).val) k l hkl
    ((closedWalkTextIndex_lt_iff k l).2 hkl) hcontact
    (fun j => orientedTarget (smoothedSplitWalkA γ hγ k l j)) (smoothedSplitIndexA k l)
    (smoothedSplitIndexA_injective hkl) (fun j => rfl)
    (smoothedSplitIndexA_range γ hγ hkl)
    (fun j => orientedTarget (smoothedSplitWalkB γ hγ k l j)) (smoothedSplitIndexB k l)
    (smoothedSplitIndexB_injective hkl) (fun j => rfl)
    (smoothedSplitIndexB_range γ hγ hkl)

end Ising2DLambda.KacWard
