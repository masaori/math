/- 具体版が必要十分版の特殊化として得られることの導出。 -/
import Ising2DLambda.KacWard.EdgeDistinctSmoothingCrossingParity
import Ising2DLambda.KacWard.SplitMutualCrossingNumberFromNecSuf
import Ising2DLambda.NecSuf.KacWard.EdgeDistinctSmoothingCrossingParity

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial

variable {L m : ℕ} [NeZero L]

/-- 具体版が必要十分版 `edge_distinct_smoothing_crossing_parity_necSuf` の特殊化として得られること。
辺を向き付き辺、接続を非後退の後続、終点を入辺の終点、方向を方向番号、直進を一歩の回転が零に取り、
`R = 𝔽₂` とする。仮定の三つの等式は、本文が引く三つの主張の具体版である。 -/
theorem edge_distinct_smoothing_crossing_parity_from_necSuf (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) (hinj : Function.Injective fun r => (γ r).1)
    {k l : Fin (m + 1)} (hcross : indexPairCrossing γ hγ k l) (hkl : k < l) :
    (closedWalkCrossingNumber γ hγ : ZMod 2) =
      ((closedWalkCrossingNumber (smoothedSplitWalkA γ hγ k l)
            (smoothedSplitWalkA_closed γ hγ hcross hkl)
          + closedWalkCrossingNumber (smoothedSplitWalkB γ hγ k l)
            (smoothedSplitWalkB_closed γ hγ hcross hkl) + 1 : ℕ) : ZMod 2)
        + evenEdgeChainIntersection L (closedWalkSupport (smoothedSplitWalkA γ hγ k l))
            (closedWalkSupport (smoothedSplitWalkB γ hγ k l)) := by
  classical
  obtain ⟨hk, hl⟩ := crossing_straight γ hγ hcross
  have hupdate := closedWalk_smoothing_crossing_number_update γ hγ hcross
  unfold vertexAxisStraightVisitCount at hupdate
  simp only [closedWalkPassVertex, closedWalkPass] at hupdate
  have hpartition := smoothing_split_crossing_partition γ hγ hcross hkl
  rw [splitMutualCrossingNumber_from_necSuf] at hpartition
  exact Ising2DLambda.NecSuf.KacWard.edge_distinct_smoothing_crossing_parity_necSuf
    (fun e f => f ∈ nonbacktrackingSuccessors e) γ orientedTarget directionNumber
    (fun e f => stepTurning e f = 0)
    (fun r p d hv hr hp => pass_shared_halfEdge_eq γ hγ hinj r p d hv hr hp)
    hcross.2.2.2.1 hk hl hcross.2.2.2.2.1 hcross.2.2.2.2.2.1 hcross.2.2.2.2.2.2
    (fun r => smoothedExitEdge_mem_nonbacktrackingSuccessors γ hγ hcross r) hkl
    _ _ _ _ _ hupdate hpartition
    (closedWalkMutualCrossingNumber_eq_intersection
      (smoothedSplitWalkA γ hγ k l) (smoothedSplitWalkA_closed γ hγ hcross hkl)
      (smoothedSplitWalkB γ hγ k l) (smoothedSplitWalkB_closed γ hγ hcross hkl)
      (smoothedSplitWalkA_edge_injective γ hγ hinj hkl)
      (smoothedSplitWalkB_edge_injective γ hγ hinj hkl)
      (smoothedSplitWalks_edge_disjoint γ hγ hinj hkl))

end Ising2DLambda.KacWard
